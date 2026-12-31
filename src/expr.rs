//! Symbolic expressions built once per basic block by abstract
//! interpretation over the stack. Rendering applies the usual
//! operator precedence and a few compiler-idiom cleanups (address
//! masks, boolean double negation, zero comparisons) so the output
//! reads like source rather than stack traffic.

use alloy_primitives::U256;
use std::collections::HashMap;
use std::rc::Rc;

/// Semantic identity of a storage location, built from the slot
/// computation itself rather than from rendered text. A mapping
/// entry is the hash of its key and parent slot, a struct field
/// is a constant word offset from its parent, and a packed field
/// is a bit range inside its parent word. A slot whose
/// computation was not recovered stays Raw and renders as the
/// unproven access it is, never as an invented field.
#[derive(Clone, Debug, PartialEq)]
pub enum StoragePath {
    Slot(U256),
    Mapping {
        parent: Box<StoragePath>,
        key: E,
    },
    Field {
        parent: Box<StoragePath>,
        offset: u64,
    },
    PackedField {
        parent: Box<StoragePath>,
        bit_offset: u32,
        bit_width: Option<u32>,
    },
    Raw(E),
}

impl StoragePath {
    pub fn render(&self) -> String {
        match self {
            StoragePath::Slot(c) => {
                if *c <= U256::from(u64::MAX) {
                    format!("storage_{}", c.as_limbs()[0])
                } else {
                    format!("storage_{:x}", c & U256::from(0xffff_ffffu64))
                }
            }
            StoragePath::Mapping { parent, key } => {
                format!("{}[{}]", parent.render(), render(key, 0))
            }
            StoragePath::Field { parent, offset } => {
                format!("{}.m{offset}", parent.render())
            }
            StoragePath::PackedField {
                parent, bit_offset, ..
            } => format!("{}_{}", parent.render(), bit_offset / 8),
            StoragePath::Raw(e) => format!("storage[{}]", render(e, 0)),
        }
    }

    /// Root slot number when the path is anchored at a proven
    /// slot, through any mapping, field or packed layers.
    pub fn root_slot(&self) -> Option<U256> {
        match self {
            StoragePath::Slot(c) => Some(*c),
            StoragePath::Mapping { parent, .. }
            | StoragePath::Field { parent, .. }
            | StoragePath::PackedField { parent, .. } => parent.root_slot(),
            StoragePath::Raw(_) => None,
        }
    }

    pub fn contains_raw(&self) -> bool {
        match self {
            StoragePath::Raw(_) => true,
            StoragePath::Slot(_) => false,
            StoragePath::Mapping { parent, .. }
            | StoragePath::Field { parent, .. }
            | StoragePath::PackedField { parent, .. } => parent.contains_raw(),
        }
    }
}

