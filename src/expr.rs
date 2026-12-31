//! Symbolic expressions built once per basic block by abstract
//! interpretation over the stack. Rendering applies the usual
//! operator precedence and a few compiler-idiom cleanups (address
//! masks, boolean double negation, zero comparisons) so the output
//! reads like source rather than stack traffic.

use alloy_primitives::U256;
use std::rc::Rc;

#[derive(Clone, Debug, PartialEq)]
pub enum Expr {
    Const(U256),
    Var(String),
    Bin(&'static str, Rc<Expr>, Rc<Expr>),
    Un(&'static str, Rc<Expr>),
    Func(String, Vec<Rc<Expr>>),
    /// Storage read; the slot expression is already rendered in
    /// source form (plain field, mapping access, struct member).
    SLoad(String),
    TLoad(String),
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
                return var("unknown");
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
            Expr::SLoad(name) => {
                mix(6);
                for b in name.bytes() {
                    mix(b as u64);
                }
            }
            Expr::TLoad(name) => {
                mix(7);
                for b in name.bytes() {
                    mix(b as u64);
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
        Expr::SLoad(s) | Expr::TLoad(s) => s.clone(),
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
        Expr::Func(name, args) if name == "__mapslot" && args.len() == 2 => {
            // A proven mapping slot renders as the mapping access
            // it is, wherever the slot value flows.
            match &*args[1] {
                Expr::Const(c) => {
                    format!("storage_{}[{}]", render_const(c), render(&args[0], 0))
                }
                _ => format!("{}[{}]", render(&args[1], 0), render(&args[0], 0)),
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
}