#[derive(Clone, Debug, PartialEq)]
pub enum Expr {
    Const(U256),
    Var(String),
    /// A value the analysis could not prove. Rendered with its
    /// mark, never replaced by a guessed concrete value.
    Unknown,
    Bin(&'static str, Rc<Expr>, Rc<Expr>),
    Un(&'static str, Rc<Expr>),
    Func(String, Vec<Rc<Expr>>),
    SLoadPath(StoragePath),
    TLoadPath(StoragePath),
    /// Hash with its preimage words captured when every word was
    /// proven at hash time, or the memory slice it read when the
    /// preimage was not fully proven. Exactly one side is set.
    Keccak {
        preimage: Option<Vec<E>>,
        slice: Option<(E, E)>,
    },
    MLoad(Rc<Expr>),
    Calldata(Rc<Expr>),
}

pub type E = Rc<Expr>;

pub fn konst(v: u64) -> E {
    Rc::new(Expr::Const(U256::from(v)))
}
pub fn var(name: impl Into<String>) -> E {
    Rc::new(Expr::Var(name.into()))
}
pub fn unknown() -> E {
    Rc::new(Expr::Unknown)
}
pub fn keccak_preimage(words: Vec<E>) -> E {
    Rc::new(Expr::Keccak {
        preimage: Some(words),
        slice: None,
    })
}
pub fn keccak_slice(off: E, len: E) -> E {
    Rc::new(Expr::Keccak {
        preimage: None,
        slice: Some((off, len)),
    })
}
pub fn bin(op: &'static str, a: E, b: E) -> E {
    // Constant folding for the common arithmetic shapes keeps
    // offsets and masks readable.
    if let (Expr::Const(x), Expr::Const(y)) = (&*a, &*b) {
        let folded = match op {
            "+" => Some(x.wrapping_add(*y)),
            "-" => Some(x.wrapping_sub(*y)),
            "*" => Some(x.wrapping_mul(*y)),
            "&" => Some(*x & *y),
            "|" => Some(*x | *y),
            "^" => Some(*x ^ *y),
            "<<" if *y < U256::from(256) => Some(*x << y.as_limbs()[0] as usize),
            ">>" if *y < U256::from(256) => Some(*x >> y.as_limbs()[0] as usize),
            _ => None,
        };
        if let Some(v) = folded {
            return Rc::new(Expr::Const(v));
        }
    }
    match op {
        "+" if is_const(&b, 0) => return a,
        "+" if is_const(&a, 0) => return b,
        "-" if is_const(&b, 0) => return a,
        "*" if is_const(&b, 1) => return a,
        "*" if is_const(&a, 1) => return b,
        "*" if is_const(&b, 0) || is_const(&a, 0) => return konst(0),
        "&" if is_const(&b, 0) || is_const(&a, 0) => return konst(0),
        ">>" | "<<" if is_const(&b, 0) => return a,
        "-" if key(&a) == key(&b) => return konst(0),
        _ => {}
    }
    if op == "-" {
        if let Expr::Bin("+", x, y) = &*a {
            if key(x) == key(&b) {
                return y.clone();
            }
            if key(y) == key(&b) {
                return x.clone();
            }
        }
    }
    if op == "+" {
        if let Expr::Const(c) = &*b {
            if *c > U256::from(1) << 255 {
                let k = U256::ZERO.wrapping_sub(*c);
                if k <= U256::from(1_000_000u64) {
                    return bin("-", a, Rc::new(Expr::Const(k)));
                }
            }
        }
        if let Expr::Bin("-", x, y) = &*a {
            if key(y) == key(&b) {
                return x.clone();
            }
        }
    }
    Rc::new(Expr::Bin(op, a, b))
}
pub fn un(op: &'static str, a: E) -> E {
    if op == "!" {
        if let Expr::Un("!", inner) = &*a {
            return bin("!=", inner.clone(), konst(0));
        }
        if let Expr::Bin("==", x, y) = &*a {
            return bin("!=", x.clone(), y.clone());
        }
        if let Expr::Bin("!=", x, y) = &*a {
            return bin("==", x.clone(), y.clone());
        }
        if let Expr::Bin("<", x, y) = &*a {
            return bin(">=", x.clone(), y.clone());
        }
        if let Expr::Bin(">", x, y) = &*a {
            return bin("<=", x.clone(), y.clone());
        }
        if let Expr::Bin("<=", x, y) = &*a {
            return bin(">", x.clone(), y.clone());
        }
        if let Expr::Bin(">=", x, y) = &*a {
            return bin("<", x.clone(), y.clone());
        }
        if let Expr::Const(c) = &*a {
            return konst(if *c == U256::ZERO { 1 } else { 0 });
        }
    }
    Rc::new(Expr::Un(op, a))
}
pub fn func(name: impl Into<String>, args: Vec<E>) -> E {
    let name = name.into();
    if name == "address" && args.len() == 1 {
        // A small constant is an offset or length misread as an
        // address, not a proven party. Zero and the ecrecover
        // precompile keep their literal form.
        if let Expr::Const(c) = &*args[0] {
            if *c > U256::from(1) && *c < U256::from(65536) {
                return unknown();
            }
        }
        if let Expr::Func(n, _) = &*args[0] {
            if n == "address" {
                return args[0].clone();
            }
        }
        if let Expr::Var(v) = &*args[0] {
            if v == "msg.sender" || v == "tx.origin" || v == "block.coinbase" {
                return args[0].clone();
            }
        }
    }
    Rc::new(Expr::Func(name, args))
}

pub fn is_const(e: &E, v: u64) -> bool {
    matches!(&**e, Expr::Const(c) if *c == U256::from(v))
}
pub fn as_const(e: &E) -> Option<U256> {
    match &**e {
        Expr::Const(c) => Some(*c),
        _ => None,
    }
}

/// Structural key for memory-slot identity: a hash of the tree,
/// cheap enough to compute inside fixpoint merges.
pub fn key(e: &E) -> String {
    fn hash(e: &E, h: &mut u64) {
        let mut mix = |x: u64| {
            *h ^= x.wrapping_add(0x9e3779b97f4a7c15);
            *h = h.wrapping_mul(0xbf58476d1ce4e5b9);
            *h ^= *h >> 27;
        };
        match &**e {
            Expr::Const(c) => {
                mix(1);
                for limb in c.as_limbs() {
                    mix(*limb);
                }
            }
            Expr::Var(name) => {
                mix(2);
                for b in name.bytes() {
                    mix(b as u64);
                }
            }
            Expr::Bin(op, a, b) => {
                mix(3);
                for byte in op.bytes() {
                    mix(byte as u64);
                }
                hash(a, h);
                hash(b, h);
            }
            Expr::Un(op, a) => {
                mix(4);
                for byte in op.bytes() {
                    mix(byte as u64);
                }
                hash(a, h);
            }
            Expr::Func(name, args) => {
                mix(5);
                for b in name.bytes() {
                    mix(b as u64);
                }
                for a in args {
                    hash(a, h);
                }
            }
            Expr::Unknown => mix(10),
            Expr::SLoadPath(path) => {
                mix(6);
                hash_path(path, h);
            }
            Expr::TLoadPath(path) => {
                mix(7);
                hash_path(path, h);
            }
            Expr::Keccak { preimage, slice } => {
                mix(11);
                match (preimage, slice) {
                    (Some(words), _) => {
                        mix(1);
                        for w in words {
                            hash(w, h);
                        }
                    }
                    (None, Some((off, len))) => {
                        mix(2);
                        hash(off, h);
                        hash(len, h);
                    }
                    (None, None) => mix(0),
                }
            }
            Expr::MLoad(off) => {
                mix(8);
                hash(off, h);
            }
            Expr::Calldata(off) => {
                mix(9);
                hash(off, h);
            }
        }
    }
    let mut h = 0xcbf29ce484222325u64;
    hash(e, &mut h);
    format!("k{h:x}")
}

fn hash_path(path: &StoragePath, h: &mut u64) {
    fn mix(h: &mut u64, x: u64) {
        *h ^= x.wrapping_add(0x9e3779b97f4a7c15);
        *h = h.wrapping_mul(0xbf58476d1ce4e5b9);
        *h ^= *h >> 27;
    }
    match path {
        StoragePath::Slot(c) => {
            mix(h, 21);
            for limb in c.as_limbs() {
                mix(h, *limb);
            }
        }
        StoragePath::Mapping {
            parent,
            key: map_key,
        } => {
            mix(h, 22);
            hash_path(parent, h);
            let k = key(map_key);
            for b in k.bytes() {
                mix(h, b as u64);
            }
        }
        StoragePath::Field { parent, offset } => {
            mix(h, 23);
            hash_path(parent, h);
            mix(h, *offset);
        }
        StoragePath::PackedField {
            parent,
            bit_offset,
            bit_width,
        } => {
            mix(h, 24);
            hash_path(parent, h);
            mix(h, *bit_offset as u64);
            mix(h, bit_width.map(|w| w as u64 + 1).unwrap_or(0));
        }
        StoragePath::Raw(e) => {
            mix(h, 25);
            let k = key(e);
            for b in k.bytes() {
                mix(h, b as u64);
            }
        }
    }
}

/// Structural identity of a storage path, for merge agreement:
/// two edges carrying the same path join to that path, and any
/// difference stays an honest merge value instead.
pub fn path_key(path: &StoragePath) -> String {
    let mut h = 0xcbf29ce484222325u64;
    hash_path(path, &mut h);
    format!("p{h:x}")
}

/// Interpret a slot computation as a storage path. A constant is
/// a root slot, a proven two-word hash preimage is a mapping
/// entry over its parent slot, a small constant offset from a
/// slot value is a struct field, and a variable bound to a path
/// by an earlier assignment carries that path. Anything else is
/// Raw: the slot computation was not recovered and no layout is
/// claimed for it.
pub fn slot_path_of_bound(
    e: &E,
    bindings: &HashMap<String, StoragePath>,
) -> StoragePath {
    match &**e {
        Expr::Const(c) => StoragePath::Slot(*c),
        Expr::Var(name) => match bindings.get(name) {
            Some(path) => path.clone(),
            None => StoragePath::Raw(e.clone()),
        },
        Expr::Keccak {
            preimage: Some(words),
            ..
        } if words.len() == 2 => {
            let parent = slot_path_of_bound(&words[1], bindings);
            if parent.contains_raw() {
                StoragePath::Raw(e.clone())
            } else {
                StoragePath::Mapping {
                    parent: Box::new(parent),
                    key: words[0].clone(),
                }
            }
        }
        Expr::Bin("+", a, b) => {
            let (base, delta) = match (as_const(a), as_const(b)) {
                (_, Some(k)) if k < U256::from(64) => (a, k.as_limbs()[0]),
                (Some(k), _) if k < U256::from(64) => (b, k.as_limbs()[0]),
                _ => return StoragePath::Raw(e.clone()),
            };
            match slot_path_of_bound(base, bindings) {
                StoragePath::Field { parent, offset } if offset + delta < 64 => {
                    StoragePath::Field {
                        parent,
                        offset: offset + delta,
                    }
                }
                StoragePath::PackedField { .. } => StoragePath::Raw(e.clone()),
                parent => StoragePath::Field {
                    parent: Box::new(parent),
                    offset: delta,
                },
            }
        }
        _ => StoragePath::Raw(e.clone()),
    }
}

pub fn slot_path_of(e: &E) -> StoragePath {
    slot_path_of_bound(e, &HashMap::new())
}

/// The slot value expression a path stands for, when the path
/// can flow as a value: a root slot is its number, a mapping
/// entry is the hash of key and parent, a field is the parent
/// value plus its word offset. Packed fields and raw slots have
/// no such value form.
pub fn expr_of_path(path: &StoragePath) -> Option<E> {
    match path {
        StoragePath::Slot(c) => Some(Rc::new(Expr::Const(*c))),
        StoragePath::Mapping { parent, key } => Some(keccak_preimage(vec![
            key.clone(),
            expr_of_path(parent)?,
        ])),
        StoragePath::Field { parent, offset } => {
            Some(bin("+", expr_of_path(parent)?, konst(*offset)))
        }
        StoragePath::PackedField { .. } | StoragePath::Raw(_) => None,
    }
}

/// Substitute a variable throughout an expression, including
/// inside storage path keys, hash preimages and slices. A
/// variable node carrying rendered template text from an inlined
/// helper gets the replacement as a whole word inside the text.
pub fn subst_var(e: &E, name: &str, replacement: &E) -> E {
    match &**e {
        Expr::Var(n) if n == name => replacement.clone(),
        Expr::Var(n) if n.contains(name) => {
            let rendered = render(replacement, 0);
            let mut out = String::with_capacity(n.len());
            let mut rest = n.as_str();
            while let Some(pos) = rest.find(name) {
                let before_ok = pos == 0
                    || !(rest.as_bytes()[pos - 1].is_ascii_alphanumeric()
                        || rest.as_bytes()[pos - 1] == b'_');
                let after = pos + name.len();
                let after_ok = after >= rest.len()
                    || !(rest.as_bytes()[after].is_ascii_alphanumeric()
                        || rest.as_bytes()[after] == b'_');
                out.push_str(&rest[..pos]);
                if before_ok && after_ok {
                    out.push_str(&format!("({rendered})"));
                } else {
                    out.push_str(name);
                }
                rest = &rest[after..];
            }
            out.push_str(rest);
            var(out)
        }
        Expr::Bin(op, a, b) => bin(
            op,
            subst_var(a, name, replacement),
            subst_var(b, name, replacement),
        ),
        Expr::Un(op, a) => un(op, subst_var(a, name, replacement)),
        Expr::Func(n, args) => func(
            n.clone(),
            args.iter()
                .map(|a| subst_var(a, name, replacement))
                .collect(),
        ),
        Expr::SLoadPath(path) => {
            Rc::new(Expr::SLoadPath(subst_path(path, name, replacement)))
        }
        Expr::TLoadPath(path) => {
            Rc::new(Expr::TLoadPath(subst_path(path, name, replacement)))
        }
        Expr::Keccak { preimage, slice } => Rc::new(Expr::Keccak {
            preimage: preimage.as_ref().map(|words| {
                words
                    .iter()
                    .map(|w| subst_var(w, name, replacement))
                    .collect()
            }),
            slice: slice.as_ref().map(|(off, len)| {
                (
                    subst_var(off, name, replacement),
                    subst_var(len, name, replacement),
                )
            }),
        }),
        Expr::MLoad(off) => Rc::new(Expr::MLoad(subst_var(off, name, replacement))),
        Expr::Calldata(off) => {
            Rc::new(Expr::Calldata(subst_var(off, name, replacement)))
        }
        _ => e.clone(),
    }
}

pub fn subst_path(path: &StoragePath, name: &str, replacement: &E) -> StoragePath {
    match path {
        StoragePath::Slot(c) => StoragePath::Slot(*c),
        StoragePath::Mapping { parent, key } => StoragePath::Mapping {
            parent: Box::new(subst_path(parent, name, replacement)),
            key: subst_var(key, name, replacement),
        },
        StoragePath::Field { parent, offset } => StoragePath::Field {
            parent: Box::new(subst_path(parent, name, replacement)),
            offset: *offset,
        },
        StoragePath::PackedField {
            parent,
            bit_offset,
            bit_width,
        } => StoragePath::PackedField {
            parent: Box::new(subst_path(parent, name, replacement)),
            bit_offset: *bit_offset,
            bit_width: *bit_width,
        },
        StoragePath::Raw(e) => StoragePath::Raw(subst_var(e, name, replacement)),
    }
}

fn precedence(op: &str) -> u8 {
    match op {
        "||" => 1,
        "&&" => 2,
        "==" | "!=" | "<" | ">" | "<=" | ">=" => 3,
        "|" => 4,
        "^" => 5,
        "&" => 6,
        "<<" | ">>" => 7,
        "+" | "-" => 8,
        "*" | "/" | "%" => 9,
        "**" => 10,
        _ => 11,
    }
}

pub fn render_const(c: &U256) -> String {
    // Decimal scale constants read as source wrote them:
    // 1000000000000000000 is 1e18, not a digit string to count.
    if *c >= U256::from(1_000_000u64) {
        let digits = format!("{c}");
        let zeros = digits.len() - digits.trim_end_matches('0').len();
        if zeros >= 6 && digits.len() - zeros <= 3 {
            return format!("{}e{}", &digits[..digits.len() - zeros], zeros);
        }
    }
    if *c <= U256::from(u64::MAX) {
        return format!("{}", c.as_limbs()[0]);
    }
    // Powers of two and masks read better in hex; smallish values in
    // decimal. Addresses (20 bytes) in hex.
    let hex = format!("{c:x}");
    if hex.len() == 40 {
        return format!("0x{hex}");
    }
    if *c < U256::from(1_000_000_000_000u64) {
        return format!("{c}");
    }
    format!("0x{hex}")
}

pub fn render(e: &E, parent_prec: u8) -> String {
    match &**e {
        Expr::Const(c) => render_const(c),
        Expr::Var(name) => name.clone(),
        Expr::Unknown => "unknown".to_string(),
        Expr::SLoadPath(path) | Expr::TLoadPath(path) => path.render(),
        Expr::Keccak { preimage, slice } => match (preimage, slice) {
            (Some(words), _) if words.len() == 1 => {
                format!("keccak256({})", render(&words[0], 0))
            }
            (Some(words), _) => {
                let inner: Vec<String> =
                    words.iter().map(|w| render(w, 0)).collect();
                format!("keccak256(abi.encode({}))", inner.join(", "))
            }
            (None, Some((off, len))) => format!(
                "keccak256(mem[{}..{} + {}] /* slice not recovered */)",
                render(off, 0),
                render(off, 0),
                render(len, 0)
            ),
            (None, None) => {
                "keccak256(unknown /* slice not recovered */)".to_string()
            }
        },
        Expr::MLoad(off) => {
            // The word at 0x40 is the free-memory pointer; naming
            // it is the allocator idiom every compiler emits.
            if matches!(&**off, Expr::Const(c) if *c == U256::from(64)) {
                "free_mem".to_string()
            } else {
                format!("mload({})", render(off, 0))
            }
        }
        Expr::Calldata(off) => format!("calldataload({})", render(off, 0)),
        Expr::Un(op, a) => {
            let inner = render(a, 11);
            if *op == "!" {
                format!("!{inner}")
            } else {
                format!("{op}{inner}")
            }
        }
        Expr::Func(name, args) => {
            let inner: Vec<String> = args.iter().map(|a| render(a, 0)).collect();
            format!("{name}({})", inner.join(", "))
        }
        Expr::Bin(op, a, b) => {
            let p = precedence(op);
            let left = render(a, p);
            // Right operand of non-associative operators needs one
            // more level of protection.
            let right = render(b, if matches!(*op, "-" | "/" | "%" | "<<" | ">>") { p + 1 } else { p });
            let text = format!("{left} {op} {right}");
            if p < parent_prec {
                format!("({text})")
            } else {
                text
            }
        }
    }
}

/// Condition rendering: a bare value becomes an explicit comparison
/// only when it is not already boolean-shaped.
pub fn render_cond(e: &E) -> String {
    match &**e {
        Expr::Bin(op, _, _) if matches!(*op, "==" | "!=" | "<" | ">" | "<=" | ">=" | "&&" | "||") => {
            render(e, 0)
        }
        Expr::Un("!", _) => render(e, 0),
        Expr::Const(c) => {
            if *c == U256::ZERO {
                "false".to_string()
            } else {
                "true".to_string()
            }
        }
        _ => format!("{} != 0", render(e, 3)),
    }
}

pub fn negate(e: &E) -> E {
    un("!", e.clone())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn precedence_and_folding() {
        let e = bin("+", var("a"), bin("*", var("b"), var("c")));
        assert_eq!(render(&e, 0), "a + b * c");
        let e = bin("*", bin("+", var("a"), var("b")), var("c"));
        assert_eq!(render(&e, 0), "(a + b) * c");
        assert_eq!(render(&bin("+", konst(2), konst(3)), 0), "5");
        assert_eq!(render_cond(&var("x")), "x != 0");
        assert_eq!(render(&negate(&bin("==", var("x"), konst(0))), 0), "x != 0");
    }

    #[test]
    fn storage_path_rendering_and_flow() {
        // Nested mapping entry with a struct field and a packed
        // half renders as the access it is, wherever it flows.
        let slot = keccak_preimage(vec![
            var("key_b"),
            keccak_preimage(vec![var("key_a"), konst(3)]),
        ]);
        let path = slot_path_of(&bin("+", slot, konst(2)));
        assert_eq!(path.render(), "storage_3[key_a][key_b].m2");
        let packed = StoragePath::PackedField {
            parent: Box::new(path.clone()),
            bit_offset: 128,
            bit_width: Some(128),
        };
        assert_eq!(packed.render(), "storage_3[key_a][key_b].m2_16");
        assert_eq!(packed.root_slot(), Some(U256::from(3)));
        // An unproven slot computation stays raw and marked.
        let raw = slot_path_of(&var("var_7"));
        assert_eq!(raw.render(), "storage[var_7]");
        assert!(raw.contains_raw());
        // A variable bound to a path carries it through use, and
        // substitution reaches the mapping key inside the path.
        let mut bindings = HashMap::new();
        bindings.insert("var_7".to_string(), path.clone());
        assert_eq!(
            slot_path_of_bound(&var("var_7"), &bindings).render(),
            "storage_3[key_a][key_b].m2"
        );
        let load = Rc::new(Expr::SLoadPath(path));
        let replaced = subst_var(&load, "key_a", &var("arg_0"));
        assert_eq!(render(&replaced, 0), "storage_3[arg_0][key_b].m2");
        // Hash preimage and unrecovered slice render distinctly,
        // and an unproven value keeps its mark.
        assert_eq!(
            render(&keccak_preimage(vec![var("a"), konst(3)]), 0),
            "keccak256(abi.encode(a, 3))"
        );
        assert_eq!(
            render(&keccak_slice(var("p"), konst(64)), 0),
            "keccak256(mem[p..p + 64] /* slice not recovered */)"
        );
        assert_eq!(render(&unknown(), 0), "unknown");
        // Field offsets accumulate instead of nesting members.
        let base = keccak_preimage(vec![var("k"), konst(1)]);
        let field = slot_path_of(&bin("+", bin("+", base, konst(2)), konst(1)));
        assert_eq!(field.render(), "storage_1[k].m3");
    }
}
