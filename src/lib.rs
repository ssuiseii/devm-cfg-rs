//! Clean-output EVM decompiler built on control-flow structuring.
//!
//! The evmole library supplies the frontend dump: selectors,
//! argument types, mutability, storage records, basic blocks and
//! the control flow graph. Everything after that is this crate:
//! stack-effect abstract interpretation builds each basic block's
//! expressions exactly once, internal functions are recovered from
//! the push-return-address jump pattern and written once, and
//! regions are structured with dominators and post-dominators into
//! if/else, loops and early exits. No path enumeration anywhere:
//! a shared tail is one piece of text, reached by structure.

pub mod dict;
pub mod expr;
pub mod surface;

use alloy_primitives::U256;
use expr::{
    as_const, bin, expr_of_path, func, is_const, keccak_preimage, keccak_slice, konst, negate,
    path_key, render, render_cond, slot_path_of_bound, subst_path, subst_var, un,
    unknown, var, E, Expr, StoragePath,
};
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet, VecDeque};
use std::rc::Rc;

// ------------------------------------------------------------------
// Frontend
// ------------------------------------------------------------------

#[derive(Clone, Debug)]
pub struct Instr {
    pub pc: usize,
    pub op: u8,
    pub arg: Option<U256>,
}

pub fn disassemble(code: &[u8]) -> Vec<Instr> {
    let mut out = Vec::new();
    let mut pc = 0;
    while pc < code.len() {
        let op = code[pc];
        let width = if (0x60..=0x7f).contains(&op) {
            (op - 0x5f) as usize
        } else {
            0
        };
        let arg = if width > 0 {
            let mut bytes = [0u8; 32];
            for i in 0..width {
                bytes[32 - width + i] = *code.get(pc + 1 + i).unwrap_or(&0);
            }
            Some(U256::from_be_bytes(bytes))
        } else if op == 0x5f {
            Some(U256::ZERO)
        } else {
            None
        };
        out.push(Instr { pc, op, arg });
        pc += 1 + width;
    }
    out
}

#[derive(Clone, Debug, PartialEq)]
pub enum BlockKind {
    Terminate,
    Jump(usize),
    Jumpi { t: usize, f: usize },
    DynJump(Vec<usize>),
    DynJumpi { t: Vec<usize>, f: usize },
}

#[derive(Clone, Debug)]
pub struct Block {
    pub start: usize,
    pub end: usize,
    pub kind: BlockKind,
}

impl Block {
    pub fn succs(&self) -> Vec<usize> {
        match &self.kind {
            BlockKind::Terminate => vec![],
            BlockKind::Jump(to) => vec![*to],
            BlockKind::Jumpi { t, f } => vec![*t, *f],
            BlockKind::DynJump(ts) => ts.clone(),
            BlockKind::DynJumpi { t, f } => {
                let mut v = t.clone();
                v.push(*f);
                v
            }
        }
    }
}

#[derive(Clone, Debug)]
pub struct FunctionInfo {
    pub selector: [u8; 4],
    pub offset: usize,
    pub dispatch: String,
    pub arguments: Vec<String>,
    pub mutability: String,
}

#[derive(Clone, Debug)]
pub struct StorageRecord {
    pub slot: U256,
    pub offset: u8,
    pub type_name: String,
}

pub struct Frontend {
    pub code: Vec<u8>,
    pub functions: Vec<FunctionInfo>,
    pub storage: Vec<StorageRecord>,
    pub blocks: BTreeMap<usize, Block>,
    pub instrs: Vec<Instr>,
    pub jumpdests: HashSet<usize>,
}

pub fn frontend(code: &[u8]) -> Frontend {
    let info = evmole::contract_info(
        evmole::ContractInfoArgs::new(code)
            .with_selectors()
            .with_arguments()
            .with_state_mutability()
            .with_storage()
            .with_basic_blocks()
            .with_control_flow_graph(),
    );
    let functions = info
        .functions
        .unwrap_or_default()
        .into_iter()
        .map(|f| FunctionInfo {
            selector: f.selector,
            offset: f.bytecode_offset,
            dispatch: f.dispatch.as_str().to_string(),
            arguments: f
                .arguments
                .unwrap_or_default()
                .iter()
                .map(|t| t.sol_type_name().into_owned())
                .collect(),
            mutability: f
                .state_mutability
                .map(|sm| sm.as_json_str().to_string())
                .unwrap_or_default(),
        })
        .collect();
    let storage = info
        .storage
        .unwrap_or_default()
        .into_iter()
        .map(|r| StorageRecord {
            slot: U256::from_be_bytes(r.slot),
            offset: r.offset,
            type_name: r.r#type,
        })
        .collect();
    let mut blocks = BTreeMap::new();
    if let Some(cfg) = info.control_flow_graph {
        for (start, block) in cfg.blocks {
            use evmole::control_flow_graph::BlockType;
            let kind = match &block.btype {
                BlockType::Terminate { .. } => BlockKind::Terminate,
                BlockType::Jump { to } => BlockKind::Jump(*to),
                BlockType::Jumpi { true_to, false_to } => BlockKind::Jumpi {
                    t: *true_to,
                    f: *false_to,
                },
                BlockType::DynamicJump { to } => BlockKind::DynJump(
                    to.iter().filter_map(|d| d.to).collect(),
                ),
                BlockType::DynamicJumpi { true_to, false_to } => BlockKind::DynJumpi {
                    t: true_to.iter().filter_map(|d| d.to).collect(),
                    f: *false_to,
                },
            };
            blocks.insert(
                start,
                Block {
                    start: block.start,
                    end: block.end,
                    kind,
                },
            );
        }
    }
    let instrs = disassemble(code);
    let jumpdests = instrs
        .iter()
        .filter(|i| i.op == 0x5b)
        .map(|i| i.pc)
        .collect();
    Frontend {
        code: code.to_vec(),
        functions,
        storage,
        blocks,
        instrs,
        jumpdests,
    }
}

// ------------------------------------------------------------------
// Statements and block outcomes
// ------------------------------------------------------------------

#[derive(Clone, Debug, PartialEq)]
pub enum Stmt {
    Assign(String, E),
    Expr(E),
    SStore(StoragePath, E),
    TStore(StoragePath, E),
    Log {
        topics: Vec<E>,
        data: Vec<E>,
        data_raw: Option<E>,
    },
    Return(Vec<E>),
    ReturnRaw(E, E),
    Revert(String),
    Stop,
    SelfDestruct(E),
    Comment(String),
    /// A line inlined from a classified compiler helper, already
    /// rendered with call-site arguments substituted.
    Raw(String),
}

#[derive(Clone, Debug, PartialEq)]
pub enum Term {
    /// Plain successor block.
    Next(usize),
    Jumpi { cond: E, t: usize, f: usize },
    /// Internal call: continuation block, rendered call expression
    /// already assigned by statements; stack already adjusted.
    CallNext(usize),
    /// Jump to the return-address input: function returns values.
    ReturnJump(Vec<E>),
    /// Unresolved dynamic jump, rendered honestly as a goto.
    Goto(E),
    End,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct BlockOut {
    pub stmts: Vec<Stmt>,
    pub term: Option<Term>,
}

#[derive(Clone, Debug, Default)]
struct State {
    stack: Vec<E>,
    mem: HashMap<String, E>,
    /// Number of input slots consumed below the entry stack.
    inputs: usize,
    /// Variables proven to carry a storage path, from the
    /// assignment that computed the slot. Merged by intersection
    /// so a path only flows where every predecessor proved it.
    slot_bindings: HashMap<String, StoragePath>,
    /// Hash expressions already assigned to a variable on this
    /// path, keyed by structural identity. Merged by
    /// intersection for the same reason: reuse is only sound
    /// where the defining assignment dominates the reuse.
    keccak_vars: HashMap<String, String>,
}

impl State {
    fn pop(&mut self) -> E {
        match self.stack.pop() {
            Some(e) => e,
            None => {
                let e = var(format!("in{}", self.inputs));
                self.inputs += 1;
                e
            }
        }
    }
    fn push(&mut self, e: E) {
        self.stack.push(e);
    }
}

// ------------------------------------------------------------------
// Decompiler state
// ------------------------------------------------------------------

#[derive(Clone, Debug)]
pub struct FuncOut {
    pub name: String,
    pub header: String,
    pub entry: usize,
    pub internal: bool,
    pub params: usize,
    pub returns: usize,
    pub lines: Vec<String>,
    pub blocks: usize,
    pub gotos: usize,
    pub unstructured: Vec<String>,
}


/// Semantic classification of an internal function that is really
/// compiler plumbing. Only shapes that can be inlined without
/// guessing are classified; everything else stays a named internal
/// function in the output.
#[derive(Clone, Debug, PartialEq)]
enum HelperKind {
    /// Allocator or cleanup stub with no visible effect.
    NoOp,
    /// Reverts unless a condition on its inputs holds.
    RevertGuard { cond: String },
    /// Straight-line pure body: optional require/assignment lines
    /// plus a return expression, all in input-slot form.
    Linear {
        lines: Vec<String>,
        return_expr: Option<String>,
    },
    /// ABI-decodes a tuple argument into memory and returns the
    /// memory pointer; reads through the pointer are the argument
    /// words themselves.
    DecodePtr { arg_words: Vec<String> },
    /// Checked arithmetic: every branch either reverts with a
    /// panic or reaches the same return expression. The operator
    /// at source level implies the panic guard, so the call site
    /// reads as the plain expression.
    CheckedArith { return_expr: String },
    /// Dynamic bytes/string calldata decode: guards plus a return
    /// of (data pointer, length) read from calldata.
    DecodeBytes { return_expr: String },
    /// Pure if/else returning one expression per side, or a
    /// decoding guard in front of a single return. Inlines as a
    /// conditional expression or the plain return value.
    PureBranch { return_expr: String },
    Other,
}

fn line_has_side_effect(line: &str) -> bool {
    let t = line.trim();
    if t.contains(".call")
        || t.contains(".staticcall")
        || t.contains(".delegatecall")
        || t.contains(".callcode")
        || t.starts_with("emit ")
        || t.starts_with("log(")
        || t.starts_with("selfdestruct")
        || t.contains("create(")
        || t.contains("create2(")
        || t.starts_with("tstore(")
    {
        return true;
    }
    // Assignment to storage rather than to a local variable.
    if let Some((lhs, _)) = t.split_once(" = ") {
        let lhs = lhs.trim();
        if lhs.starts_with("storage") {
            return true;
        }
    }
    false
}

fn classify_helper(lines: &[String], returns: usize) -> HelperKind {
    let body: Vec<String> = lines
        .iter()
        .map(|l| l.trim().to_string())
        .filter(|l| !l.is_empty() && !l.starts_with("//"))
        .collect();
    if body.iter().all(|l| l == "return;") {
        return HelperKind::NoOp;
    }
    if body.iter().any(|l| line_has_side_effect(l)) {
        return HelperKind::Other;
    }
    // ABI tuple decode returning the free-memory pointer.
    if returns == 1
        && body
            .iter()
            .any(|l| l == "return (mload(64));" || l == "return mload(64);" || l == "return (free_mem);" || l == "return free_mem;")
        && body
            .iter()
            .filter(|l| l.starts_with("return"))
            .all(|l| {
                l == "return (mload(64));" || l == "return mload(64);" || l == "return (free_mem);" || l == "return free_mem;" || l == "return;"
            })
        && body.iter().any(|l| {
            l.contains("arg_") || l.contains("calldataload") || l.contains("msg.data.length")
        })
        && !body.iter().any(|l| l.contains("storage"))
    {
        let mut words: Vec<String> = Vec::new();
        for line in &body {
            let mut rest = line.as_str();
            while let Some(pos) = rest.find("arg_") {
                let tail = &rest[pos..];
                let end = tail
                    .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_' || c == '.'))
                    .unwrap_or(tail.len());
                let word = tail[..end].trim_end_matches('.').to_string();
                if !words.contains(&word) {
                    words.push(word);
                }
                rest = &tail[end.max(1)..];
            }
        }
        if !words.is_empty() {
            return HelperKind::DecodePtr { arg_words: words };
        }
    }
    // Revert guard: one conditional whose taken side reverts
    // (possibly after building revert data) and whose other side
    // returns. The condition must be stated over inputs directly.
    if returns == 0 {
        if let Some(first) = body.first() {
            if first.starts_with("if (") && first.ends_with(") {") {
                let cond = first[4..first.len() - 3].to_string();
                let cond_ok = !cond.contains("var_") && !cond.contains("phi_");
                let reverts = body.iter().filter(|l| l.contains("revert")).count();
                let returns_plain = body.iter().any(|l| l == "return;");
                if cond_ok && reverts >= 1 && returns_plain {
                    // if (!c) revert else return  ==  require(c)
                    // if (c) revert else return   ==  require(!c)
                    let required = if let Some(inner) = cond.strip_prefix('!') {
                        inner.trim().to_string()
                    } else {
                        format!("!({cond})")
                    };
                    return HelperKind::RevertGuard { cond: required };
                }
            }
        }
    }
    // Checked arithmetic with panic branches.
    if returns == 1
        && body.iter().any(|l| l.contains("Panic("))
        && body.iter().all(|l| {
            !line_has_side_effect(l)
                && !l.contains("storage")
                && !l.contains("mload")
                && !l.contains("goto")
                && !l.contains("label_")
                && !l.contains("internal_")
        })
    {
        let return_exprs: Vec<String> = body
            .iter()
            .filter_map(|l| {
                l.strip_prefix("return (")
                    .and_then(|x| x.strip_suffix(");"))
                    .map(|x| x.to_string())
                    .or_else(|| {
                        l.strip_prefix("return ")
                            .and_then(|x| x.strip_suffix(';'))
                            .map(|x| x.to_string())
                    })
            })
            .collect();
        let reverts_ok = body
            .iter()
            .filter(|l| l.contains("revert"))
            .all(|l| l.contains("Panic("));
        // A return expression reading a phi variable would lose
        // the phi assignments, which live in predecessor blocks
        // of the helper region, when inlined at a call site.
        if return_exprs.len() == 1
            && reverts_ok
            && phi_tokens(&return_exprs[0]).is_empty()
        {
            return HelperKind::CheckedArith {
                return_expr: return_exprs[0].clone(),
            };
        }
    }
    // Dynamic bytes decode: return (ptr + 32, calldataload(ptr)).
    if returns == 2
        && body.iter().all(|l| {
            !line_has_side_effect(l) && !l.contains("storage") && !l.contains("phi_")
        })
    {
        if let Some(last) = body.last() {
            if last.contains("calldataload(") && last.starts_with("return (") {
                if let Some(inner) = last
                    .strip_prefix("return (")
                    .and_then(|x| x.strip_suffix(");"))
                {
                    return HelperKind::DecodeBytes {
                        return_expr: inner.to_string(),
                    };
                }
            }
        }
    }
    // Pure branch / decode guard: no side effects, no storage
    // writes, every path returns or reverts without a reason.
    if returns == 1
        && body.iter().all(|l| {
            !line_has_side_effect(l)
                && !l.contains("goto")
                && !l.contains("label_")
                && !l.contains("internal_")
                && !l.contains("phi_")
        })
        && body.iter().any(|l| l.starts_with("if (") || l.starts_with("require("))
    {
        let mut returns_found: Vec<String> = Vec::new();
        let mut cond: Option<String> = None;
        let mut ok = true;
        for line in &body {
            if let Some(inner) = line
                .strip_prefix("return (")
                .and_then(|x| x.strip_suffix(");"))
                .or_else(|| {
                    line.strip_prefix("return ")
                        .and_then(|x| x.strip_suffix(';'))
                })
            {
                returns_found.push(inner.to_string());
            } else if line.starts_with("if (") && line.ends_with(") {") {
                if cond.is_some() {
                    ok = false;
                }
                cond = Some(line[4..line.len() - 3].to_string());
            } else if line == "} else {" || line == "}" || line == "revert();" {
            } else if line.starts_with("require(") {
                // Decoding/validation guard: implied at source level.
            } else {
                ok = false;
            }
        }
        if ok {
            match (cond, returns_found.len()) {
                (Some(cond), 2) => {
                    return HelperKind::PureBranch {
                        return_expr: format!(
                            "({cond}) ? ({}) : ({})",
                            returns_found[0], returns_found[1]
                        ),
                    };
                }
                (None, 1) => {
                    return HelperKind::PureBranch {
                        return_expr: returns_found[0].clone(),
                    };
                }
                (Some(_), 1) => {
                    // Guarded decode: the other side reverts.
                    return HelperKind::PureBranch {
                        return_expr: returns_found[0].clone(),
                    };
                }
                _ => {}
            }
        }
    }
    // Straight-line pure body.
    let structured = body.iter().any(|l| {
        l.starts_with("if ")
            || l.starts_with("if(")
            || l.starts_with("while")
            || l.starts_with("goto")
            || l.starts_with("label_")
            || l.starts_with('}')
    });
    if !structured && !body.is_empty() && body.len() <= 16 {
        let last = body.last().unwrap();
        let return_expr = if last == "return;" {
            Some(None)
        } else if let Some(inner) = last
            .strip_prefix("return (")
            .and_then(|s| s.strip_suffix(");"))
        {
            Some(Some(inner.to_string()))
        } else if let Some(inner) = last
            .strip_prefix("return ")
            .and_then(|s| s.strip_suffix(';'))
        {
            Some(Some(inner.to_string()))
        } else {
            None
        };
        if let Some(return_expr) = return_expr {
            let mut lines = Vec::new();
            let mut ok = true;
            let mut assigned_phi: BTreeSet<String> = BTreeSet::new();
            for line in &body[..body.len() - 1] {
                if line.starts_with("require(") {
                    // Checked-arithmetic panic guards are implied
                    // by the operator at source level; other
                    // requires carry contract meaning and stay.
                    if line.contains("Panic(17)") || line.contains("Panic(18)") {
                        continue;
                    }
                    lines.push(line.clone());
                } else if line.contains(" = ")
                    && (line.starts_with("var_")
                        || line.starts_with("phi_")
                        || line.starts_with('('))
                {
                    if line.contains("internal_") {
                        ok = false;
                        break;
                    }
                    for token in phi_tokens(line) {
                        if line.starts_with(&format!("{token} =")) {
                            assigned_phi.insert(token);
                        }
                    }
                    lines.push(line.clone());
                } else {
                    ok = false;
                    break;
                }
            }
            // A phi read without an assignment inside the template
            // would lose its origin when inlined.
            if ok {
                let mut all = lines.join("\n");
                if let Some(expr) = &return_expr {
                    all.push_str(expr);
                }
                if phi_tokens(&all)
                    .iter()
                    .any(|t| !assigned_phi.contains(t))
                {
                    ok = false;
                }
            }
            if ok {
                return HelperKind::Linear {
                    lines,
                    return_expr,
                };
            }
        }
    }
    HelperKind::Other
}

/// Input slots referenced by a helper template, as slot indices
/// where in0 is the topmost (last) call argument.
fn template_inputs(text: &str) -> BTreeSet<usize> {
    let bytes = text.as_bytes();
    let mut out = BTreeSet::new();
    let mut i = 0;
    while i + 2 < bytes.len() {
        if &text[i..i + 2] == "in"
            && bytes[i + 2].is_ascii_digit()
            && (i == 0 || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
        {
            let mut j = i + 2;
            while j < bytes.len() && bytes[j].is_ascii_digit() {
                j += 1;
            }
            if let Ok(k) = text[i + 2..j].parse::<usize>() {
                out.insert(k);
            }
            i = j;
        } else {
            i += 1;
        }
    }
    out
}

pub struct Decompiler {
    fe: Frontend,
    /// Internal function entry pc -> index into internal list.
    internal_ids: HashMap<usize, usize>,
    internal_done: HashMap<usize, (usize, usize)>, // params, returns
    internal_in_progress: HashSet<usize>,
    internal_funcs: Vec<FuncOut>,
    internal_call_args: HashMap<usize, usize>,
    helper_kinds: HashMap<usize, HelperKind>,
    decode_ptrs: HashMap<String, Vec<String>>,
    used_storage: BTreeSet<String>,
    used_events: BTreeSet<String>,
    var_counter: usize,
}

impl Decompiler {
    pub fn new(code: &[u8]) -> Self {
        Decompiler {
            fe: frontend(code),
            internal_ids: HashMap::new(),
            internal_done: HashMap::new(),
            internal_in_progress: HashSet::new(),
            internal_funcs: Vec::new(),
            internal_call_args: HashMap::new(),
            helper_kinds: HashMap::new(),
            decode_ptrs: HashMap::new(),
            used_storage: BTreeSet::new(),
            used_events: BTreeSet::new(),
            var_counter: 0,
        }
    }

    fn fresh_var(&mut self) -> String {
        let v = format!("var_{}", self.var_counter);
        self.var_counter += 1;
        v
    }

    pub fn decompile(&mut self) -> String {
        let mut funcs: Vec<FuncOut> = Vec::new();
        let infos = self.fe.functions.clone();
        for info in &infos {
            let f = self.decompile_selector(info);
            funcs.push(f);
        }
        let mut out = String::new();
        out.push_str("// decompiled by cfg-decompiler (CFG structuring pilot)\n\n");
        out.push_str(&self.storage_decls());
        if !self.used_events.is_empty() {
            out.push_str("\n// events:\n");
            for ev in &self.used_events {
                out.push_str(&format!("event {ev};\n"));
            }
        }
        out.push('\n');
        for f in &funcs {
            out.push_str(&f.header);
            out.push_str(" {\n");
            for line in renumber_vars(&f.lines) {
                out.push_str(&line);
                out.push('\n');
            }
            out.push_str("}\n\n");
        }
        // Internal definitions whose call sites were all inlined
        // are dropped, iteratively, since dropping one can orphan
        // helpers only it referenced.
        let mut internal = std::mem::take(&mut self.internal_funcs);
        loop {
            let mut referenced: BTreeSet<String> = BTreeSet::new();
            let mut scan = |lines: &[String]| {
                for line in lines {
                    let mut rest = line.as_str();
                    while let Some(pos) = rest.find("internal_") {
                        let tail = &rest[pos..];
                        let end = tail
                            .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
                            .unwrap_or(tail.len());
                        referenced.insert(tail[..end].to_string());
                        rest = &tail[end.max(1)..];
                    }
                }
            };
            for f in &funcs {
                scan(&f.lines);
            }
            for f in &internal {
                scan(&f.lines);
            }
            let before = internal.len();
            internal.retain(|f| referenced.contains(&f.name));
            if internal.len() == before {
                break;
            }
        }
        for f in &internal {
            let args_max = self
                .internal_call_args
                .get(&f.entry)
                .copied()
                .unwrap_or(0);
            let params = args_max.max(f.params);
            let param_list: Vec<String> =
                (0..params).map(|i| format!("uint256 param_{i}")).collect();
            let ret_list = if f.returns == 0 {
                String::new()
            } else {
                format!(
                    " returns ({})",
                    (0..f.returns)
                        .map(|_| "uint256".to_string())
                        .collect::<Vec<_>>()
                        .join(", ")
                )
            };
            out.push_str(&format!("// internal function at 0x{:x}\n", f.entry));
            out.push_str(&format!(
                "function {}({}) internal{ret_list} {{\n",
                f.name,
                param_list.join(", ")
            ));
            for line in renumber_vars(&f.lines) {
                out.push_str(&rename_inputs(&line, args_max, params));
                out.push('\n');
            }
            out.push_str("}\n\n");
        }
        if false {
        for f in &internal {
            out.push_str(&format!("// internal function at 0x{:x}\n", f.entry));
            out.push_str(&f.header);
            out.push_str(" {\n");
            for line in &f.lines {
                out.push_str(line);
                out.push('\n');
            }
            out.push_str("}\n\n");
        }
        }
        surface::recover_surface(&out)
    }

    fn storage_decls(&self) -> String {
        let mut out = String::from("// storage:\n");
        let mut seen = BTreeSet::new();
        for rec in &self.fe.storage {
            let name = storage_name(rec.slot, rec.offset, &self.fe.storage);
            if !seen.insert(name.clone()) {
                continue;
            }
            out.push_str(&format!(
                "{} {}; // slot {}, offset {}\n",
                rec.type_name,
                name,
                expr::render_const(&rec.slot),
                rec.offset
            ));
        }
        for name in &self.used_storage {
            if !seen.contains(name) {
                out.push_str(&format!("uint256 {name}; // inferred from use\n"));
            }
        }
        out
    }


    /// Stack left by the dispatcher at a public entry point.
    /// Compilers leave different residue there (a zero word under
    /// the selector, just the selector, and so on) and function
    /// bodies read it, so it is derived by simulating the
    /// dispatcher prefix with the selector known rather than
    /// guessed. Any shape the simulation cannot prove yields an
    /// empty seed, never an invented one.
    fn dispatcher_stack(&self, selector: [u8; 4], offset: usize) -> Vec<E> {
        let sel = U256::from(u32::from_be_bytes(selector));
        let by_pc: std::collections::HashMap<usize, &Instr> =
            self.fe.instrs.iter().map(|i| (i.pc, i)).collect();
        let mut stack: Vec<E> = Vec::new();
        let mut pc = 0usize;
        for _ in 0..20_000 {
            if pc == offset {
                return stack;
            }
            let Some(instr) = by_pc.get(&pc) else {
                return Vec::new();
            };
            let next = pc + 1 + if (0x60..=0x7f).contains(&instr.op) {
                (instr.op - 0x5f) as usize
            } else {
                0
            };
            let pop = |stack: &mut Vec<E>| stack.pop();
            match instr.op {
                0x5f..=0x7f => stack.push(Rc::new(Expr::Const(
                    instr.arg.unwrap_or(U256::ZERO),
                ))),
                0x50 => {
                    pop(&mut stack);
                }
                0x80..=0x8f => {
                    let n = (instr.op - 0x7f) as usize;
                    if stack.len() < n {
                        return Vec::new();
                    }
                    let e = stack[stack.len() - n].clone();
                    stack.push(e);
                }
                0x90..=0x9f => {
                    let n = (instr.op - 0x8f) as usize;
                    if stack.len() <= n {
                        return Vec::new();
                    }
                    let top = stack.len() - 1;
                    stack.swap(top, top - n);
                }
                0x35 => {
                    // calldataload(0) carries the selector in its
                    // top four bytes.
                    let off = pop(&mut stack);
                    match off.as_ref().and_then(as_const) {
                        Some(o) if o == U256::ZERO => {
                            stack.push(Rc::new(Expr::Const(sel << 224)));
                        }
                        _ => stack.push(unknown()),
                    }
                }
                0x36 => stack.push(var("msg.data.length")),
                0x34 => stack.push(var("msg.value")),
                0x33 => stack.push(var("msg.sender")),
                0x51 => {
                    let off = pop(&mut stack);
                    match off.as_ref().and_then(as_const) {
                        Some(o) if o == U256::from(64) => {
                            stack.push(var("free_mem"));
                        }
                        _ => stack.push(unknown()),
                    }
                }
                0x52 | 0x53 => {
                    pop(&mut stack);
                    pop(&mut stack);
                }
                0x01..=0x1d => {
                    let arity = if matches!(instr.op, 0x15 | 0x19) {
                        1
                    } else {
                        2
                    };
                    let mut args = Vec::new();
                    for _ in 0..arity {
                        match pop(&mut stack) {
                            Some(e) => args.push(e),
                            None => return Vec::new(),
                        }
                    }
                    let consts: Option<Vec<U256>> =
                        args.iter().map(as_const).collect();
                    match consts {
                        Some(c) => {
                            let v = match instr.op {
                                0x01 => c[0].wrapping_add(c[1]),
                                0x02 => c[0].wrapping_mul(c[1]),
                                0x03 => c[0].wrapping_sub(c[1]),
                                0x04 => {
                                    if c[1] == U256::ZERO {
                                        U256::ZERO
                                    } else {
                                        c[0] / c[1]
                                    }
                                }
                                0x06 => {
                                    if c[1] == U256::ZERO {
                                        U256::ZERO
                                    } else {
                                        c[0] % c[1]
                                    }
                                }
                                0x10 | 0x12 => {
                                    U256::from((c[0] < c[1]) as u64)
                                }
                                0x11 | 0x13 => {
                                    U256::from((c[0] > c[1]) as u64)
                                }
                                0x14 => U256::from((c[0] == c[1]) as u64),
                                0x15 => U256::from((c[0] == U256::ZERO) as u64),
                                0x16 => c[0] & c[1],
                                0x17 => c[0] | c[1],
                                0x18 => c[0] ^ c[1],
                                0x19 => !c[0],
                                0x1b => {
                                    if c[0] < U256::from(256) {
                                        c[1] << c[0].as_limbs()[0] as usize
                                    } else {
                                        U256::ZERO
                                    }
                                }
                                0x1c => {
                                    if c[0] < U256::from(256) {
                                        c[1] >> c[0].as_limbs()[0] as usize
                                    } else {
                                        U256::ZERO
                                    }
                                }
                                _ => return Vec::new(),
                            };
                            stack.push(Rc::new(Expr::Const(v)));
                        }
                        None => stack.push(unknown()),
                    }
                }
                0x56 => {
                    let dest = pop(&mut stack).as_ref().and_then(as_const);
                    match dest {
                        Some(d) => pc = d.as_limbs()[0] as usize,
                        None => return Vec::new(),
                    }
                    continue;
                }
                0x57 => {
                    let dest = pop(&mut stack).as_ref().and_then(as_const);
                    let cond = pop(&mut stack).as_ref().and_then(as_const);
                    match (dest, cond) {
                        (Some(d), Some(c)) => {
                            pc = if c != U256::ZERO {
                                d.as_limbs()[0] as usize
                            } else {
                                next
                            };
                        }
                        // A guard on calldata length or callvalue:
                        // the dispatch path is the side that does
                        // not immediately revert.
                        (Some(d), None) => {
                            let mut p = next;
                            let mut reverts = false;
                            for _ in 0..8 {
                                match by_pc.get(&p) {
                                    Some(i) if i.op == 0xfd || i.op == 0xfe => {
                                        reverts = true;
                                        break;
                                    }
                                    Some(i) if i.op == 0x5b => break,
                                    Some(i) => {
                                        p += 1
                                            + if (0x60..=0x7f).contains(&i.op) {
                                                (i.op - 0x5f) as usize
                                            } else {
                                                0
                                            };
                                    }
                                    None => break,
                                }
                            }
                            pc = if reverts {
                                d.as_limbs()[0] as usize
                            } else {
                                next
                            };
                        }
                        _ => return Vec::new(),
                    }
                    continue;
                }
                0x5b => {}
                _ => return Vec::new(),
            }
            pc = next;
        }
        Vec::new()
    }

    fn decompile_selector(&mut self, info: &FunctionInfo) -> FuncOut {
        let sel_hex = format!(
            "{:02x}{:02x}{:02x}{:02x}",
            info.selector[0], info.selector[1], info.selector[2], info.selector[3]
        );
        let (name, arg_types) = match dict::local_signature(info.selector) {
            Some(sig) => {
                let name = sig.split('(').next().unwrap_or(sig).to_string();
                (name, split_types(sig))
            }
            None => (format!("func_{sel_hex}"), info.arguments.clone()),
        };
        let words = arg_word_names(&arg_types);
        let params: Vec<String> = arg_types
            .iter()
            .enumerate()
            .map(|(i, t)| format!("{t} arg_{i}"))
            .collect();
        let mutability = if info.mutability.is_empty() || info.mutability == "nonpayable" {
            String::new()
        } else {
            format!(" {}", info.mutability)
        };
        let header = format!(
            "function {name}({}){mutability} // selector 0x{sel_hex}",
            params.join(", ")
        );
        let ctx = Ctx {
            arg_words: words,
            internal: false,
            seed_stack: self.dispatcher_stack(info.selector, info.offset),
        };
        let (mut lines, blocks, gotos, mut unstructured, _, _) =
            self.structure_function(info.offset, &ctx);
        // A public body has no input slots: any inN left is an
        // operand the analysis lost. Render it unknown and say
        // so, instead of presenting a fabricated parameter.
        let mut lost = 0usize;
        for line in lines.iter_mut() {
            let replaced = rename_inputs(line, 0, 0);
            if replaced != *line {
                lost += 1;
                *line = replaced;
            }
        }
        if lost > 0 {
            unstructured.push(format!(
                "{lost} line(s) read operands lost in analysis, rendered unknown"
            ));
        }
        for note in &unstructured {
            lines.push(format!("    // unstructured: {note}"));
        }
        FuncOut {
            name,
            header,
            entry: info.offset,
            internal: false,
            params: arg_types.len(),
            returns: 0,
            lines,
            blocks,
            gotos,
            unstructured,
        }
    }
}

#[derive(Clone)]
struct Ctx {
    /// Calldata word index -> rendered argument name.
    arg_words: Vec<String>,
    internal: bool,
    /// Stack the dispatcher leaves at a public entry point,
    /// derived by simulating the dispatcher prefix with the
    /// selector known. Empty for internal regions, whose inputs
    /// are modeled as inN slots instead.
    seed_stack: Vec<E>,
}

pub fn split_types(sig: &str) -> Vec<String> {
    let inner = match (sig.find('('), sig.rfind(')')) {
        (Some(a), Some(b)) if b > a + 1 => &sig[a + 1..b],
        _ => return Vec::new(),
    };
    let mut out = Vec::new();
    let mut depth = 0i32;
    let mut cur = String::new();
    for c in inner.chars() {
        match c {
            '(' => {
                depth += 1;
                cur.push(c);
            }
            ')' => {
                depth -= 1;
                cur.push(c);
            }
            ',' if depth == 0 => {
                out.push(cur.trim().to_string());
                cur.clear();
            }
            _ => cur.push(c),
        }
    }
    if !cur.trim().is_empty() {
        out.push(cur.trim().to_string());
    }
    out
}

/// Words occupied by one ABI type in calldata head.
fn type_words(t: &str) -> usize {
    if t.starts_with('(') && t.ends_with(')') {
        split_types(&format!("f{t}"))
            .iter()
            .map(|m| type_words(m))
            .sum()
    } else if let Some(open) = t.rfind('[') {
        let (elem, size) = t.split_at(open);
        let n: usize = size
            .trim_matches(|c| c == '[' || c == ']')
            .parse()
            .unwrap_or(1);
        type_words(elem) * n.max(1)
    } else {
        1
    }
}

fn arg_word_names(types: &[String]) -> Vec<String> {
    let mut out = Vec::new();
    for (i, t) in types.iter().enumerate() {
        let w = type_words(t);
        if w == 1 {
            out.push(format!("arg_{i}"));
        } else {
            for j in 0..w {
                out.push(format!("arg_{i}.{j}"));
            }
        }
    }
    out
}

pub fn storage_name(slot: U256, offset: u8, records: &[StorageRecord]) -> String {
    let packed = records
        .iter()
        .filter(|r| r.slot == slot)
        .count()
        > 1;
    let base = if slot <= U256::from(u64::MAX) {
        format!("storage_{}", slot.as_limbs()[0])
    } else {
        format!("storage_{:x}", slot & U256::from(0xffff_ffffu64))
    };
    if packed && offset != 0 {
        format!("{base}_{offset}")
    } else {
        base
    }
}

// ------------------------------------------------------------------
// Region analysis: abstract interpretation with fixpoint merge
// ------------------------------------------------------------------

struct Region {
    blocks: BTreeMap<usize, BlockOut>,
    inputs: usize,
    returns: usize,
    unstructured: Vec<String>,
}

impl Decompiler {
    fn block_instrs(&self, block: &Block) -> Vec<Instr> {
        let start = self
            .fe
            .instrs
            .partition_point(|i| i.pc < block.start);
        let end = self
            .fe
            .instrs
            .partition_point(|i| i.pc <= block.end);
        self.fe.instrs[start..end].to_vec()
    }

    /// Analyze the region starting at `entry`. Internal calls are
    /// followed into their own regions (recursively) and rendered as
    /// call statements; the continuation block stays in this region.
    fn analyze_region(&mut self, entry: usize, ctx: &Ctx) -> Region {
        let mut states: HashMap<usize, State> = HashMap::new();
        let mut outs: BTreeMap<usize, BlockOut> = BTreeMap::new();
        let mut queue: VecDeque<usize> = VecDeque::new();
        let mut unstructured = Vec::new();
        let mut returns = 0usize;
        states.insert(
            entry,
            State {
                stack: ctx.seed_stack.clone(),
                ..State::default()
            },
        );
        queue.push_back(entry);
        let mut iterations = 0usize;
        let mut exec_count: HashMap<usize, usize> = HashMap::new();
        // Last abstract state carried on each control-flow edge,
        // kept so merge (phi) values can be assigned explicitly on
        // the predecessor side where their origin is known.
        let mut edge_states: HashMap<(usize, usize), State> = HashMap::new();
        while let Some(pc) = queue.pop_front() {
            iterations += 1;
            let count = exec_count.entry(pc).or_insert(0);
            *count += 1;
            if *count > 24 {
                // Widening by freezing: loops that keep growing the
                // abstract stack stop propagating after a bounded
                // number of re-executions.
                continue;
            }
            if iterations > 60_000 {
                unstructured.push(format!("analysis budget exceeded at 0x{pc:x}"));
                break;
            }
            let Some(block) = self.fe.blocks.get(&pc).cloned() else {
                unstructured.push(format!("no CFG block at 0x{pc:x}"));
                continue;
            };
            let in_state = states.get(&pc).cloned().unwrap_or_default();
            let (out, edges) = self.exec_block(&block, in_state, ctx, &mut unstructured);
            if let Some(Term::ReturnJump(values)) = &out.term {
                returns = returns.max(values.len());
            }
            outs.insert(pc, out);
            for (succ, succ_state) in edges {
                edge_states.insert((pc, succ), succ_state.clone());
                let merged = match states.get(&succ) {
                    None => {
                        states.insert(succ, succ_state);
                        true
                    }
                    Some(old) => {
                        let (m, changed) = merge_states(old, &succ_state, succ);
                        if changed {
                            states.insert(succ, m);
                        }
                        changed
                    }
                };
                if merged {
                    if !queue.contains(&succ) {
                        queue.push_back(succ);
                    }
                }
            }
        }
        materialize_phi_assignments(&mut outs, &states, &edge_states);
        canonicalize_region_paths(&mut outs);
        // Accesses resolved only at this stage still declare
        // their root slot.
        let mut resolved_roots: Vec<StoragePath> = Vec::new();
        for out in outs.values() {
            for stmt in &out.stmts {
                collect_stmt_paths(stmt, &mut resolved_roots);
            }
        }
        for path in &resolved_roots {
            self.register_path(path);
        }
        eliminate_temporaries(&mut outs);
        let inputs = states.values().map(|s| s.inputs).max().unwrap_or(0);
        Region {
            blocks: outs,
            inputs,
            returns,
            unstructured,
        }
    }
}


/// Phi variable names appearing in rendered text.
fn phi_tokens(text: &str) -> Vec<String> {
    let bytes = text.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    while i + 4 < bytes.len() {
        if &text[i..i + 4] == "phi_"
            && (i == 0 || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
        {
            let mut j = i + 4;
            while j < bytes.len() && (bytes[j].is_ascii_hexdigit() || bytes[j] == b'_') {
                j += 1;
            }
            // Shape is phi_<hex block>_<slot>; require the slot part.
            let token = &text[i..j];
            if token.matches('_').count() == 2 {
                out.push(token.to_string());
            }
            i = j;
        } else {
            i += 1;
        }
    }
    out
}


/// A merge value is only readable if every predecessor path shows
/// where it came from. For each phi variable that is actually used,
/// append an explicit assignment to each predecessor block carrying
/// the abstract stack value that edge transported. A predecessor
/// whose stack has no such slot assigns an explicit unknown marker
/// instead of inventing a value.

fn subst_stmt(stmt: &mut Stmt, name: &str, replacement: &E) {
    match stmt {
        Stmt::Assign(_, e) | Stmt::Expr(e) => {
            *e = subst_var(e, name, replacement)
        }
        Stmt::SStore(path, e) | Stmt::TStore(path, e) => {
            *path = subst_path(path, name, replacement);
            *e = subst_var(e, name, replacement);
        }
        Stmt::Log { topics, data, data_raw } => {
            for t in topics.iter_mut().chain(data.iter_mut()) {
                *t = subst_var(t, name, replacement);
            }
            if let Some(raw) = data_raw {
                *raw = subst_var(raw, name, replacement);
            }
        }
        Stmt::Return(words) => {
            for w in words.iter_mut() {
                *w = subst_var(w, name, replacement);
            }
        }
        Stmt::ReturnRaw(a, b) => {
            *a = subst_var(a, name, replacement);
            *b = subst_var(b, name, replacement);
        }
        Stmt::SelfDestruct(a) => *a = subst_var(a, name, replacement),
        // Lines inlined from a classified helper are already
        // rendered text; substitute the phi name as a whole word
        // so a spurious phi does not leak into the output.
        Stmt::Raw(line) => {
            let replacement = render(replacement, 0);
            let mut out = String::with_capacity(line.len());
            let mut rest = line.as_str();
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
                    out.push_str(&format!("({replacement})"));
                } else {
                    out.push_str(name);
                }
                rest = &rest[after..];
            }
            out.push_str(rest);
            *line = out;
        }
        _ => {}
    }
}

fn materialize_phi_assignments(
    outs: &mut BTreeMap<usize, BlockOut>,
    states: &HashMap<usize, State>,
    edge_states: &HashMap<(usize, usize), State>,
) {
    // Used phi variables, from rendered statements and terminators.
    let mut used: BTreeSet<String> = BTreeSet::new();
    for out in outs.values() {
        for stmt in &out.stmts {
            for line in render_stmt(stmt) {
                used.extend(phi_tokens(&line));
            }
        }
        if let Some(term) = &out.term {
            let text = match term {
                Term::Jumpi { cond, .. } => render(cond, 0),
                Term::ReturnJump(values) => values
                    .iter()
                    .map(|v| render(v, 0))
                    .collect::<Vec<_>>()
                    .join(","),
                Term::Goto(dest) => render(dest, 0),
                _ => String::new(),
            };
            used.extend(phi_tokens(&text));
        }
    }
    // A phi created by an intermediate fixpoint state is spurious
    // when every predecessor edge finally carries the identical
    // value: substitute it away instead of assigning it.
    // Edges that must assign a phi: every edge into a block whose
    // entry stack carries the phi in some slot, where the edge
    // itself transports a different value in that slot. Edges that
    // already carry the phi need no assignment.
    let out_blocks: BTreeSet<usize> = outs.keys().copied().collect();
    let phi_edges = |phi: &str| -> Vec<(usize, Option<E>)> {
        let mut out = Vec::new();
        for ((pred, succ), state) in edge_states {
            if !out_blocks.contains(pred) {
                continue;
            }
            let Some(entry) = states.get(succ) else {
                continue;
            };
            for (slot, e) in entry.stack.iter().enumerate() {
                if matches!(&**e, Expr::Var(n) if n == phi) {
                    let value = state.stack.get(slot).cloned();
                    if matches!(&value, Some(v) if matches!(&**v, Expr::Var(n) if n == phi)) {
                        continue;
                    }
                    out.push((*pred, value));
                }
            }
        }
        out
    };
    // Substitute spurious phi values repeatedly: a replacement
    // value can itself read another spurious phi, and only the
    // fixpoint leaves no intermediate merge names behind.
    let mut spurious: Vec<(String, E)> = Vec::new();
    for _ in 0..16 {
        let mut round: Vec<(String, E)> = Vec::new();
        for phi in &used {
            if spurious.iter().any(|(n, _)| n == phi) {
                continue;
            }
            let edges = phi_edges(phi);
            let values: Vec<E> = edges.iter().filter_map(|(_, v)| v.clone()).collect();
            if !edges.is_empty()
                && values.len() == edges.len()
                && values.iter().all(|v| expr::key(v) == expr::key(&values[0]))
                && !phi_tokens(&render(&values[0], 0)).contains(phi)
            {
                round.push((phi.clone(), values[0].clone()));
            }
        }
        if round.is_empty() {
            break;
        }
        for (phi, value) in &round {
            for out in outs.values_mut() {
                for stmt in &mut out.stmts {
                    subst_stmt(stmt, phi, value);
                }
                if let Some(term) = &mut out.term {
                    match term {
                        Term::Jumpi { cond, .. } => *cond = subst_var(cond, phi, value),
                        Term::ReturnJump(values) => {
                            for v in values.iter_mut() {
                                *v = subst_var(v, phi, value);
                            }
                        }
                        Term::Goto(dest) => *dest = subst_var(dest, phi, value),
                        _ => {}
                    }
                }
            }
        }
        for (phi, value) in &round {
            used.remove(phi);
            for token in phi_tokens(&render(value, 0)) {
                used.insert(token);
            }
        }
        spurious.extend(round);
    }
    let spurious_names: BTreeSet<String> =
        spurious.iter().map(|(n, _)| n.clone()).collect();
    let mut used: BTreeSet<String> = used.difference(&spurious_names).cloned().collect();
    for (_, value) in &spurious {
        for token in phi_tokens(&render(value, 0)) {
            if !spurious_names.contains(&token) {
                used.insert(token);
            }
        }
    }
    // Assignments per predecessor block: (phi name, value).
    let mut per_pred: BTreeMap<usize, Vec<(String, Option<E>)>> = BTreeMap::new();
    let mut work: Vec<String> = used.into_iter().collect();
    let mut seen: BTreeSet<String> = BTreeSet::new();
    while let Some(phi) = work.pop() {
        if !seen.insert(phi.clone()) {
            continue;
        }
        for (pred, value) in phi_edges(&phi) {
            per_pred.entry(pred).or_default().push((phi.clone(), value));
        }
    }
    for (pred, mut assigns) in per_pred {
        // Order so an assignment whose value reads another phi
        // assigned in this same block runs after it; break a cycle
        // (value swap around a loop) through a temporary.
        assigns.sort_by(|a, b| a.0.cmp(&b.0));
        assigns.dedup_by(|a, b| {
            a.0 == b.0
                && match (&a.1, &b.1) {
                    (Some(x), Some(y)) => expr::key(x) == expr::key(y),
                    (None, None) => true,
                    _ => false,
                }
        });
        let mut ordered: Vec<(String, Option<E>)> = Vec::new();
        let mut remaining = assigns;
        let mut temp_counter = 0usize;
        let mut temps: Vec<(String, E)> = Vec::new();
        while !remaining.is_empty() {
            let lhs: BTreeSet<&str> = remaining.iter().map(|(n, _)| n.as_str()).collect();
            let ready = remaining.iter().position(|(_, v)| {
                v.as_ref()
                    .map(|e| {
                        phi_tokens(&render(e, 0))
                            .iter()
                            .all(|t| !lhs.contains(t.as_str()))
                    })
                    .unwrap_or(true)
            });
            match ready {
                Some(idx) => ordered.push(remaining.remove(idx)),
                None => {
                    // Cycle: snapshot one value into a temporary and
                    // let the rest read the temporary.
                    let (name, value) = remaining[0].clone();
                    if let Some(v) = value {
                        let temp = format!("phi_tmp_{pred:x}_{temp_counter}");
                        temp_counter += 1;
                        temps.push((temp.clone(), v));
                        remaining[0].1 = Some(var(temp));
                        let _ = name;
                    } else {
                        ordered.push(remaining.remove(0));
                    }
                }
            }
        }
        if let Some(out) = outs.get_mut(&pred) {
            for (temp, value) in temps {
                out.stmts.push(Stmt::Assign(temp, value));
            }
            for (phi, value) in ordered {
                match value {
                    Some(v) => out.stmts.push(Stmt::Assign(phi, v)),
                    None => {
                        out.stmts.push(Stmt::Comment(format!(
                            "{phi} has no stack value on this path"
                        )));
                        out.stmts.push(Stmt::Assign(phi, unknown()));
                    }
                }
            }
        }
    }
}

/// Resolve storage paths through assignments in one region.
/// A variable assigned a proven slot computation (a mapping
/// hash, a field offset from one, or another bound variable)
/// carries that path to every access through it, including
/// merge variables assigned the same path on every predecessor
/// edge. A variable assigned different paths on different
/// edges carries none: accesses through it stay raw and marked
/// rather than claiming one side's entry.
fn canonicalize_region_paths(outs: &mut BTreeMap<usize, BlockOut>) {
    // Assignment sites per plain variable name.
    let mut assigns: BTreeMap<String, Vec<E>> = BTreeMap::new();
    for out in outs.values() {
        for stmt in &out.stmts {
            if let Stmt::Assign(name, e) = stmt {
                if is_plain_var(name) {
                    assigns.entry(name.clone()).or_default().push(e.clone());
                }
            }
        }
    }
    let mut bindings: HashMap<String, StoragePath> = HashMap::new();
    let mut conflicted: BTreeSet<String> = BTreeSet::new();
    // Iterate so alias chains resolve regardless of block order.
    for _ in 0..8 {
        let mut changed = false;
        for (name, values) in &assigns {
            if conflicted.contains(name) {
                continue;
            }
            let mut found: Option<StoragePath> = None;
            let mut conflict = false;
            for value in values {
                let path = slot_path_of_bound(value, &bindings);
                if matches!(
                    path,
                    StoragePath::Mapping { .. } | StoragePath::Field { .. }
                ) {
                    match &found {
                        None => found = Some(path),
                        Some(prev) if path_key(prev) != path_key(&path) => {
                            conflict = true;
                        }
                        _ => {}
                    }
                } else if !values.iter().all(|v| {
                    matches!(
                        slot_path_of_bound(v, &bindings),
                        StoragePath::Mapping { .. } | StoragePath::Field { .. }
                    )
                }) {
                    // One assignment is not a proven slot value,
                    // so the variable is not always this path.
                    // It may still resolve in a later round when
                    // an alias target binds; only a proven
                    // different path is a hard conflict.
                    if found.is_some() {
                        conflict = true;
                    }
                }
            }
            if conflict {
                conflicted.insert(name.clone());
                if bindings.remove(name).is_some() {
                    changed = true;
                }
            } else if let Some(path) = found {
                // Every assignment must be the same proven path.
                let all_same = values.iter().all(|v| {
                    let p = slot_path_of_bound(v, &bindings);
                    matches!(
                        p,
                        StoragePath::Mapping { .. } | StoragePath::Field { .. }
                    ) && path_key(&p) == path_key(&path)
                });
                if all_same
                    && bindings
                        .get(name)
                        .map(|old| path_key(old) != path_key(&path))
                        .unwrap_or(true)
                {
                    bindings.insert(name.clone(), path);
                    changed = true;
                }
            }
        }
        if !changed {
            break;
        }
    }
    if bindings.is_empty() {
        return;
    }
    for out in outs.values_mut() {
        for stmt in &mut out.stmts {
            resolve_stmt_paths(stmt, &bindings);
        }
        if let Some(term) = &mut out.term {
            match term {
                Term::Jumpi { cond, .. } => *cond = resolve_expr_paths(cond, &bindings),
                Term::ReturnJump(values) => {
                    for v in values.iter_mut() {
                        *v = resolve_expr_paths(v, &bindings);
                    }
                }
                Term::Goto(dest) => *dest = resolve_expr_paths(dest, &bindings),
                _ => {}
            }
        }
    }
}

fn is_plain_var(name: &str) -> bool {
    !name.is_empty()
        && name
            .chars()
            .all(|c| c.is_ascii_alphanumeric() || c == '_')
        && !name.chars().next().unwrap().is_ascii_digit()
}

/// Rewrite one path through the bindings: a raw variable with a
/// proven path becomes that path, and field or packed layers
/// resolve their parent the same way.
fn resolve_path(path: &StoragePath, bindings: &HashMap<String, StoragePath>) -> StoragePath {
    match path {
        StoragePath::Slot(c) => StoragePath::Slot(*c),
        StoragePath::Mapping { parent, key } => StoragePath::Mapping {
            parent: Box::new(resolve_path(parent, bindings)),
            key: resolve_expr_paths(key, bindings),
        },
        StoragePath::Field { parent, offset } => match resolve_path(parent, bindings) {
            StoragePath::Field {
                parent,
                offset: inner,
            } if inner + offset < 64 => StoragePath::Field {
                parent,
                offset: inner + offset,
            },
            parent => StoragePath::Field {
                parent: Box::new(parent),
                offset: *offset,
            },
        },
        StoragePath::PackedField {
            parent,
            bit_offset,
            bit_width,
        } => StoragePath::PackedField {
            parent: Box::new(resolve_path(parent, bindings)),
            bit_offset: *bit_offset,
            bit_width: *bit_width,
        },
        StoragePath::Raw(e) => {
            let resolved = slot_path_of_bound(e, bindings);
            if resolved.contains_raw() {
                StoragePath::Raw(resolve_expr_paths(e, bindings))
            } else {
                resolved
            }
        }
    }
}

fn resolve_expr_paths(e: &E, bindings: &HashMap<String, StoragePath>) -> E {
    match &**e {
        Expr::Bin(op, a, b) => bin(
            op,
            resolve_expr_paths(a, bindings),
            resolve_expr_paths(b, bindings),
        ),
        Expr::Un(op, a) => un(op, resolve_expr_paths(a, bindings)),
        Expr::Func(name, args) => func(
            name.clone(),
            args.iter()
                .map(|a| resolve_expr_paths(a, bindings))
                .collect(),
        ),
        Expr::SLoadPath(path) => {
            Rc::new(Expr::SLoadPath(resolve_path(path, bindings)))
        }
        Expr::TLoadPath(path) => {
            Rc::new(Expr::TLoadPath(resolve_path(path, bindings)))
        }
        Expr::Keccak { preimage, slice } => Rc::new(Expr::Keccak {
            preimage: preimage.as_ref().map(|words| {
                words
                    .iter()
                    .map(|w| resolve_expr_paths(w, bindings))
                    .collect()
            }),
            slice: slice.as_ref().map(|(off, len)| {
                (
                    resolve_expr_paths(off, bindings),
                    resolve_expr_paths(len, bindings),
                )
            }),
        }),
        Expr::MLoad(off) => Rc::new(Expr::MLoad(resolve_expr_paths(off, bindings))),
        Expr::Calldata(off) => {
            Rc::new(Expr::Calldata(resolve_expr_paths(off, bindings)))
        }
        _ => e.clone(),
    }
}

fn resolve_stmt_paths(stmt: &mut Stmt, bindings: &HashMap<String, StoragePath>) {
    match stmt {
        Stmt::Assign(_, e) | Stmt::Expr(e) => *e = resolve_expr_paths(e, bindings),
        Stmt::SStore(path, e) | Stmt::TStore(path, e) => {
            *path = resolve_path(path, bindings);
            *e = resolve_expr_paths(e, bindings);
        }
        Stmt::Log {
            topics,
            data,
            data_raw,
        } => {
            for t in topics.iter_mut().chain(data.iter_mut()) {
                *t = resolve_expr_paths(t, bindings);
            }
            if let Some(raw) = data_raw {
                *raw = resolve_expr_paths(raw, bindings);
            }
        }
        Stmt::Return(words) => {
            for w in words.iter_mut() {
                *w = resolve_expr_paths(w, bindings);
            }
        }
        Stmt::ReturnRaw(a, b) => {
            *a = resolve_expr_paths(a, bindings);
            *b = resolve_expr_paths(b, bindings);
        }
        Stmt::SelfDestruct(a) => *a = resolve_expr_paths(a, bindings),
        _ => {}
    }
}

fn collect_stmt_paths(stmt: &Stmt, out: &mut Vec<StoragePath>) {
    fn walk(e: &E, out: &mut Vec<StoragePath>) {
        match &**e {
            Expr::Bin(_, a, b) => {
                walk(a, out);
                walk(b, out);
            }
            Expr::Un(_, a) => walk(a, out),
            Expr::Func(_, args) => {
                for a in args {
                    walk(a, out);
                }
            }
            Expr::SLoadPath(path) | Expr::TLoadPath(path) => out.push(path.clone()),
            Expr::Keccak { preimage, slice } => {
                if let Some(words) = preimage {
                    for w in words {
                        walk(w, out);
                    }
                }
                if let Some((off, len)) = slice {
                    walk(off, out);
                    walk(len, out);
                }
            }
            Expr::MLoad(off) | Expr::Calldata(off) => walk(off, out),
            _ => {}
        }
    }
    match stmt {
        Stmt::Assign(_, e) | Stmt::Expr(e) => walk(e, out),
        Stmt::SStore(path, e) | Stmt::TStore(path, e) => {
            out.push(path.clone());
            walk(e, out);
        }
        Stmt::Log {
            topics,
            data,
            data_raw,
        } => {
            for t in topics.iter().chain(data.iter()) {
                walk(t, out);
            }
            if let Some(raw) = data_raw {
                walk(raw, out);
            }
        }
        Stmt::Return(words) => {
            for w in words {
                walk(w, out);
            }
        }
        Stmt::ReturnRaw(a, b) => {
            walk(a, out);
            walk(b, out);
        }
        Stmt::SelfDestruct(a) => walk(a, out),
        _ => {}
    }
}

/// Whether evaluating the expression can change anything or
/// observe state that an intervening effect could change.
/// Hashes, arithmetic, casts and encoding of pure words are
/// stateless; storage and memory reads are pure only when
/// nothing between definition and use can write.
fn expr_purity(e: &E) -> Option<bool> {
    // Some(true): stateless. Some(false): read-only. None: effect.
    match &**e {
        Expr::Const(_) | Expr::Unknown => Some(true),
        Expr::Var(name) => {
            if is_plain_var(name) {
                Some(true)
            } else if [
                ".call",
                ".staticcall",
                ".delegatecall",
                ".callcode",
                "internal_",
                "create(",
                "create2(",
                "emit ",
                "log(",
                "tstore(",
            ]
            .iter()
            .any(|marker| name.contains(marker))
            {
                None
            } else if name.contains("storage") || name.contains("mload") {
                Some(false)
            } else {
                Some(true)
            }
        }
        Expr::Bin(_, a, b) => match (expr_purity(a), expr_purity(b)) {
            (Some(x), Some(y)) => Some(x && y),
            _ => None,
        },
        Expr::Un(_, a) => expr_purity(a),
        Expr::Func(name, args) => {
            let stateless = name == "abi.encode"
                || name == "address"
                || cast_width(name).is_some()
                || matches!(
                    name.as_str(),
                    "signextend" | "sdiv" | "smod" | "addmod" | "mulmod" | "byte" | "sar"
                );
            if !stateless {
                return None;
            }
            let mut all = true;
            for a in args {
                match expr_purity(a) {
                    Some(x) => all = all && x,
                    None => return None,
                }
            }
            Some(all)
        }
        Expr::SLoadPath(path) | Expr::TLoadPath(path) => {
            let _ = path;
            Some(false)
        }
        Expr::Keccak { preimage, slice } => {
            let mut all = true;
            if let Some(words) = preimage {
                for w in words {
                    match expr_purity(w) {
                        Some(x) => all = all && x,
                        None => return None,
                    }
                }
            }
            if let Some((off, len)) = slice {
                for w in [off, len] {
                    match expr_purity(w) {
                        Some(x) => all = all && x,
                        None => return None,
                    }
                }
            }
            Some(all)
        }
        Expr::MLoad(_) | Expr::Calldata(_) => Some(false),
    }
}

fn stmt_has_effect(stmt: &Stmt) -> bool {
    match stmt {
        Stmt::Assign(_, e) => expr_purity(e).is_none(),
        Stmt::Comment(_) => false,
        _ => true,
    }
}

/// Variable names an expression reads, including names inside
/// rendered template text carried by a variable node.
fn expr_var_reads(e: &E, out: &mut BTreeMap<String, usize>) {
    match &**e {
        Expr::Var(name) => {
            if is_plain_var(name) {
                *out.entry(name.clone()).or_insert(0) += 1;
            } else {
                for token in var_tokens(name) {
                    *out.entry(token).or_insert(0) += 1;
                }
            }
        }
        Expr::Bin(_, a, b) => {
            expr_var_reads(a, out);
            expr_var_reads(b, out);
        }
        Expr::Un(_, a) => expr_var_reads(a, out),
        Expr::Func(_, args) => {
            for a in args {
                expr_var_reads(a, out);
            }
        }
        Expr::SLoadPath(path) | Expr::TLoadPath(path) => path_var_reads(path, out),
        Expr::Keccak { preimage, slice } => {
            if let Some(words) = preimage {
                for w in words {
                    expr_var_reads(w, out);
                }
            }
            if let Some((off, len)) = slice {
                expr_var_reads(off, out);
                expr_var_reads(len, out);
            }
        }
        Expr::MLoad(off) | Expr::Calldata(off) => expr_var_reads(off, out),
        _ => {}
    }
}

fn path_var_reads(path: &StoragePath, out: &mut BTreeMap<String, usize>) {
    match path {
        StoragePath::Slot(_) => {}
        StoragePath::Mapping { parent, key } => {
            path_var_reads(parent, out);
            expr_var_reads(key, out);
        }
        StoragePath::Field { parent, .. } | StoragePath::PackedField { parent, .. } => {
            path_var_reads(parent, out)
        }
        StoragePath::Raw(e) => expr_var_reads(e, out),
    }
}

/// var_N and phi_ names appearing as whole words in text.
fn var_tokens(text: &str) -> Vec<String> {
    let bytes = text.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    while i < bytes.len() {
        let starts = (text[i..].starts_with("var_")
            && i + 4 < bytes.len()
            && bytes[i + 4].is_ascii_digit())
            || text[i..].starts_with("phi_");
        if starts
            && (i == 0
                || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
        {
            let mut j = i;
            while j < bytes.len()
                && (bytes[j].is_ascii_alphanumeric() || bytes[j] == b'_')
            {
                j += 1;
            }
            out.push(text[i..j].to_string());
            i = j;
        } else {
            i += 1;
        }
    }
    out
}

fn stmt_var_reads(stmt: &Stmt, out: &mut BTreeMap<String, usize>) {
    match stmt {
        Stmt::Assign(_, e) | Stmt::Expr(e) => expr_var_reads(e, out),
        Stmt::SStore(path, e) | Stmt::TStore(path, e) => {
            path_var_reads(path, out);
            expr_var_reads(e, out);
        }
        Stmt::Log {
            topics,
            data,
            data_raw,
        } => {
            for t in topics.iter().chain(data.iter()) {
                expr_var_reads(t, out);
            }
            if let Some(raw) = data_raw {
                expr_var_reads(raw, out);
            }
        }
        Stmt::Return(words) => {
            for w in words {
                expr_var_reads(w, out);
            }
        }
        Stmt::ReturnRaw(a, b) => {
            expr_var_reads(a, out);
            expr_var_reads(b, out);
        }
        Stmt::SelfDestruct(a) => expr_var_reads(a, out),
        Stmt::Raw(text) | Stmt::Revert(text) => {
            // A rendered assignment line reads its right side;
            // counting the left name as a read only ever keeps
            // a temporary, never drops a live one.
            for token in var_tokens(text) {
                *out.entry(token).or_insert(0) += 1;
            }
        }
        Stmt::Stop | Stmt::Comment(_) => {}
    }
}

/// Remove compiler temporaries at statement level: a pure
/// assignment read nowhere is dead, and a pure assignment read
/// exactly once in its own block is inlined at that read when
/// nothing between the two can change what the expression
/// evaluates to. Effectful assignments (calls, creates,
/// internal calls) are never touched, so the count of effects
/// in the region is unchanged by construction.
fn eliminate_temporaries(outs: &mut BTreeMap<usize, BlockOut>) {
    for _ in 0..1024 {
        // Reads across the whole region, and names mentioned in
        // comments, whose assignment explains the comment.
        let mut reads: BTreeMap<String, usize> = BTreeMap::new();
        let mut commented: BTreeSet<String> = BTreeSet::new();
        for out in outs.values() {
            for stmt in &out.stmts {
                stmt_var_reads(stmt, &mut reads);
                if let Stmt::Comment(text) = stmt {
                    commented.extend(var_tokens(text));
                }
            }
            if let Some(term) = &out.term {
                match term {
                    Term::Jumpi { cond, .. } => expr_var_reads(cond, &mut reads),
                    Term::ReturnJump(values) => {
                        for v in values {
                            expr_var_reads(v, &mut reads);
                        }
                    }
                    Term::Goto(dest) => expr_var_reads(dest, &mut reads),
                    _ => {}
                }
            }
        }
        // Assignment sites per variable; only single-assignment
        // temporaries are candidates.
        let mut sites: BTreeMap<String, Vec<(usize, usize)>> = BTreeMap::new();
        for (pc, out) in outs.iter() {
            for (idx, stmt) in out.stmts.iter().enumerate() {
                if let Stmt::Assign(name, _) = stmt {
                    if name.starts_with("var_") && is_plain_var(name) {
                        sites.entry(name.clone()).or_default().push((*pc, idx));
                    }
                }
            }
        }
        let mut acted = false;
        for (name, places) in &sites {
            if places.len() != 1 || commented.contains(name) {
                continue;
            }
            let (pc, idx) = places[0];
            let rhs = match &outs[&pc].stmts[idx] {
                Stmt::Assign(_, e) => e.clone(),
                _ => continue,
            };
            let Some(stateless) = expr_purity(&rhs) else {
                continue;
            };
            let use_count = reads.get(name).copied().unwrap_or(0);
            if use_count == 0 {
                outs.get_mut(&pc).unwrap().stmts.remove(idx);
                acted = true;
                break;
            }
            if use_count != 1 {
                continue;
            }
            // Inlining rendered template text could lose the
            // parentheses the assignment provided.
            if matches!(&*rhs, Expr::Var(n) if !is_plain_var(n)) {
                continue;
            }
            if render(&rhs, 0).len() > 160 {
                continue;
            }
            let mut rhs_reads: BTreeMap<String, usize> = BTreeMap::new();
            expr_var_reads(&rhs, &mut rhs_reads);
            if rhs_reads.contains_key(name) {
                continue;
            }
            // Find the single read: a later statement in the
            // same block, or the block terminator.
            let block = &outs[&pc];
            let mut use_stmt: Option<usize> = None;
            let mut use_term = false;
            for (j, stmt) in block.stmts.iter().enumerate().skip(idx + 1) {
                let mut here: BTreeMap<String, usize> = BTreeMap::new();
                stmt_var_reads(stmt, &mut here);
                if here.contains_key(name) {
                    // A read inside rendered text cannot take a
                    // typed substitution.
                    if matches!(stmt, Stmt::Raw(_) | Stmt::Revert(_)) {
                        use_stmt = None;
                        use_term = false;
                        break;
                    }
                    use_stmt = Some(j);
                    break;
                }
            }
            if use_stmt.is_none() {
                if let Some(term) = &block.term {
                    let mut here: BTreeMap<String, usize> = BTreeMap::new();
                    match term {
                        Term::Jumpi { cond, .. } => expr_var_reads(cond, &mut here),
                        Term::ReturnJump(values) => {
                            for v in values {
                                expr_var_reads(v, &mut here);
                            }
                        }
                        Term::Goto(dest) => expr_var_reads(dest, &mut here),
                        _ => {}
                    }
                    if here.contains_key(name) {
                        use_term = true;
                    }
                }
            }
            let end = match (use_stmt, use_term) {
                (Some(j), _) => j,
                (None, true) => block.stmts.len(),
                _ => continue,
            };
            // Nothing between definition and read may reassign
            // a variable the expression reads, and a read-only
            // expression additionally needs no intervening
            // effect that could change the state it reads.
            let mut blocked = false;
            for stmt in &block.stmts[idx + 1..end] {
                if let Stmt::Assign(lhs, _) = stmt {
                    if rhs_reads.contains_key(lhs) {
                        blocked = true;
                    }
                }
                if !stateless && stmt_has_effect(stmt) {
                    blocked = true;
                }
            }
            if blocked {
                continue;
            }
            let block = outs.get_mut(&pc).unwrap();
            if let Some(j) = use_stmt {
                subst_stmt(&mut block.stmts[j], name, &rhs);
            } else if let Some(term) = &mut block.term {
                match term {
                    Term::Jumpi { cond, .. } => *cond = subst_var(cond, name, &rhs),
                    Term::ReturnJump(values) => {
                        for v in values.iter_mut() {
                            *v = subst_var(v, name, &rhs);
                        }
                    }
                    Term::Goto(dest) => *dest = subst_var(dest, name, &rhs),
                    _ => {}
                }
            }
            block.stmts.remove(idx);
            acted = true;
            break;
        }
        if !acted {
            break;
        }
    }
}

fn merge_states(a: &State, b: &State, block_pc: usize) -> (State, bool) {
    let mut changed = false;
    let height = a.stack.len().max(b.stack.len());
    let mut stack = Vec::with_capacity(height);
    for i in 0..height {
        let ea = a.stack.get(i);
        let eb = b.stack.get(i);
        let e = match (ea, eb) {
            (Some(x), Some(y)) if expr::key(x) == expr::key(y) => x.clone(),
            (Some(x), Some(y)) => {
                // The same proven storage path arriving under
                // different variable names joins to that path.
                // Any difference in the path itself stays an
                // honest merge value, never a guessed entry.
                let pa = slot_path_of_bound(x, &a.slot_bindings);
                let pb = slot_path_of_bound(y, &b.slot_bindings);
                if !pa.contains_raw()
                    && path_key(&pa) == path_key(&pb)
                {
                    match expr_of_path(&pa) {
                        Some(e) => e,
                        None => var(format!("phi_{block_pc:x}_{i}")),
                    }
                } else {
                    var(format!("phi_{block_pc:x}_{i}"))
                }
            }
            (Some(x), None) => x.clone(),
            (None, Some(y)) => y.clone(),
            _ => var(format!("phi_{block_pc:x}_{i}")),
        };
        if ea.map(|x| expr::key(x)) != Some(expr::key(&e)) {
            changed = true;
        }
        stack.push(e);
    }
    // Memory merge is a union with conflicts dropped: a word
    // written on only one predecessor edge (the usual encode
    // sequence before a merge) stays known, while a word written
    // differently on both edges becomes unknown rather than
    // picking a side.
    let mut mem = a.mem.clone();
    for (k, v) in &b.mem {
        match mem.get(k) {
            Some(w) if expr::key(w) != expr::key(v) => {
                mem.remove(k);
            }
            Some(_) => {}
            None => {
                mem.insert(k.clone(), v.clone());
            }
        }
    }
    if mem.len() != a.mem.len()
        || mem.iter().any(|(k, v)| {
            a.mem.get(k).map(|w| expr::key(w)) != Some(expr::key(v))
        })
    {
        changed = true;
    }
    // Path bindings and hash variables merge by intersection:
    // a binding proven on only one predecessor, or proven
    // differently on each, does not flow past the merge.
    let slot_bindings: HashMap<String, StoragePath> = a
        .slot_bindings
        .iter()
        .filter(|(name, path)| {
            b.slot_bindings
                .get(*name)
                .map(|other| path_key(other) == path_key(path))
                .unwrap_or(false)
        })
        .map(|(name, path)| (name.clone(), path.clone()))
        .collect();
    if slot_bindings.len() != a.slot_bindings.len()
        || slot_bindings.iter().any(|(name, path)| {
            a.slot_bindings
                .get(name)
                .map(|old| path_key(old) != path_key(path))
                .unwrap_or(true)
        })
    {
        changed = true;
    }
    let keccak_vars: HashMap<String, String> = a
        .keccak_vars
        .iter()
        .filter(|(k, v)| b.keccak_vars.get(*k) == Some(*v))
        .map(|(k, v)| (k.clone(), v.clone()))
        .collect();
    if keccak_vars != a.keccak_vars {
        changed = true;
    }
    let inputs = a.inputs.max(b.inputs);
    if inputs != a.inputs {
        changed = true;
    }
    (
        State {
            stack,
            mem,
            inputs,
            slot_bindings,
            keccak_vars,
        },
        changed,
    )
}

// ------------------------------------------------------------------
// Block execution (abstract interpretation)
// ------------------------------------------------------------------

impl Decompiler {
    fn exec_block(
        &mut self,
        block: &Block,
        mut st: State,
        ctx: &Ctx,
        unstructured: &mut Vec<String>,
    ) -> (BlockOut, Vec<(usize, State)>) {
        let mut out = BlockOut::default();
        let instrs = self.block_instrs(block);
        let mut edges: Vec<(usize, State)> = Vec::new();
        let mut term: Option<Term> = None;
        for instr in &instrs {
            let op = instr.op;
            match op {
                0x00 => out.stmts.push(Stmt::Stop),
                0x01 => { let a = st.pop(); let b = st.pop(); st.push(bin("+", a, b)); }
                0x02 => { let a = st.pop(); let b = st.pop(); st.push(bin("*", a, b)); }
                0x03 => { let a = st.pop(); let b = st.pop(); st.push(bin("-", a, b)); }
                0x04 => { let a = st.pop(); let b = st.pop(); st.push(bin("/", a, b)); }
                0x05 => { let a = st.pop(); let b = st.pop(); st.push(func("sdiv", vec![a, b])); }
                0x06 => { let a = st.pop(); let b = st.pop(); st.push(bin("%", a, b)); }
                0x07 => { let a = st.pop(); let b = st.pop(); st.push(func("smod", vec![a, b])); }
                0x08 => { let a = st.pop(); let b = st.pop(); let n = st.pop(); st.push(func("addmod", vec![a, b, n])); }
                0x09 => { let a = st.pop(); let b = st.pop(); let n = st.pop(); st.push(func("mulmod", vec![a, b, n])); }
                0x0a => { let a = st.pop(); let b = st.pop(); st.push(bin("**", a, b)); }
                0x0b => { let a = st.pop(); let b = st.pop(); st.push(func("signextend", vec![a, b])); }
                0x10 => { let a = st.pop(); let b = st.pop(); st.push(bin("<", a, b)); }
                0x11 => { let a = st.pop(); let b = st.pop(); st.push(bin(">", a, b)); }
                0x12 => { let a = st.pop(); let b = st.pop(); st.push(bin("<", a, b)); }
                0x13 => { let a = st.pop(); let b = st.pop(); st.push(bin(">", a, b)); }
                0x14 => { let a = st.pop(); let b = st.pop(); st.push(bin("==", a, b)); }
                0x15 => { let a = st.pop(); st.push(un("!", a)); }
                0x16 => { let a = st.pop(); let b = st.pop(); st.push(clean_and(a, b)); }
                0x17 => { let a = st.pop(); let b = st.pop(); st.push(bin("|", a, b)); }
                0x18 => { let a = st.pop(); let b = st.pop(); st.push(bin("^", a, b)); }
                0x19 => { let a = st.pop(); st.push(un("~", a)); }
                0x1a => { let a = st.pop(); let b = st.pop(); st.push(func("byte", vec![a, b])); }
                0x1b => { let a = st.pop(); let b = st.pop(); st.push(bin("<<", b, a)); }
                0x1c => { let a = st.pop(); let b = st.pop(); st.push(clean_shr(a, b)); }
                0x1d => { let a = st.pop(); let b = st.pop(); st.push(func("sar", vec![b, a])); }
                0x20 => {
                    let off = st.pop();
                    let len = st.pop();
                    let e = self.keccak_expr(&st, &off, &len);
                    // Every hash is a named temporary carrying
                    // its provenance: a hash proven to be a
                    // mapping slot binds its variable to that
                    // storage path, so accesses through the
                    // variable render as the mapping entry
                    // wherever the value flows. The identical
                    // hash computed again on the same path
                    // reuses the first variable instead of
                    // minting an unrelated one. Assignments
                    // whose value only ever fed a resolved
                    // access are removed later as dead
                    // temporaries, so the naming costs no lines
                    // where the path already says it all.
                    let path = slot_path_of_bound(&e, &st.slot_bindings);
                    let bound = matches!(
                        path,
                        StoragePath::Mapping { .. } | StoragePath::Field { .. }
                    );
                    if let Some(v) = st.keccak_vars.get(&expr::key(&e)) {
                        let v = v.clone();
                        if bound {
                            st.slot_bindings.insert(v.clone(), path);
                        }
                        st.push(var(v));
                    } else {
                        let v = self.fresh_var();
                        st.keccak_vars.insert(expr::key(&e), v.clone());
                        if bound {
                            st.slot_bindings.insert(v.clone(), path);
                        }
                        out.stmts.push(Stmt::Assign(v.clone(), e));
                        st.push(var(v));
                    }
                }
                0x30 => st.push(var("address(this)")),
                0x31 => { let a = st.pop(); st.push(func("balance", vec![a])); }
                0x32 => st.push(var("tx.origin")),
                0x33 => st.push(var("msg.sender")),
                0x34 => st.push(var("msg.value")),
                0x35 => {
                    let off = st.pop();
                    st.push(calldata_expr(&off, ctx));
                }
                0x36 => st.push(var("msg.data.length")),
                0x37 => {
                    let dst = st.pop(); let off = st.pop(); let len = st.pop();
                    // Copying calldata words into memory keeps them
                    // known: this is how tuple arguments are staged
                    // for hashing and external calls.
                    if let Some(l) = as_const(&len) {
                        let words = (l.as_limbs()[0] / 32).min(32);
                        for i in 0..words {
                            let word = calldata_expr(
                                &bin("+", off.clone(), konst(32 * i)),
                                ctx,
                            );
                            let at = if i == 0 {
                                dst.clone()
                            } else {
                                bin("+", dst.clone(), konst(32 * i))
                            };
                            st.mem.insert(mem_key(&at), word);
                        }
                    } else {
                        invalidate_mem(&mut st, &dst);
                    }
                }
                0x38 => st.push(var("address(this).code.length")),
                0x39 => {
                    let dst = st.pop(); let off = st.pop(); let len = st.pop();
                    // Copying from the code itself: the bytes are
                    // known, which is how revert strings and other
                    // embedded data reach memory.
                    match (as_const(&off), as_const(&len)) {
                        (Some(o), Some(l)) => {
                            let (o, l) = (o.as_limbs()[0] as usize, l.as_limbs()[0] as usize);
                            let words = (l.div_ceil(32)).min(64);
                            for i in 0..words {
                                let mut bytes = [0u8; 32];
                                for j in 0..32 {
                                    bytes[j] = self
                                        .fe
                                        .code
                                        .get(o + 32 * i + j)
                                        .copied()
                                        .unwrap_or(0);
                                }
                                let at = if i == 0 {
                                    dst.clone()
                                } else {
                                    bin("+", dst.clone(), konst(32 * i as u64))
                                };
                                st.mem.insert(
                                    mem_key(&at),
                                    Rc::new(Expr::Const(U256::from_be_bytes(bytes))),
                                );
                            }
                        }
                        _ => invalidate_mem(&mut st, &dst),
                    }
                }
                0x3a => st.push(var("tx.gasprice")),
                0x3b => { let a = st.pop(); st.push(func("extcodesize", vec![a])); }
                0x3c => { let _a = st.pop(); let dst = st.pop(); let _c = st.pop(); let _d = st.pop(); invalidate_mem(&mut st, &dst); }
                0x3d => st.push(var("returndatasize()")),
                0x3e => {
                    let dst = st.pop(); let off = st.pop(); let len = st.pop();
                    // The copied words are the external call result;
                    // reading the first one back is an abi decode of
                    // the return data, not a bare memory load.
                    let words = as_const(&len)
                        .map(|l| (l.as_limbs()[0] / 32).clamp(1, 8))
                        .unwrap_or(1);
                    for i in 0..words {
                        let at = if i == 0 {
                            dst.clone()
                        } else {
                            bin("+", dst.clone(), konst(32 * i))
                        };
                        let decoded = if is_const(&off, 0) && i == 0 {
                            func(
                                "abi.decode",
                                vec![var("returndata"), var("(uint256)")],
                            )
                        } else {
                            var(format!("returndata_word_{}", i))
                        };
                        st.mem.insert(mem_key(&at), decoded);
                    }
                }
                0x3f => { let a = st.pop(); st.push(func("extcodehash", vec![a])); }
                0x40 => { let a = st.pop(); st.push(func("blockhash", vec![a])); }
                0x41 => st.push(var("block.coinbase")),
                0x42 => st.push(var("block.timestamp")),
                0x43 => st.push(var("block.number")),
                0x44 => st.push(var("block.prevrandao")),
                0x45 => st.push(var("block.gaslimit")),
                0x46 => st.push(var("block.chainid")),
                0x47 => st.push(var("address(this).balance")),
                0x48 => st.push(var("block.basefee")),
                0x49 => st.push(var("blobhash")),
                0x4a => st.push(var("block.blobbasefee")),
                0x50 => { st.pop(); }
                0x51 => {
                    let off = st.pop();
                    // Read through an ABI-decoded tuple pointer is
                    // the argument word itself.
                    let decoded = match &*off {
                        Expr::Var(name) => self
                            .decode_ptrs
                            .get(name)
                            .and_then(|words| words.first())
                            .map(|w| var(w.clone())),
                        Expr::Bin("+", base, delta) => match (&**base, as_const(delta)) {
                            (Expr::Var(name), Some(d))
                                if d.as_limbs()[0] % 32 == 0 =>
                            {
                                self.decode_ptrs.get(name).and_then(|words| {
                                    words
                                        .get((d.as_limbs()[0] / 32) as usize)
                                        .map(|w| var(w.clone()))
                                })
                            }
                            _ => None,
                        },
                        _ => None,
                    };
                    let e = match decoded {
                        Some(e) => e,
                        None => match st.mem.get(&mem_key(&off)) {
                        Some(v) => v.clone(),
                            None => Rc::new(Expr::MLoad(off)),
                        },
                    };
                    st.push(e);
                }
                0x52 => {
                    let off = st.pop();
                    let val = st.pop();
                    st.mem.insert(mem_key(&off), val);
                }
                0x53 => {
                    let off = st.pop();
                    let _val = st.pop();
                    st.mem.remove(&mem_key(&off));
                }
                0x54 => {
                    let slot = st.pop();
                    let path = slot_path_of_bound(&slot, &st.slot_bindings);
                    self.register_path(&path);
                    st.push(Rc::new(Expr::SLoadPath(path)));
                }
                0x55 => {
                    let slot = st.pop();
                    let val = st.pop();
                    let (path, value) = self.store_target(&slot, val, &st.slot_bindings);
                    out.stmts.push(Stmt::SStore(path, value));
                }
                0x56 => {
                    let dest = st.pop();
                    term = Some(self.jump_term(block, dest, &mut st, &mut out, ctx, unstructured, &mut edges));
                }
                0x57 => {
                    let dest = st.pop();
                    let cond = st.pop();
                    let (t, f) = match &block.kind {
                        BlockKind::Jumpi { t, f } => (*t, *f),
                        BlockKind::DynJumpi { t, f } => {
                            // Conditional jump to a computed target:
                            // in practice a return-address check or a
                            // switch; render the true side as goto.
                            let _ = dest;
                            (t.first().copied().unwrap_or(*f), *f)
                        }
                        _ => (as_const(&dest).map(|c| c.as_limbs()[0] as usize).unwrap_or(0), block.end),
                    };
                    term = Some(Term::Jumpi { cond, t, f });
                    edges.push((t, st.clone()));
                    edges.push((f, st.clone()));
                }
                0x58 => st.push(konst(instr.pc as u64)),
                0x59 => st.push(var("msize()")),
                0x5a => st.push(var("gasleft()")),
                0x5b => {}
                0x5c => {
                    let slot = st.pop();
                    let path = slot_path_of_bound(&slot, &st.slot_bindings);
                    self.register_path(&path);
                    st.push(Rc::new(Expr::TLoadPath(path)));
                }
                0x5d => {
                    let slot = st.pop();
                    let val = st.pop();
                    let (path, value) = self.store_target(&slot, val, &st.slot_bindings);
                    out.stmts.push(Stmt::TStore(path, value));
                }
                0x5e => { let dst = st.pop(); let _b = st.pop(); let _c = st.pop(); invalidate_mem(&mut st, &dst); }
                0x5f..=0x7f => st.push(Rc::new(Expr::Const(instr.arg.unwrap_or(U256::ZERO)))),
                0x80..=0x8f => {
                    let n = (op - 0x7f) as usize;
                    let e = if st.stack.len() >= n {
                        st.stack[st.stack.len() - n].clone()
                    } else {
                        // Duplicating an input slot.
                        let idx = n - st.stack.len() - 1;
                        st.inputs = st.inputs.max(idx + 1);
                        var(format!("in{idx}"))
                    };
                    st.push(e);
                }
                0x90..=0x9f => {
                    let n = (op - 0x8f) as usize;
                    while st.stack.len() <= n {
                        let idx = st.inputs;
                        st.inputs += 1;
                        st.stack.insert(0, var(format!("in{idx}")));
                    }
                    let top = st.stack.len() - 1;
                    st.stack.swap(top, top - n);
                }
                0xa0..=0xa4 => {
                    let off = st.pop();
                    let len = st.pop();
                    let mut topics = Vec::new();
                    for _ in 0..(op - 0xa0) {
                        topics.push(st.pop());
                    }
                    let (data, raw) = self.mem_words(&st, &off, &len);
                    if let Some(t0) = topics.first() {
                        if let Some(c) = as_const(t0) {
                            if let Some(sig) = dict::local_event(&format!("{c:064x}")) {
                                self.used_events.insert(sig.to_string());
                            }
                        }
                    }
                    out.stmts.push(Stmt::Log { topics, data, data_raw: raw });
                }
                0xf0 => {
                    let value = st.pop(); let off = st.pop(); let len = st.pop();
                    let v = self.fresh_var();
                    out.stmts.push(Stmt::Assign(v.clone(), func("create", vec![value, off, len])));
                    st.push(var(v));
                }
                0xf1 | 0xf2 | 0xf4 | 0xfa => {
                    let e = self.call_expr(op, &mut st);
                    let v = self.fresh_var();
                    out.stmts.push(Stmt::Assign(v.clone(), e));
                    st.push(var(v));
                }
                0xf3 => {
                    let off = st.pop();
                    let len = st.pop();
                    let (words, raw) = self.mem_words(&st, &off, &len);
                    if let Some(_) = raw {
                        out.stmts.push(Stmt::ReturnRaw(off, len));
                    } else {
                        out.stmts.push(Stmt::Return(words));
                    }
                    term = Some(Term::End);
                }
                0xfd => {
                    let off = st.pop();
                    let len = st.pop();
                    out.stmts.push(Stmt::Revert(self.revert_text(&st, &off, &len)));
                    term = Some(Term::End);
                }
                0xfe => {
                    out.stmts.push(Stmt::Revert("revert()".to_string()));
                    term = Some(Term::End);
                }
                0xff => {
                    let a = st.pop();
                    out.stmts.push(Stmt::SelfDestruct(a));
                    term = Some(Term::End);
                }
                0xf5 => {
                    let value = st.pop(); let off = st.pop(); let len = st.pop(); let salt = st.pop();
                    let v = self.fresh_var();
                    out.stmts.push(Stmt::Assign(v.clone(), func("create2", vec![value, off, len, salt])));
                    st.push(var(v));
                }
                _ => {
                    out.stmts.push(Stmt::Comment(format!("unknown opcode 0x{op:02x} at 0x{:x}", instr.pc)));
                }
            }
        }
        if term.is_none() {
            term = Some(match &block.kind {
                BlockKind::Jump(to) => {
                    edges.push((*to, st.clone()));
                    Term::Next(*to)
                }
                BlockKind::Terminate => Term::End,
                BlockKind::DynJump(_) => Term::Goto(unknown()),
                _ => {
                    // Fallthrough to the next block.
                    let next = block.end;
                    if self.fe.blocks.contains_key(&next) {
                        edges.push((next, st.clone()));
                        Term::Next(next)
                    } else {
                        Term::End
                    }
                }
            });
        }
        out.term = term;
        (out, edges)
    }

    fn jump_term(
        &mut self,
        block: &Block,
        dest: E,
        st: &mut State,
        out: &mut BlockOut,
        ctx: &Ctx,
        unstructured: &mut Vec<String>,
        edges: &mut Vec<(usize, State)>,
    ) -> Term {
        if let Some(c) = as_const(&dest) {
            let to = c.as_limbs()[0] as usize;
            // Internal call pattern: a return-address constant sits
            // below the arguments on the stack.
            let ret_pos = st.stack.iter().rposition(|e| {
                as_const(e)
                    .map(|r| {
                        let r = r.as_limbs()[0] as usize;
                        r != to && self.fe.jumpdests.contains(&r) && r > block.start
                    })
                    .unwrap_or(false)
            });
            // A jump to the dispatcher entry is not an internal
            // call: the real destination was
            // lost in a merge, so mark it unresolved instead of
            // analyzing the whole dispatcher as a function body.
            if to == 0 {
                unstructured.push(format!(
                    "jump to entry 0x{to:x} at block 0x{:x} (destination lost in merge)",
                    block.start
                ));
                return Term::Goto(dest);
            }
            if let Some(pos) = ret_pos {
                let ret = as_const(&st.stack[pos]).unwrap().as_limbs()[0] as usize;
                let args: Vec<E> = st.stack[pos + 1..].to_vec();
                let seen = self.internal_call_args.entry(to).or_insert(0);
                *seen = (*seen).max(args.len());
                let (params, returns) = self.ensure_internal(to, ctx);
                let id = self.internal_ids[&to];
                let base: Vec<E> = st.stack[..pos].to_vec();
                st.stack = base.clone();
                let kind = self
                    .helper_kinds
                    .get(&to)
                    .cloned()
                    .unwrap_or(HelperKind::Other);
                if self.inline_helper(&kind, &args, &base, returns, out, st) {
                    edges.push((ret, st.clone()));
                    return Term::CallNext(ret);
                }
                // The body may read operand copies below the
                // return address; pass them explicitly so every
                // declared parameter is bound at the call site.
                // Missing stack values are unknown, never invented.
                let mut args = args;
                if args.len() < params {
                    let needed = params - args.len();
                    let mut extras: Vec<E> =
                        base.iter().rev().take(needed).cloned().collect();
                    while extras.len() < needed {
                        extras.push(unknown());
                    }
                    args.extend(extras);
                }
                let call = func(format!("internal_{id}"), args);
                if returns == 0 {
                    out.stmts.push(Stmt::Expr(call));
                } else if returns == 1 {
                    let v = self.fresh_var();
                    out.stmts.push(Stmt::Assign(v.clone(), call));
                    st.push(var(v));
                } else {
                    let names: Vec<String> = (0..returns).map(|_| self.fresh_var()).collect();
                    out.stmts.push(Stmt::Assign(
                        format!("({})", names.join(", ")),
                        call,
                    ));
                    for n in names {
                        st.push(var(n));
                    }
                }
                edges.push((ret, st.clone()));
                return Term::CallNext(ret);
            }
            edges.push((to, st.clone()));
            return Term::Next(to);
        }
        // Dynamic destination: a return-address input means this
        // internal function returns the rest of the stack.
        if let Expr::Var(name) = &*dest {
            if name.starts_with("in") {
                let values = st.stack.clone();
                return Term::ReturnJump(values);
            }
        }
        unstructured.push(format!(
            "unresolved dynamic jump at block 0x{:x} to {}",
            block.start,
            render(&dest, 0)
        ));
        Term::Goto(dest)
    }


    /// Substitute call arguments into a helper template. Input
    /// slot inK is the K-th argument from the top of the stack.
    fn substitute_template(&mut self, text: &str, args: &[E]) -> Option<String> {
        self.substitute_template_below(text, args, &[])
    }

    /// Input slots beyond the arguments read the caller stack
    /// below the return address, top first. Checked-arithmetic
    /// helpers receive operand copies there.
    fn substitute_template_below(
        &mut self,
        text: &str,
        args: &[E],
        below: &[E],
    ) -> Option<String> {
        let inputs = template_inputs(text);
        if inputs.iter().any(|k| *k >= args.len() + below.len()) {
            return None;
        }
        // Rename template locals first, so variable names inside
        // the substituted argument expressions are left alone.
        let mut locals: BTreeMap<String, String> = BTreeMap::new();
        let mut renamed = String::with_capacity(text.len());
        let bytes = text.as_bytes();
        let mut i = 0;
        while i < bytes.len() {
            if text[i..].starts_with("var_")
                && i + 4 < bytes.len()
                && bytes[i + 4].is_ascii_digit()
            {
                let mut j = i + 4;
                while j < bytes.len() && bytes[j].is_ascii_digit() {
                    j += 1;
                }
                let old = text[i..j].to_string();
                let fresh = match locals.get(&old) {
                    Some(f) => f.clone(),
                    None => {
                        let f = self.fresh_var();
                        locals.insert(old, f.clone());
                        f
                    }
                };
                renamed.push_str(&fresh);
                i = j;
            } else {
                renamed.push(bytes[i] as char);
                i += 1;
            }
        }
        let mut out = renamed;
        // Longest slot names first so in1 does not eat in10.
        let mut slots: Vec<usize> = inputs.into_iter().collect();
        slots.sort_by(|a, b| b.cmp(a));
        for k in slots {
            let value = if k < args.len() {
                &args[args.len() - 1 - k]
            } else {
                &below[below.len() - 1 - (k - args.len())]
            };
            let arg = render(value, 0);
            let needle = format!("in{k}");
            let mut replaced = String::with_capacity(out.len());
            let bytes = out.as_bytes();
            let mut i = 0;
            while i < bytes.len() {
                if out[i..].starts_with(&needle)
                    && (i == 0
                        || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
                    && (i + needle.len() >= bytes.len()
                        || !bytes[i + needle.len()].is_ascii_digit())
                {
                    replaced.push_str(&format!("({arg})"));
                    i += needle.len();
                } else {
                    replaced.push(bytes[i] as char);
                    i += 1;
                }
            }
            out = replaced;
        }
        Some(out)
    }

    /// Inline a classified helper at its call site. Returns false
    /// when the shape does not fit this call, leaving a normal
    /// internal call in place.
    fn inline_helper(
        &mut self,
        kind: &HelperKind,
        args: &[E],
        below: &[E],
        returns: usize,
        out: &mut BlockOut,
        st: &mut State,
    ) -> bool {
        match kind {
            HelperKind::NoOp => returns == 0,
            HelperKind::RevertGuard { cond } => {
                if returns != 0 {
                    return false;
                }
                match self.substitute_template(cond, args) {
                    Some(cond) => {
                        out.stmts.push(Stmt::Raw(format!("require({cond});")));
                        true
                    }
                    None => false,
                }
            }
            HelperKind::DecodePtr { arg_words } => {
                if returns != 1 {
                    return false;
                }
                let v = self.fresh_var();
                out.stmts.push(Stmt::Assign(v.clone(), var("free_mem")));
                out.stmts.push(Stmt::Comment(format!(
                    "{v} is the abi-decoded {}",
                    arg_words.join(", ")
                )));
                self.decode_ptrs.insert(v.clone(), arg_words.clone());
                st.push(var(v));
                true
            }
            HelperKind::Linear {
                lines,
                return_expr,
            } => {
                let mut rendered_lines = Vec::new();
                for line in lines {
                    match self.substitute_template(line, args) {
                        Some(l) => rendered_lines.push(l),
                        None => return false,
                    }
                }
                let rendered_return = match return_expr {
                    Some(expr) => match self.substitute_template(expr, args) {
                        Some(e) => Some(e),
                        None => return false,
                    },
                    None => None,
                };
                if returns == 0 && rendered_return.is_some() {
                    return false;
                }
                if returns > 0 && rendered_return.is_none() {
                    return false;
                }
                for line in rendered_lines {
                    out.stmts.push(Stmt::Raw(line));
                }
                if let Some(expr) = rendered_return {
                    if returns == 1 {
                        let v = self.fresh_var();
                        out.stmts.push(Stmt::Assign(v.clone(), var(expr)));
                        st.push(var(v));
                    } else {
                        let names: Vec<String> =
                            (0..returns).map(|_| self.fresh_var()).collect();
                        out.stmts.push(Stmt::Assign(
                            format!("({})", names.join(", ")),
                            var(format!("({expr})")),
                        ));
                        for n in names {
                            st.push(var(n));
                        }
                    }
                }
                true
            }
            HelperKind::CheckedArith { return_expr } => {
                if returns != 1 {
                    return false;
                }
                match self.substitute_template_below(return_expr, args, below) {
                    Some(expr) => {
                        let v = self.fresh_var();
                        out.stmts.push(Stmt::Assign(v.clone(), var(expr)));
                        st.push(var(v));
                        true
                    }
                    None => false,
                }
            }
            HelperKind::DecodeBytes { return_expr } => {
                if returns != 2 {
                    return false;
                }
                match self.substitute_template_below(return_expr, args, below) {
                    Some(expr) => {
                        let names: Vec<String> =
                            (0..2).map(|_| self.fresh_var()).collect();
                        out.stmts.push(Stmt::Assign(
                            format!("({})", names.join(", ")),
                            var(format!("({expr})")),
                        ));
                        for n in names {
                            st.push(var(n));
                        }
                        true
                    }
                    None => false,
                }
            }
            HelperKind::PureBranch { return_expr } => {
                if returns != 1 {
                    return false;
                }
                match self.substitute_template_below(return_expr, args, below) {
                    Some(expr) => {
                        let v = self.fresh_var();
                        out.stmts.push(Stmt::Assign(v.clone(), var(expr)));
                        st.push(var(v));
                        true
                    }
                    None => false,
                }
            }
            HelperKind::Other => false,
        }
    }

    fn ensure_internal(&mut self, entry: usize, ctx: &Ctx) -> (usize, usize) {
        if let Some(done) = self.internal_done.get(&entry) {
            return *done;
        }
        if self.internal_in_progress.contains(&entry) {
            // Recursion: assume one return value until measured.
            if !self.internal_ids.contains_key(&entry) {
                let id = self.internal_ids.len();
                self.internal_ids.insert(entry, id);
            }
            return (0, 1);
        }
        let id = self.internal_ids.len();
        self.internal_ids.insert(entry, id);
        self.internal_in_progress.insert(entry);
        let ictx = Ctx {
            arg_words: ctx.arg_words.clone(),
            internal: true,
            seed_stack: Vec::new(),
        };
        let (lines, blocks, gotos, unstructured, inputs, returns) =
            self.structure_function(entry, &ictx);
        self.internal_in_progress.remove(&entry);
        let kind = classify_helper(&lines, returns);
        self.helper_kinds.insert(entry, kind);
        // Inputs include the return address; parameters are the rest.
        let params = inputs.saturating_sub(1);
        self.internal_done.insert(entry, (params, returns));
        let param_list: Vec<String> = (0..params).map(|i| format!("uint256 param_{i}")).collect();
        let ret_list = if returns == 0 {
            String::new()
        } else {
            format!(
                " returns ({})",
                (0..returns)
                    .map(|_| "uint256".to_string())
                    .collect::<Vec<_>>()
                    .join(", ")
            )
        };
        self.internal_funcs.push(FuncOut {
            name: format!("internal_{id}"),
            header: format!("function internal_{id}({}) internal{ret_list}", param_list.join(", ")),
            entry,
            internal: true,
            params,
            returns,
            lines,
            blocks,
            gotos,
            unstructured,
        });
        (params, returns)
    }

    /// Capture the hash preimage at hash time, all or nothing:
    /// when the length is a proven word multiple and every word
    /// in the slice is known in the memory model, the preimage
    /// words are the value. When any word is missing the result
    /// is the marked memory slice, never a partial preimage
    /// padded with guesses.
    fn keccak_expr(&mut self, st: &State, off: &E, len: &E) -> E {
        // Hashing an abi-decoded tuple pointer hashes the argument
        // words themselves.
        if let Expr::Var(name) = &**off {
            if let (Some(words), Some(l)) = (self.decode_ptrs.get(name), as_const(len)) {
                let count = (l.as_limbs()[0] / 32) as usize;
                if l.as_limbs()[0] % 32 == 0 && count > 0 && count <= 16 {
                    let mut words: Vec<E> =
                        words.iter().map(|w| var(w.clone())).collect();
                    // A decode helper may only validate the address
                    // words; extend a trailing arg_i.j sequence to
                    // the hashed length.
                    while words.len() < count {
                        let last = render(words.last().unwrap(), 0);
                        let Some((head, tail)) = last.rsplit_once('.') else {
                            break;
                        };
                        let Ok(j) = tail.parse::<usize>() else { break };
                        words.push(var(format!("{head}.{}", j + 1)));
                    }
                    if words.len() >= count {
                        words.truncate(count);
                        return keccak_preimage(words);
                    }
                }
            }
        }
        if let Some(l) = as_const(len) {
            let l = l.as_limbs()[0];
            if l % 32 == 0 && l > 0 && l <= 320 {
                let mut words = Vec::new();
                let mut complete = true;
                for i in 0..(l / 32) {
                    match mem_word(st, off, 32 * i) {
                        Some(w) => words.push(w),
                        None => {
                            complete = false;
                            break;
                        }
                    }
                }
                if complete {
                    return keccak_preimage(words);
                }
            }
        }
        keccak_slice(off.clone(), len.clone())
    }

    fn mem_words(&self, st: &State, off: &E, len: &E) -> (Vec<E>, Option<E>) {
        if let Some(l) = as_const(len) {
            let l = l.as_limbs()[0];
            if l == 0 {
                return (vec![], None);
            }
            if l % 32 == 0 && l <= 1024 && as_const(off).is_none() {
                let mut words = Vec::new();
                for i in 0..(l / 32) {
                    match mem_word(st, off, 32 * i) {
                        Some(w) => words.push(w),
                        None => return (vec![], Some(off.clone())),
                    }
                }
                return (words, None);
            }
        }
        if let (Some(o), Some(l)) = (as_const(off), as_const(len)) {
            let (o, l) = (o.as_limbs()[0], l.as_limbs()[0]);
            if l == 0 {
                return (vec![], None);
            }
            if l % 32 == 0 && l <= 1024 {
                let mut words = Vec::new();
                for i in 0..(l / 32) {
                    match st.mem.get(&format!("{}", o + 32 * i)) {
                        Some(w) => words.push(w.clone()),
                        None => return (vec![], Some(off.clone())),
                    }
                }
                return (words, None);
            }
        }
        (vec![], Some(off.clone()))
    }

    fn revert_text(&self, st: &State, off: &E, len: &E) -> String {
        let total = as_const(len).map(|l| l.as_limbs()[0]);
        if total == Some(0) {
            return "revert()".to_string();
        }
        if let Some(word) = mem_word(st, off, 0) {
            if let Some(sel) = selector_of(&word) {
                if sel == [0x08, 0xc3, 0x79, 0xa0] {
                    if let Some(text) = decode_error_string(st, off) {
                        // A one or two character fragment is a
                        // misaligned read, not a proven reason.
                        if text.len() >= 3 {
                            return format!("revert({text:?})");
                        }
                        return "revert()".to_string();
                    }
                    return "revert(Error(string))".to_string();
                }
                if sel == [0x4e, 0x48, 0x7b, 0x71] {
                    if let Some(code) = mem_word(st, off, 4) {
                        return format!("revert(Panic({}))", render(&code, 0));
                    }
                }
                let args = self.call_args(st, off, total.unwrap_or(4 + 32 * 4));
                return match dict::local_signature(sel) {
                    Some(sig) => {
                        let name = sig.split('(').next().unwrap_or(sig);
                        format!("revert {name}({})", args.join(", "))
                    }
                    None => format!(
                        "revert error_0x{:02x}{:02x}{:02x}{:02x}({})",
                        sel[0], sel[1], sel[2], sel[3],
                        args.join(", ")
                    ),
                };
            }
        }
        "revert()".to_string()
    }

    fn call_args(&self, st: &State, base: &E, total_len: u64) -> Vec<String> {
        let mut args = Vec::new();
        let mut i = 0u64;
        while 4 + 32 * i < total_len && i < 16 {
            // Argument words sit either packed after the
            // four-byte selector or in the aligned words after
            // the selector word, depending on how the encode
            // sequence wrote them; either layout is accepted
            // only when the memory model proves the word.
            match mem_word(st, base, 4 + 32 * i).or_else(|| {
                // An aligned word holding printable string data
                // is a stale revert reason from an earlier
                // encode, not an argument word.
                mem_word(st, base, 32 * (i + 1)).filter(|w| {
                    as_const(w)
                        .map(|c| {
                            let bytes = c.to_be_bytes::<32>();
                            bytes.iter().filter(|&&b| (0x20..0x7f).contains(&b)).count() < 8
                        })
                        .unwrap_or(true)
                })
            }) {
                Some(w) => args.push(render(&w, 0)),
                None => break,
            }
            i += 1;
        }
        args
    }

    fn call_expr(&mut self, op: u8, st: &mut State) -> E {
        let _gas = st.pop();
        let to = st.pop();
        let value = if op == 0xf1 || op == 0xf2 {
            st.pop()
        } else {
            konst(0)
        };
        let args_off = st.pop();
        let args_len = st.pop();
        let ret_off = st.pop();
        let ret_len = st.pop();
        let kind = match op {
            0xf1 => "call",
            0xf2 => "callcode",
            0xf4 => "delegatecall",
            _ => "staticcall",
        };
        let value_part = if is_const(&value, 0) {
            String::new()
        } else {
            format!("{{value: {}}}", render(&value, 0))
        };
        // A target built from a raw memory load, the allocator
        // pointer, or an unresolved merge value is not a proven
        // party; naming the call would claim more than the
        // analysis knows.
        let target_text = render(&to, 11);
        let target_text = if target_text.contains("mload(")
            || target_text.contains("free_mem")
            || target_text.contains("phi_")
            || target_text.contains("unknown")
        {
            "unknown".to_string()
        } else {
            target_text
        };
        let mut rendered = None;
        if is_const(&args_len, 0) {
            rendered = Some(var(format!(
                "{}.{kind}{value_part}()",
                target_text
            )));
        } else {
            // The argument length is often a symbolic end pointer
            // minus the base; the selector word in memory and the
            // verified signature still prove the call shape, and
            // the signature fixes how many argument words to read.
            let const_len = as_const(&args_len).map(|l| l.as_limbs()[0]);
            if const_len.map(|l| l >= 4).unwrap_or(true) {
                if let Some(word) = mem_word(st, &args_off, 0) {
                    if let Some(sel) = selector_of(&word) {
                        let total = match (const_len, dict::local_signature(sel)) {
                            (Some(l), _) => l,
                            (None, Some(sig)) => {
                                let words: usize = split_types(sig)
                                    .iter()
                                    .map(|t| type_words(t))
                                    .sum();
                                4 + 32 * words as u64
                            }
                            (None, None) => 4,
                        };
                        let args = self.call_args(st, &args_off, total);
                        let name = match dict::local_signature(sel) {
                            Some(sig) => {
                                sig.split('(').next().unwrap_or(sig).to_string()
                            }
                            None => format!(
                                "func_{:02x}{:02x}{:02x}{:02x}",
                                sel[0], sel[1], sel[2], sel[3]
                            ),
                        };
                        // Argument words the memory model could
                        // not prove are marked, not silently
                        // dropped: an empty argument list would
                        // claim a different call than the one
                        // encoded.
                        let expected = dict::local_signature(sel)
                            .map(|sig| {
                                split_types(sig)
                                    .iter()
                                    .map(|t| type_words(t))
                                    .sum::<usize>()
                            })
                            .unwrap_or(args.len());
                        let mut shown = args.clone();
                        if shown.len() < expected {
                            shown.push("...".to_string());
                        }
                        // A symbolic value slot on an encoded
                        // call is usually a merge-shifted stack
                        // slot rather than a proven ether amount;
                        // only a proven nonzero constant is shown.
                        let shown_value = if as_const(&value)
                            .map(|v| !v.is_zero())
                            .unwrap_or(false)
                        {
                            value_part.clone()
                        } else {
                            String::new()
                        };
                        rendered = Some(var(format!(
                            "{}.{kind}{shown_value}.{name}({})",
                            target_text,
                            shown.join(", ")
                        )));
                    }
                }
            }
        }
        // The call writes its result at the return offset; reading
        // that word back is an abi decode of the return data.
        if !is_const(&ret_len, 0) {
            st.mem.insert(
                mem_key(&ret_off),
                func("abi.decode", vec![var("returndata"), var("(uint256)")]),
            );
        }
        rendered.unwrap_or_else(|| {
            func(
                format!("{}.{kind}", target_text),
                vec![args_off, args_len],
            )
        })
    }

    /// Record the root of an accessed path so its declaration
    /// is emitted. A raw path has no proven root and declares
    /// nothing; inventing a declaration for it would present an
    /// unrecovered slot as a named field.
    fn register_path(&mut self, path: &StoragePath) {
        if let Some(root) = path.root_slot() {
            self.used_storage
                .insert(storage_name(root, 0, &self.fe.storage));
            if let StoragePath::PackedField {
                parent,
                bit_offset,
                ..
            } = path
            {
                if matches!(&**parent, StoragePath::Slot(_)) && *bit_offset != 0 {
                    self.used_storage.insert(storage_name(
                        root,
                        (bit_offset / 8) as u8,
                        &self.fe.storage,
                    ));
                }
            }
        }
    }

    fn store_target(
        &mut self,
        slot: &E,
        val: E,
        bindings: &HashMap<String, StoragePath>,
    ) -> (StoragePath, E) {
        let path = slot_path_of_bound(slot, bindings);
        // A read-modify-write or-pattern over the same proven
        // path is a packed field assignment, not a whole-word
        // store of a mask expression.
        if let Some((packed, value)) = extract_packed_write(&path, &val) {
            self.register_path(&packed);
            return (packed, value);
        }
        self.register_path(&path);
        (path, val)
    }
}

/// Decompose a packed write: one side of the or keeps the rest
/// of the word (a mask over the load, a narrow cast of the load,
/// or the load itself), the other side inserts a field value,
/// optionally shifted and masked. Both sides must name the
/// store path itself, and the path must be proven; a raw slot
/// keeps its whole-word form with its honesty mark.
fn extract_packed_write(path: &StoragePath, val: &E) -> Option<(StoragePath, E)> {
    if path.contains_raw() {
        return None;
    }
    let Expr::Bin("|", a, b) = &**val else {
        return None;
    };
    packed_write_sides(path, a, b).or_else(|| packed_write_sides(path, b, a))
}

fn packed_write_sides(
    path: &StoragePath,
    keep: &E,
    insert: &E,
) -> Option<(StoragePath, E)> {
    // What the keep side proves about the field being replaced.
    enum Keep {
        Masked(Option<u32>),
        Narrow(u32),
        Whole,
    }
    let keep_kind = match &**keep {
        Expr::Bin("&", load, mask) => match (&**load, as_const(mask)) {
            (Expr::SLoadPath(p), Some(m)) if path_key(p) == path_key(path) => {
                // A mask clearing exactly the low field bits
                // proves the field width.
                let width = (0..256u32).find(|w| {
                    m == if *w == 0 {
                        U256::MAX
                    } else {
                        !((U256::from(1) << (*w as usize)) - U256::from(1))
                    }
                });
                Keep::Masked(width)
            }
            _ => return None,
        },
        Expr::Func(name, args) if args.len() == 1 => {
            let width = cast_width(name)?;
            match &*args[0] {
                Expr::SLoadPath(p) if path_key(p) == path_key(path) => {
                    Keep::Narrow(width)
                }
                _ => return None,
            }
        }
        Expr::SLoadPath(p) if path_key(p) == path_key(path) => Keep::Whole,
        _ => return None,
    };
    // The insert side: a value, optionally shifted into place
    // and masked to the field.
    let mut insert = insert.clone();
    if let Expr::Bin("&", x, mask) = &*insert {
        if as_const(mask).is_some() {
            insert = x.clone();
        } else if as_const(x).is_some() {
            insert = mask.clone();
        }
    }
    let (shift, value) = match &*insert {
        Expr::Bin("<<", v, sh) => (as_const(sh)?.as_limbs()[0], v.clone()),
        _ => (0, insert.clone()),
    };
    if shift % 8 != 0 || shift >= 256 {
        return None;
    }
    let value_width = match &*value {
        Expr::Func(name, args) if args.len() == 1 => cast_width(name),
        _ => None,
    };
    let width = match keep_kind {
        Keep::Masked(w) => w.or(value_width),
        Keep::Narrow(_w) => {
            // The kept low part ends where the inserted field
            // begins; without a shift this is not a field write.
            if shift == 0 {
                return None;
            }
            value_width.or(Some(256 - shift as u32))
        }
        Keep::Whole => {
            // The whole word is kept, so only a proven narrow
            // insert is a field write; a bare or of a value or
            // a flag stays a whole-word store.
            Some(value_width?)
        }
    };
    if let Some(w) = width {
        if shift as u32 + w > 256 {
            return None;
        }
    }
    Some((
        StoragePath::PackedField {
            parent: Box::new(path.clone()),
            bit_offset: shift as u32,
            bit_width: width,
        },
        value,
    ))
}

/// Width of a narrow integer cast name, when it is one.
fn cast_width(name: &str) -> Option<u32> {
    let digits = name
        .strip_prefix("uint")
        .or_else(|| name.strip_prefix("int"))?;
    let width: u32 = digits.parse().ok()?;
    if (8..=248).contains(&width) && width % 8 == 0 {
        Some(width)
    } else {
        None
    }
}

fn selector_of(word: &E) -> Option<[u8; 4]> {
    match &**word {
        Expr::Const(c) => {
            let bytes = c.to_be_bytes::<32>();
            if bytes[4..].iter().all(|b| *b == 0) {
                Some([bytes[0], bytes[1], bytes[2], bytes[3]])
            } else {
                None
            }
        }
        Expr::Bin("<<", v, shift) => {
            if is_const(shift, 224) {
                if let Some(c) = as_const(v) {
                    let b = c.to_be_bytes::<32>();
                    return Some([b[28], b[29], b[30], b[31]]);
                }
            }
            None
        }
        _ => None,
    }
}

fn decode_error_string(st: &State, base: &E) -> Option<String> {
    // Error(string) layout after the selector word: offset word,
    // length word, then the string bytes. Memory words are
    // word-aligned in the model while the selector occupies the
    // first four bytes, so both the exact and the word-aligned
    // length positions are tried and the result must be printable
    // text of exactly the stated length.
    for (len_at, data_at) in [(36u64, 68u64), (32, 64), (4, 36)] {
        let Some(len_word) = mem_word(st, base, len_at) else {
            continue;
        };
        let Some(len) = as_const(&len_word) else {
            continue;
        };
        let len = len.as_limbs()[0] as usize;
        if len == 0 || len > 512 {
            continue;
        }
        let mut bytes = Vec::new();
        let mut i = 0u64;
        let mut ok = true;
        while bytes.len() < len {
            match mem_word(st, base, data_at + 32 * i)
                .and_then(|w| as_const(&w))
            {
                Some(c) => bytes.extend_from_slice(&c.to_be_bytes::<32>()),
                None => {
                    ok = false;
                    break;
                }
            }
            i += 1;
        }
        if !ok {
            continue;
        }
        bytes.truncate(len);
        if bytes.iter().all(|b| (0x20..0x7f).contains(b)) {
            if let Ok(text) = String::from_utf8(bytes) {
                return Some(text);
            }
        }
    }
    None
}

fn calldata_expr(off: &E, ctx: &Ctx) -> E {
    if let Some(c) = as_const(off) {
        let o = c.as_limbs()[0];
        if o >= 4 && (o - 4) % 32 == 0 {
            let idx = ((o - 4) / 32) as usize;
            if let Some(name) = ctx.arg_words.get(idx) {
                return var(name.clone());
            }
            return var(format!("arg_word_{idx}"));
        }
        if o == 0 {
            return var("msg.sig");
        }
    }
    Rc::new(Expr::Calldata(off.clone()))
}

/// Width of a low-bits mask of the form 2^w - 1, when it is one.
fn mask_width(m: U256) -> Option<u32> {
    (1..=256u32).find(|w| {
        m == if *w == 256 {
            U256::MAX
        } else {
            (U256::from(1) << (*w as usize)) - U256::from(1)
        }
    })
}

/// and(x, mask) cleanups: address mask, small-int mask, packed
/// storage field extraction.
fn clean_and(a: E, b: E) -> E {
    let (x, mask) = if as_const(&b).is_some() {
        (a, b)
    } else if as_const(&a).is_some() {
        (b, a)
    } else {
        return bin("&", a, b);
    };
    let m = as_const(&mask).unwrap();
    if m == (U256::from(1) << 160) - U256::from(1) {
        return func("address", vec![x]);
    }
    for bits in [8u32, 16, 32, 64, 112, 128, 224, 248] {
        if m == (U256::from(1) << bits) - U256::from(1) {
            return func(format!("uint{bits}"), vec![x]);
        }
    }
    // Packed field: and(shr(shift, sload), mask)
    if let Expr::Bin(">>", inner, shift) = &*x {
        if let Expr::SLoadPath(path) = &**inner {
            if let Some(sh) = as_const(shift) {
                let sh = sh.as_limbs()[0];
                if sh % 8 == 0 && !matches!(path, StoragePath::PackedField { .. }) {
                    return Rc::new(Expr::SLoadPath(StoragePath::PackedField {
                        parent: Box::new(path.clone()),
                        bit_offset: sh as u32,
                        bit_width: mask_width(m),
                    }));
                }
            }
        }
    }
    if let Expr::SLoadPath(path) = &*x {
        // Low packed field read, unless the mask is a flag test.
        if m > U256::from(1)
            && m < (U256::from(1) << 248)
            && !matches!(path, StoragePath::PackedField { .. })
        {
            return Rc::new(Expr::SLoadPath(StoragePath::PackedField {
                parent: Box::new(path.clone()),
                bit_offset: 0,
                bit_width: mask_width(m),
            }));
        }
        if m >= (U256::from(1) << 248) {
            return x;
        }
    }
    bin("&", x, mask)
}

fn clean_shr(shift: E, x: E) -> E {
    // shr(224, calldataload(0)) is the selector.
    if is_const(&shift, 224) {
        if let Expr::Var(name) = &*x {
            if name == "msg.sig" {
                return x;
            }
        }
    }
    bin(">>", x, shift)
}

// ------------------------------------------------------------------
// Region structuring
// ------------------------------------------------------------------

const EXIT: usize = usize::MAX;

struct Structurer<'a> {
    region: &'a Region,
    ipdom: HashMap<usize, usize>,
    loop_headers: HashMap<usize, HashSet<usize>>, // header -> loop blocks
    emitted: HashSet<usize>,
    lines: Vec<Line>,
    gotos: usize,
    goto_targets: HashSet<usize>,
}

#[derive(Clone)]
enum Line {
    Text(usize, String),
    BlockStart(usize, usize), // indent, pc
}

impl Decompiler {
    fn structure_function(
        &mut self,
        entry: usize,
        ctx: &Ctx,
    ) -> (Vec<String>, usize, usize, Vec<String>, usize, usize) {
        let region = self.analyze_region(entry, ctx);
        if std::env::var("CFG_DEBUG").is_ok() {
            eprintln!("entry {entry} blocks {} inputs {} returns {}", region.blocks.len(), region.inputs, region.returns);
            for (pc, out) in &region.blocks {
                eprintln!("  block {pc} stmts {} term {:?}", out.stmts.len(), out.term);
            }
        }
        let (ipdom, loop_headers) = compute_structure(&region, entry);
        let mut s = Structurer {
            region: &region,
            ipdom,
            loop_headers,
            emitted: HashSet::new(),
            lines: Vec::new(),
            gotos: 0,
            goto_targets: HashSet::new(),
        };
        let stop: HashSet<usize> = [EXIT].into_iter().collect();
        s.structure(entry, &stop, &[], 1);
        // Blocks never reached by structuring are reported, not hidden.
        let mut unstructured = region.unstructured.clone();
        for pc in region.blocks.keys() {
            if !s.emitted.contains(pc) {
                unstructured.push(format!("block 0x{pc:x} not structured"));
            }
        }
        let mut lines = Vec::new();
        for line in &s.lines {
            match line {
                Line::Text(indent, text) => {
                    lines.push(format!("{}{}", "    ".repeat(*indent), text))
                }
                Line::BlockStart(indent, pc) => {
                    if s.goto_targets.contains(pc) {
                        lines.push(format!("{}label_0x{pc:x}:", "    ".repeat(*indent)));
                    }
                }
            }
        }
        // Dead phi assignments: a phi whose value is never read in
        // the structured text (its use sat in a block structuring
        // did not emit) is removed with its origin comment, so
        // merge bookkeeping for dead stack slots stays out of the
        // output. Iterated because removing one can orphan another.
        loop {
            let mut reads: BTreeMap<String, usize> = BTreeMap::new();
            for line in &lines {
                let trimmed = line.trim_start();
                if trimmed.starts_with("//") {
                    continue;
                }
                for token in phi_tokens(line) {
                    if trimmed.starts_with(&format!("{token} =")) {
                        // Right-hand side reads still count.
                        let rhs = trimmed.splitn(2, '=').nth(1).unwrap_or("");
                        for t in phi_tokens(rhs) {
                            *reads.entry(t).or_insert(0) += 1;
                        }
                        break;
                    }
                    *reads.entry(token).or_insert(0) += 1;
                }
            }
            let before = lines.len();
            let mut kept: Vec<String> = Vec::with_capacity(lines.len());
            for line in lines.into_iter() {
                let trimmed = line.trim_start().to_string();
                let dead_phi = phi_tokens(&trimmed).into_iter().find(|token| {
                    trimmed.starts_with(&format!("{token} ="))
                        && reads.get(token).copied().unwrap_or(0) == 0
                });
                if dead_phi.is_some() {
                    // Drop its origin comment directly above.
                    if kept
                        .last()
                        .map(|l: &String| l.contains("has no stack value on this path"))
                        .unwrap_or(false)
                    {
                        kept.pop();
                    }
                    continue;
                }
                kept.push(line);
            }
            lines = kept;
            if lines.len() == before {
                break;
            }
        }
        // Any phi variable still used without an assignment in the
        // structured text is named explicitly instead of silently
        // appearing from nowhere.
        {
            let mut assigned: BTreeSet<String> = BTreeSet::new();
            let mut used: BTreeSet<String> = BTreeSet::new();
            for line in &lines {
                let trimmed = line.trim_start();
                if trimmed.starts_with("//") {
                    continue;
                }
                for token in phi_tokens(line) {
                    if trimmed.starts_with(&format!("{token} =")) {
                        assigned.insert(token);
                    } else {
                        used.insert(token);
                    }
                }
            }
            let unresolved: Vec<&String> = used.difference(&assigned).collect();
            for chunk in unresolved.chunks(4) {
                lines.push(format!(
                    "    // unresolved phi origins: {}",
                    chunk
                        .iter()
                        .map(|s| s.as_str())
                        .collect::<Vec<_>>()
                        .join(", ")
                ));
            }
        }
        (
            lines,
            region.blocks.len(),
            s.gotos,
            unstructured,
            region.inputs,
            region.returns,
        )
    }
}

fn region_edges(region: &Region) -> HashMap<usize, Vec<usize>> {
    let mut edges = HashMap::new();
    for (pc, out) in &region.blocks {
        let succs = match &out.term {
            Some(Term::Next(to)) | Some(Term::CallNext(to)) => vec![*to],
            Some(Term::Jumpi { t, f, .. }) => vec![*t, *f],
            _ => vec![EXIT],
        };
        edges.insert(
            *pc,
            succs
                .into_iter()
                .map(|s| if region.blocks.contains_key(&s) { s } else { EXIT })
                .collect(),
        );
    }
    edges
}

fn compute_structure(
    region: &Region,
    entry: usize,
) -> (HashMap<usize, usize>, HashMap<usize, HashSet<usize>>) {
    let edges = region_edges(region);
    let mut preds: HashMap<usize, Vec<usize>> = HashMap::new();
    for (u, succs) in &edges {
        for v in succs {
            preds.entry(*v).or_default().push(*u);
        }
    }
    let idom = cooper_idom(entry, &edges, &preds);
    // Reverse graph for post-dominators: entry is EXIT, successors
    // are predecessors in the original graph.
    let mut redges: HashMap<usize, Vec<usize>> = HashMap::new();
    let mut rpreds: HashMap<usize, Vec<usize>> = HashMap::new();
    for (u, succs) in &edges {
        for v in succs {
            redges.entry(*v).or_default().push(*u);
            rpreds.entry(*u).or_default().push(*v);
        }
    }
    redges.entry(EXIT).or_default();
    let ipdom = cooper_idom(EXIT, &redges, &rpreds);
    // Dominance test via idom-tree entry/exit intervals.
    let mut children: HashMap<usize, Vec<usize>> = HashMap::new();
    for (n, d) in &idom {
        if n != d {
            children.entry(*d).or_default().push(*n);
        }
    }
    let mut tin: HashMap<usize, usize> = HashMap::new();
    let mut tout: HashMap<usize, usize> = HashMap::new();
    let mut timer = 0usize;
    let mut stack: Vec<(usize, bool)> = vec![(entry, false)];
    while let Some((n, exiting)) = stack.pop() {
        if exiting {
            tout.insert(n, timer);
            timer += 1;
            continue;
        }
        if tin.contains_key(&n) {
            continue;
        }
        tin.insert(n, timer);
        timer += 1;
        stack.push((n, true));
        for c in children.get(&n).cloned().unwrap_or_default() {
            stack.push((c, false));
        }
    }
    let dominates = |a: usize, b: usize| -> bool {
        match (tin.get(&a), tout.get(&a), tin.get(&b), tout.get(&b)) {
            (Some(&ta), Some(&oa), Some(&tb), Some(&ob)) => ta <= tb && ob <= oa,
            _ => false,
        }
    };
    let mut loop_headers: HashMap<usize, HashSet<usize>> = HashMap::new();
    for (u, succs) in &edges {
        for v in succs {
            if *v != EXIT && u != v && dominates(*v, *u) {
                let body = loop_headers.entry(*v).or_default();
                body.insert(*v);
                let mut stack = vec![*u];
                while let Some(x) = stack.pop() {
                    if body.insert(x) {
                        for p in preds.get(&x).cloned().unwrap_or_default() {
                            stack.push(p);
                        }
                    }
                }
            }
        }
    }
    (ipdom, loop_headers)
}

/// Cooper-Harvey-Kennedy immediate dominators over the subgraph
/// reachable from `entry`.
fn cooper_idom(
    entry: usize,
    edges: &HashMap<usize, Vec<usize>>,
    preds: &HashMap<usize, Vec<usize>>,
) -> HashMap<usize, usize> {
    // Reverse postorder.
    let mut visited = HashSet::new();
    let mut postorder = Vec::new();
    let mut stack: Vec<(usize, bool)> = vec![(entry, false)];
    while let Some((n, exiting)) = stack.pop() {
        if exiting {
            postorder.push(n);
            continue;
        }
        if !visited.insert(n) {
            continue;
        }
        stack.push((n, true));
        for s in edges.get(&n).cloned().unwrap_or_default() {
            stack.push((s, false));
        }
    }
    let rpo: Vec<usize> = postorder.into_iter().rev().collect();
    let index: HashMap<usize, usize> =
        rpo.iter().enumerate().map(|(i, n)| (*n, i)).collect();
    let mut idom: HashMap<usize, usize> = HashMap::new();
    idom.insert(entry, entry);
    let intersect = |idom: &HashMap<usize, usize>, mut a: usize, mut b: usize| -> usize {
        while a != b {
            while index[&a] > index[&b] {
                a = idom[&a];
            }
            while index[&b] > index[&a] {
                b = idom[&b];
            }
        }
        a
    };
    loop {
        let mut changed = false;
        for n in &rpo {
            if *n == entry {
                continue;
            }
            let ps: Vec<usize> = preds
                .get(n)
                .cloned()
                .unwrap_or_default()
                .into_iter()
                .filter(|p| idom.contains_key(p))
                .collect();
            if ps.is_empty() {
                continue;
            }
            let mut new_idom = ps[0];
            for p in &ps[1..] {
                new_idom = intersect(&idom, *p, new_idom);
            }
            if idom.get(n) != Some(&new_idom) {
                idom.insert(*n, new_idom);
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    idom
}

impl<'a> Structurer<'a> {
    fn text(&mut self, indent: usize, text: String) {
        self.lines.push(Line::Text(indent, text));
    }

    fn emit_block(&mut self, pc: usize, indent: usize) {
        self.emitted.insert(pc);
        self.lines.push(Line::BlockStart(indent, pc));
        if let Some(out) = self.region.blocks.get(&pc) {
            for stmt in &out.stmts {
                for line in render_stmt(stmt) {
                    self.text(indent, line);
                }
            }
        }
    }

    fn is_revert_block(&self, pc: usize) -> Option<String> {
        // A block whose only effect is reverting, possibly through a
        // short chain of plain jumps.
        let mut cur = pc;
        for _ in 0..4 {
            let out = self.region.blocks.get(&cur)?;
            let mut reason = None;
            for stmt in &out.stmts {
                match stmt {
                    Stmt::Revert(text) => reason = Some(text.clone()),
                    Stmt::Comment(_) => {}
                    // Revert helpers reached through an internal
                    // call still count as a reverting side.
                    Stmt::Assign(_, _) | Stmt::Expr(_) => {}
                    _ => return None,
                }
            }
            if let Some(r) = reason {
                return Some(r);
            }
            match &out.term {
                Some(Term::Next(to)) | Some(Term::CallNext(to)) => cur = *to,
                _ => return None,
            }
        }
        None
    }

    /// First block reachable from both branch sides. The
    /// immediate post-dominator can be a farther outer merge
    /// when one side exits the region, which leaves the nearer
    /// shared tail emitted inside one branch and reached by
    /// goto from the other.
    fn merge_candidate(&self, t: usize, f: usize) -> Option<usize> {
        let edges = region_edges(self.region);
        let reach = |start: usize| -> HashMap<usize, usize> {
            let mut dist: HashMap<usize, usize> = HashMap::new();
            let mut queue: VecDeque<usize> = VecDeque::new();
            dist.insert(start, 0);
            queue.push_back(start);
            while let Some(n) = queue.pop_front() {
                let d = dist[&n];
                if d > 64 {
                    continue;
                }
                for s in edges.get(&n).cloned().unwrap_or_default() {
                    if s != EXIT && !dist.contains_key(&s) {
                        dist.insert(s, d + 1);
                        queue.push_back(s);
                    }
                }
            }
            dist
        };
        let rt = reach(t);
        let rf = reach(f);
        rt.iter()
            .filter(|(n, _)| **n != t && **n != f && rf.contains_key(*n))
            .filter(|(n, _)| !self.emitted.contains(*n))
            .min_by_key(|(n, d)| (*d + rf[*n], **n))
            .map(|(n, _)| *n)
    }

    fn structure(
        &mut self,
        mut pc: usize,
        stop: &HashSet<usize>,
        loops: &[(usize, usize)], // (header, exit)
        indent: usize,
    ) {
        loop {
            if pc == EXIT || stop.contains(&pc) {
                return;
            }
            // Loop exit / continue checks.
            for (header, exit) in loops {
                if pc == *exit {
                    self.text(indent, "break;".to_string());
                    return;
                }
                if pc == *header && self.emitted.contains(&pc) {
                    self.text(indent, "continue;".to_string());
                    return;
                }
            }
            if self.emitted.contains(&pc) {
                if self.inline_small_tail(pc, indent) {
                    return;
                }
                self.gotos += 1;
                self.goto_targets.insert(pc);
                self.text(indent, format!("goto label_0x{pc:x};"));
                return;
            }
            // Loop header?
            if let Some(body) = self.loop_headers.get(&pc).cloned() {
                if !loops.iter().any(|(h, _)| *h == pc) {
                    self.structure_loop(pc, &body, stop, loops, indent);
                    // Continue after the loop at its exit.
                    let exit = self.loop_exit(pc, &body);
                    match exit {
                        Some(e) if e != EXIT && !stop.contains(&e) => {
                            pc = e;
                            continue;
                        }
                        _ => return,
                    }
                }
            }
            let Some(out) = self.region.blocks.get(&pc).cloned() else {
                self.text(indent, format!("// missing block 0x{pc:x}"));
                return;
            };
            self.emit_block(pc, indent);
            match &out.term {
                Some(Term::Next(to)) | Some(Term::CallNext(to)) => {
                    pc = *to;
                }
                Some(Term::Jumpi { cond, t, f }) => {
                    let (t, f) = (*t, *f);
                    let ipdom_merge = self.ipdom.get(&pc).copied().unwrap_or(EXIT);
                    let merge = match self.merge_candidate(t, f) {
                        Some(candidate)
                            if ipdom_merge == EXIT
                                && !stop.contains(&candidate) =>
                        {
                            candidate
                        }
                        _ => ipdom_merge,
                    };
                    // require-style: one side only reverts.
                    if let Some(reason) = self.is_revert_block(t) {
                        if !self.emitted.contains(&t) {
                            self.mark_revert_chain(t);
                            if !is_decoding_guard(&negate(cond)) {
                                self.text(
                                    indent,
                                    require_text(&negate(cond), &reason),
                                );
                            }
                            pc = f;
                            continue;
                        }
                    }
                    if let Some(reason) = self.is_revert_block(f) {
                        if !self.emitted.contains(&f) {
                            self.mark_revert_chain(f);
                            if !is_decoding_guard(cond) {
                                self.text(indent, require_text(cond, &reason));
                            }
                            pc = t;
                            continue;
                        }
                    }
                    let mut inner_stop = stop.clone();
                    if merge != EXIT {
                        inner_stop.insert(merge);
                    }
                    if t == merge && f != merge {
                        self.text(
                            indent,
                            honesty_mark_line(format!(
                                "if ({}) {{",
                                render_cond(&negate(cond))
                            )),
                        );
                        self.structure(f, &inner_stop, loops, indent + 1);
                        self.text(indent, "}".to_string());
                    } else if f == merge && t != merge {
                        self.text(
                            indent,
                            honesty_mark_line(format!("if ({}) {{", render_cond(cond))),
                        );
                        self.structure(t, &inner_stop, loops, indent + 1);
                        self.text(indent, "}".to_string());
                    } else if t != merge && f != merge {
                        self.text(
                            indent,
                            honesty_mark_line(format!("if ({}) {{", render_cond(cond))),
                        );
                        self.structure(t, &inner_stop, loops, indent + 1);
                        self.text(indent, "} else {".to_string());
                        self.structure(f, &inner_stop, loops, indent + 1);
                        self.text(indent, "}".to_string());
                    }
                    if merge == EXIT || stop.contains(&merge) {
                        return;
                    }
                    pc = merge;
                }
                Some(Term::ReturnJump(values)) => {
                    if values.is_empty() {
                        self.text(indent, "return;".to_string());
                    } else {
                        let rendered: Vec<String> =
                            values.iter().map(|v| render(v, 0)).collect();
                        self.text(
                            indent,
                            honesty_mark_line(format!(
                                "return ({});",
                                rendered.join(", ")
                            )),
                        );
                    }
                    return;
                }
                Some(Term::Goto(dest)) => {
                    self.gotos += 1;
                    self.text(
                        indent,
                        format!("goto {}; // unresolved dynamic jump", render(dest, 0)),
                    );
                    return;
                }
                _ => return,
            }
        }
    }

    fn inline_small_tail(&mut self, pc: usize, indent: usize) -> bool {
        // A short chain ending in return/revert is cleaner inlined
        // than reached by goto, even if it was already emitted.
        let mut chain = Vec::new();
        let mut cur = pc;
        for _ in 0..3 {
            let Some(out) = self.region.blocks.get(&cur) else {
                return false;
            };
            chain.push(cur);
            match &out.term {
                Some(Term::End) | Some(Term::ReturnJump(_)) => {
                    for b in chain {
                        if let Some(out) = self.region.blocks.get(&b) {
                            for stmt in &out.stmts {
                                for line in render_stmt(stmt) {
                                    self.text(indent, line);
                                }
                            }
                            if let Some(Term::ReturnJump(values)) = &out.term {
                                if values.is_empty() {
                                    self.text(indent, "return;".to_string());
                                } else {
                                    let rendered: Vec<String> =
                                        values.iter().map(|v| render(v, 0)).collect();
                                    self.text(
                                        indent,
                                        format!("return ({});", rendered.join(", ")),
                                    );
                                }
                            }
                        }
                    }
                    return true;
                }
                Some(Term::Next(to)) | Some(Term::CallNext(to)) => cur = *to,
                _ => return false,
            }
        }
        false
    }

    fn mark_revert_chain(&mut self, mut pc: usize) {
        for _ in 0..4 {
            if !self.emitted.insert(pc) {
                return;
            }
            match self.region.blocks.get(&pc).and_then(|o| o.term.clone()) {
                Some(Term::Next(to)) | Some(Term::CallNext(to)) => pc = to,
                _ => return,
            }
        }
    }

    fn loop_exit(&self, header: usize, body: &HashSet<usize>) -> Option<usize> {
        let edges = region_edges(self.region);
        let mut exits = Vec::new();
        for b in body {
            for s in edges.get(b).cloned().unwrap_or_default() {
                if !body.contains(&s) {
                    exits.push(s);
                }
            }
        }
        exits.sort();
        exits.dedup();
        let _ = header;
        exits.into_iter().next()
    }

    fn structure_loop(
        &mut self,
        header: usize,
        body: &HashSet<usize>,
        stop: &HashSet<usize>,
        loops: &[(usize, usize)],
        indent: usize,
    ) {
        let exit = self.loop_exit(header, body).unwrap_or(EXIT);
        let mut inner_loops: Vec<(usize, usize)> = loops.to_vec();
        inner_loops.push((header, exit));
        let mut inner_stop = stop.clone();
        inner_stop.insert(exit);
        // Header with a conditional exit becomes while (cond).
        if let Some(out) = self.region.blocks.get(&header).cloned() {
            if let Some(Term::Jumpi { cond, t, f }) = &out.term {
                let (cond, t, f) = (cond.clone(), *t, *f);
                if f == exit && body.contains(&t) {
                    self.emitted.insert(header);
                    self.lines.push(Line::BlockStart(indent, header));
                    for stmt in &out.stmts {
                        for line in render_stmt(stmt) {
                            self.text(indent, line);
                        }
                    }
                    self.text(
                        indent,
                        honesty_mark_line(format!("while ({}) {{", render_cond(&cond))),
                    );
                    let mut body_stop = inner_stop.clone();
                    body_stop.insert(header);
                    self.structure(t, &body_stop, &inner_loops, indent + 1);
                    self.text(indent, "}".to_string());
                    return;
                }
                if t == exit && body.contains(&f) {
                    self.emitted.insert(header);
                    self.lines.push(Line::BlockStart(indent, header));
                    for stmt in &out.stmts {
                        for line in render_stmt(stmt) {
                            self.text(indent, line);
                        }
                    }
                    self.text(
                        indent,
                        honesty_mark_line(format!("while ({}) {{", render_cond(&negate(&cond)))),
                    );
                    let mut body_stop = inner_stop.clone();
                    body_stop.insert(header);
                    self.structure(f, &body_stop, &inner_loops, indent + 1);
                    self.text(indent, "}".to_string());
                    return;
                }
            }
        }
        self.text(indent, "while (true) {".to_string());
        self.structure(header, &inner_stop, &inner_loops, indent + 1);
        self.text(indent, "}".to_string());
    }
}

fn require_text(cond: &E, revert: &str) -> String {
    // revert is rendered as revert("reason") / revert() / revert X(..)
    let line = if let Some(inner) = revert
        .strip_prefix("revert(")
        .and_then(|s| s.strip_suffix(')'))
    {
        if inner.is_empty() {
            format!("require({});", render_cond(cond))
        } else {
            format!("require({}, {});", render_cond(cond), inner)
        }
    } else {
        format!("if (!({})) {revert};", render_cond(cond))
    };
    honesty_mark_line(line)
}

/// Honesty marks applied where a statement is rendered, so
/// they travel with the typed statement instead of being
/// patched onto finished text: a raw storage access says its
/// slot was not recovered, elided call arguments say so, and
/// the allocator pointer inside a guard is an unproven value,
/// not a condition.
fn honesty_mark_line(line: String) -> String {
    let mut out = line;
    if out.trim_start().starts_with("require(") && out.contains("free_mem") {
        out = out.replace("free_mem", "unknown");
    }
    if out.contains("storage[") && !out.contains("slot not recovered") {
        out.push_str(" // slot not recovered");
    }
    if out.contains("...)") && !out.contains("not recovered") {
        out.push_str(" // args not recovered");
    }
    out
}

pub fn render_stmt(stmt: &Stmt) -> Vec<String> {
    render_stmt_lines(stmt)
        .into_iter()
        .map(honesty_mark_line)
        .collect()
}

fn render_stmt_lines(stmt: &Stmt) -> Vec<String> {
    match stmt {
        Stmt::Assign(name, e) => vec![format!("{name} = {};", render(e, 0))],
        Stmt::Expr(e) => vec![format!("{};", render(e, 0))],
        Stmt::SStore(path, e) => vec![format!("{} = {};", path.render(), render(e, 0))],
        Stmt::TStore(path, e) => {
            vec![format!("tstore({}, {});", path.render(), render(e, 0))]
        }
        Stmt::Log {
            topics,
            data,
            data_raw,
        } => {
            if let Some(t0) = topics.first() {
                if let Some(c) = as_const(t0) {
                    if let Some(sig) = dict::local_event(&format!("{c:064x}")) {
                        let name = sig.split('(').next().unwrap_or(sig);
                        let mut args: Vec<String> = topics[1..]
                            .iter()
                            .map(|t| format!("indexed: {}", render(t, 0)))
                            .collect();
                        args.extend(data.iter().map(|d| render(d, 0)));
                        return vec![format!("emit {name}({});", args.join(", "))];
                    }
                }
            }
            let topics_r: Vec<String> = topics.iter().map(|t| render(t, 0)).collect();
            match data_raw {
                Some(raw) => vec![format!(
                    "log(topics: [{}], data: mem[{}..]); // event not recovered",
                    topics_r.join(", "),
                    render(raw, 0)
                )],
                None => {
                    let data_r: Vec<String> = data.iter().map(|d| render(d, 0)).collect();
                    vec![format!(
                        "log(topics: [{}], data: [{}]); // event not recovered",
                        topics_r.join(", "),
                        data_r.join(", ")
                    )]
                }
            }
        }
        Stmt::Return(words) => {
            if words.is_empty() {
                vec!["return;".to_string()]
            } else if words.len() == 1 {
                vec![format!("return {};", render(&words[0], 0))]
            } else {
                let rendered: Vec<String> = words.iter().map(|w| render(w, 0)).collect();
                vec![format!("return ({});", rendered.join(", "))]
            }
        }
        Stmt::ReturnRaw(off, len) => vec![format!(
            "return mem[{}..{}]; // return data not recovered",
            render(off, 0),
            render(&bin("+", off.clone(), len.clone()), 0)
        )],
        Stmt::Revert(text) => vec![format!("{text};")],
        Stmt::Stop => vec!["return;".to_string()],
        Stmt::SelfDestruct(a) => vec![format!("selfdestruct({});", render(a, 0))],
        Stmt::Comment(text) => vec![format!("// {text}")],
        Stmt::Raw(text) => vec![text.clone()],
    }
}

fn rename_inputs(line: &str, args_max: usize, params: usize) -> String {
    // Input slots are top-relative: in0 is the topmost argument,
    // in{args_max} is the return address itself, and slots below
    // it are operand copies the call site now passes explicitly.
    // Anything that cannot be bound to a declared parameter is
    // rendered unknown, never left as a bare inN operand.
    let mut out = String::with_capacity(line.len());
    let bytes = line.as_bytes();
    let mut i = 0;
    while i < bytes.len() {
        if line[i..].starts_with("in")
            && i + 2 < bytes.len()
            && bytes[i + 2].is_ascii_digit()
            && (i == 0 || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
        {
            let mut j = i + 2;
            while j < bytes.len() && bytes[j].is_ascii_digit() {
                j += 1;
            }
            if let Ok(k) = line[i + 2..j].parse::<usize>() {
                if k < args_max {
                    out.push_str(&format!("param_{}", args_max - 1 - k));
                } else if k > args_max && k - 1 < params {
                    out.push_str(&format!("param_{}", k - 1));
                } else {
                    out.push_str("unknown");
                }
                i = j;
                continue;
            }
        }
        out.push(bytes[i] as char);
        i += 1;
    }
    out
}

/// Memory slot identity in canonical base-plus-offset form, so a
/// word written at `ptr + 32` is found by a lookup at the same
/// address built a different way. The free-memory pointer word
/// itself is the canonical allocation base.
fn mem_key(e: &E) -> String {
    if let Some(c) = as_const(e) {
        return format!("{}", c.as_limbs()[0]);
    }
    match &**e {
        Expr::MLoad(off) if is_const(off, 64) => "free".to_string(),
        // The rendered free-memory pointer name is the same
        // allocation base as the raw mload(64) word.
        Expr::Var(name) if name == "free_mem" => "free".to_string(),
        Expr::Var(name) => format!("v:{name}"),
        Expr::Bin("+", a, b) => {
            if let Some(c) = as_const(b) {
                return format!("{}+{}", mem_key(a), c.as_limbs()[0]);
            }
            if let Some(c) = as_const(a) {
                return format!("{}+{}", mem_key(b), c.as_limbs()[0]);
            }
            expr::key(e)
        }
        Expr::Bin("-", a, b) => {
            if let Some(c) = as_const(b) {
                return format!("{}-{}", mem_key(a), c.as_limbs()[0]);
            }
            expr::key(e)
        }
        _ => expr::key(e),
    }
}

/// Word stored at `off + delta`, if the memory model knows it.
fn mem_word(st: &State, off: &E, delta: u64) -> Option<E> {
    if delta == 0 {
        return st.mem.get(&mem_key(off)).cloned();
    }
    let shifted = bin("+", off.clone(), konst(delta));
    if let Some(w) = st.mem.get(&mem_key(&shifted)) {
        return Some(w.clone());
    }
    // A constant base with a symbolic-looking offset expression
    // can also land on a plain decimal slot.
    if let Some(c) = as_const(off) {
        return st.mem.get(&format!("{}", c.as_limbs()[0] + delta)).cloned();
    }
    None
}

/// Drop memory words at or after a destination whose contents a
/// copy operation overwrites with unknown data.
fn invalidate_mem(st: &mut State, dst: &E) {
    let base = mem_key(dst);
    st.mem.retain(|k, _| {
        k != &base && !k.starts_with(&format!("{base}+")) && !k.starts_with(&format!("{base}-"))
    });
}

fn is_decoding_guard(cond: &E) -> bool {
    // Compiler ABI-decoding validation: calldata length bounds,
    // dynamic offset bounds, and clean-address checks. Decompilers
    // conventionally hide these; they carry no contract logic.
    let text = render(cond, 0);
    text.contains("msg.data.length")
        || text.contains("18446744073709551615")
        || (text.contains("- address(") && text.starts_with('!'))
}

fn renumber_vars(lines: &[String]) -> Vec<String> {
    let mut map: HashMap<String, String> = HashMap::new();
    lines
        .iter()
        .map(|line| {
            let mut out = String::with_capacity(line.len());
            let bytes = line.as_bytes();
            let mut i = 0;
            while i < bytes.len() {
                if line[i..].starts_with("var_")
                    && i + 4 < bytes.len()
                    && bytes[i + 4].is_ascii_digit()
                {
                    let mut j = i + 4;
                    while j < bytes.len() && bytes[j].is_ascii_digit() {
                        j += 1;
                    }
                    let old = &line[i..j];
                    let next = map.len();
                    let new = map
                        .entry(old.to_string())
                        .or_insert_with(|| format!("var_{next}"))
                        .clone();
                    out.push_str(&new);
                    i = j;
                } else {
                    out.push(bytes[i] as char);
                    i += 1;
                }
            }
            out
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn decode_hex(text: &str) -> Vec<u8> {
        let text = text.strip_prefix("0x").unwrap_or(text);
        (0..text.len())
            .step_by(2)
            .map(|i| u8::from_str_radix(&text[i..i + 2], 16).expect("hex"))
            .collect()
    }

    #[test]
    fn structures_a_small_contract() {
        // Two pure getters behind a dispatcher.
        let code = decode_hex("6080604052348015600e575f80fd5b50600436106030575f3560e01c80632125b65b146034578063b69ef8a8146044575b5f80fd5b6044603f3660046046565b505050565b005b5f805f606084860312156057575f80fd5b833563ffffffff811681146069575f80fd5b925060208401356001600160a01b03811681146083575f80fd5b915060408401356001600160e01b0381168114609d575f80fd5b80915050925092509256");
        let mut d = Decompiler::new(&code);
        let out = d.decompile();
        assert!(out.contains("selector 0x2125b65b"), "{out}");
        assert!(out.contains("selector 0xb69ef8a8"), "{out}");
        assert!(!out.contains("goto"), "{out}");
    }

    #[test]
    fn classifies_compiler_helpers() {
        let lines = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        assert_eq!(
            classify_helper(&lines(&["    return;"]), 0),
            HelperKind::NoOp
        );
        assert_eq!(
            classify_helper(
                &lines(&[
                    "    if (!in0) {",
                    "        revert();",
                    "    } else {",
                    "        return;",
                    "    }",
                ]),
                0
            ),
            HelperKind::RevertGuard {
                cond: "in0".to_string()
            }
        );
        // Checked arithmetic: panic guard dropped, operator stays.
        match classify_helper(
            &lines(&[
                "    require(in1 <= in1 + in0, Panic(17));",
                "    return (in1 + in0);",
            ]),
            1,
        ) {
            HelperKind::CheckedArith { return_expr } => {
                assert_eq!(return_expr, "in1 + in0");
            }
            other => panic!("expected checked arith, got {other:?}"),
        }
        // Dynamic bytes decode.
        match classify_helper(
            &lines(&[
                "    require(in0 + 31 < in1);",
                "    return (in0 + 32, calldataload(in0));",
            ]),
            2,
        ) {
            HelperKind::DecodeBytes { return_expr } => {
                assert_eq!(return_expr, "in0 + 32, calldataload(in0)");
            }
            other => panic!("expected decode bytes, got {other:?}"),
        }
        // A helper with a storage write is contract logic, never
        // inlined as plumbing.
        assert_eq!(
            classify_helper(
                &lines(&["    storage_0 = in0;", "    return;"]),
                0
            ),
            HelperKind::Other
        );
        match classify_helper(
            &lines(&[
                "    require(in0 - 4 >= 64);",
                "    if (arg_0.0 - address(arg_0.0) != 0) {",
                "        revert();",
                "    } else {",
                "        return (mload(64));",
                "    }",
            ]),
            1,
        ) {
            HelperKind::DecodePtr { arg_words } => {
                assert_eq!(arg_words, vec!["arg_0.0".to_string()]);
            }
            other => panic!("expected decode ptr, got {other:?}"),
        }
    }

    #[test]
    fn phi_assignments_carry_branch_values() {
        // Merge block 0x30 reads slot 0 as a phi; both predecessor
        // edges must assign it explicitly.
        let mk = |stmts: Vec<Stmt>, term: Term| BlockOut {
            stmts,
            term: Some(term),
        };
        let mut outs = BTreeMap::new();
        outs.insert(0x10, mk(vec![], Term::Next(0x30)));
        outs.insert(0x20, mk(vec![], Term::Next(0x30)));
        outs.insert(
            0x30,
            mk(
                vec![Stmt::Assign("var_0".into(), var("phi_30_0"))],
                Term::End,
            ),
        );
        let mut states = HashMap::new();
        states.insert(
            0x30,
            State {
                stack: vec![var("phi_30_0")],
                ..State::default()
            },
        );
        let mut edges = HashMap::new();
        for (pred, value) in [(0x10usize, 7u64), (0x20, 9)] {
            edges.insert(
                (pred, 0x30),
                State {
                    stack: vec![konst(value)],
                    ..State::default()
                },
            );
        }
        materialize_phi_assignments(&mut outs, &states, &edges);
        let rendered: Vec<String> = outs
            .values()
            .flat_map(|o| o.stmts.iter().flat_map(render_stmt))
            .collect();
        assert!(rendered.iter().any(|l| l == "phi_30_0 = 7;"), "{rendered:?}");
        assert!(rendered.iter().any(|l| l == "phi_30_0 = 9;"), "{rendered:?}");
    }

    #[test]
    fn phi_substitution_reaches_template_text() {
        // Inlined helper lines carry rendered text inside a
        // variable node; a spurious phi there must still be
        // substituted or it leaks into the output unresolved.
        let e = var("(phi_30_0) * (phi_30_0)");
        let out = subst_var(&e, "phi_30_0", &var("var_1"));
        assert_eq!(render(&out, 0), "((var_1)) * ((var_1))");
        let lines = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        assert_eq!(
            classify_helper(
                &lines(&[
                    "    if (in0 == 0) {",
                    "        revert(Panic(17));",
                    "    } else {",
                    "        return ((phi_30_0) * (phi_30_0));",
                    "    }",
                ]),
                1,
            ),
            HelperKind::Other
        );
    }

    #[test]
    fn dominators_find_loop_header() {
        // Entry branches to a loop header that jumps back to itself
        // through a body block, then exits.
        let mk = |term: Term| BlockOut {
            stmts: vec![],
            term: Some(term),
        };
        let mut blocks = BTreeMap::new();
        blocks.insert(0, mk(Term::Next(10)));
        blocks.insert(
            10,
            mk(Term::Jumpi {
                cond: var("c"),
                t: 20,
                f: 30,
            }),
        );
        blocks.insert(20, mk(Term::Next(10)));
        blocks.insert(30, mk(Term::End));
        let region = Region {
            blocks,
            inputs: 0,
            returns: 0,
            unstructured: vec![],
        };
        let (ipdom, loops) = compute_structure(&region, 0);
        assert_eq!(ipdom.get(&10), Some(&30));
        assert!(loops.contains_key(&10));
        assert!(loops[&10].contains(&20));
    }
    #[test]
    fn input_slots_bind_to_declared_params_or_unknown() {
        // in0 is the top argument, in2 the return address when
        // two arguments sit above it, in3 a below-return operand
        // copy passed explicitly as the third parameter.
        assert_eq!(
            rename_inputs("return in0 + in1 + in3;", 2, 3),
            "return param_1 + param_0 + param_2;"
        );
        assert_eq!(rename_inputs("return in2;", 2, 3), "return unknown;");
        assert_eq!(rename_inputs("return in0;", 0, 0), "return unknown;");
    }


    #[test]
    fn storage_path_joins_through_merge_and_phi_assignment() {
        // The same mapping entry arriving under two variable
        // names joins to that entry; a different key stays a
        // merge value instead of claiming either entry.
        let path = StoragePath::Mapping {
            parent: Box::new(StoragePath::Slot(U256::from(3))),
            key: var("arg_0"),
        };
        let mut a = State {
            stack: vec![var("var_1")],
            ..State::default()
        };
        a.slot_bindings.insert("var_1".to_string(), path.clone());
        let mut b = State {
            stack: vec![var("var_2")],
            ..State::default()
        };
        b.slot_bindings.insert("var_2".to_string(), path.clone());
        let (merged, _) = merge_states(&a, &b, 0x40);
        assert_eq!(
            slot_path_of_bound(&merged.stack[0], &merged.slot_bindings).render(),
            "storage_3[arg_0]"
        );
        let other = StoragePath::Mapping {
            parent: Box::new(StoragePath::Slot(U256::from(3))),
            key: var("arg_1"),
        };
        b.slot_bindings.insert("var_2".to_string(), other);
        let (merged, _) = merge_states(&a, &b, 0x40);
        assert_eq!(render(&merged.stack[0], 0), "phi_40_0");
        // A merge variable assigned the same proven slot hash
        // on every predecessor edge resolves accesses through
        // it; assigned different hashes, it stays raw.
        let hash = keccak_preimage(vec![var("arg_0"), konst(3)]);
        let mut outs = BTreeMap::new();
        outs.insert(
            0x10,
            BlockOut {
                stmts: vec![Stmt::Assign("phi_40_0".into(), hash.clone())],
                term: Some(Term::Next(0x40)),
            },
        );
        outs.insert(
            0x20,
            BlockOut {
                stmts: vec![Stmt::Assign("phi_40_0".into(), hash)],
                term: Some(Term::Next(0x40)),
            },
        );
        outs.insert(
            0x40,
            BlockOut {
                stmts: vec![Stmt::Assign(
                    "var_0".into(),
                    Rc::new(Expr::SLoadPath(StoragePath::Field {
                        parent: Box::new(StoragePath::Raw(var("phi_40_0"))),
                        offset: 1,
                    })),
                )],
                term: Some(Term::End),
            },
        );
        canonicalize_region_paths(&mut outs);
        let rendered: Vec<String> = outs[&0x40]
            .stmts
            .iter()
            .flat_map(render_stmt)
            .collect();
        assert_eq!(rendered, vec!["var_0 = storage_3[arg_0].m1;".to_string()]);
    }

    #[test]
    fn keccak_preimage_is_all_or_nothing() {
        let mut decompiler = Decompiler::new(&[0x00]);
        // Both words of a mapping slot preimage proven in
        // memory: the preimage is captured and the slot is the
        // mapping entry.
        let mut st = State::default();
        st.mem.insert("0".to_string(), var("arg_0"));
        st.mem.insert("32".to_string(), konst(3));
        let e = decompiler.keccak_expr(&st, &konst(0), &konst(64));
        assert_eq!(
            slot_path_of_bound(&e, &st.slot_bindings).render(),
            "storage_3[arg_0]"
        );
        // One word missing: no partial preimage, the marked
        // slice is the honest result and no path is claimed.
        st.mem.remove("32");
        let e = decompiler.keccak_expr(&st, &konst(0), &konst(64));
        assert_eq!(
            render(&e, 0),
            "keccak256(mem[0..0 + 64] /* slice not recovered */)"
        );
        assert!(slot_path_of_bound(&e, &st.slot_bindings).contains_raw());
        // A nested mapping slot value as the second word gives
        // the nested entry, recursively.
        let mut st = State::default();
        st.mem.insert("0".to_string(), var("arg_1"));
        st.mem.insert(
            "32".to_string(),
            keccak_preimage(vec![var("arg_0"), konst(3)]),
        );
        let e = decompiler.keccak_expr(&st, &konst(0), &konst(64));
        assert_eq!(
            slot_path_of_bound(&e, &st.slot_bindings).render(),
            "storage_3[arg_0][arg_1]"
        );
    }

    #[test]
    fn temporary_elimination_preserves_effects() {
        // A dead hash and a single-use hash are removed; the
        // call, the log and the storage write all stay, in
        // count and in place.
        let mut outs = BTreeMap::new();
        outs.insert(
            0x10,
            BlockOut {
                stmts: vec![
                    Stmt::Assign(
                        "var_0".into(),
                        keccak_slice(var("p"), konst(64)),
                    ),
                    Stmt::Assign(
                        "var_1".into(),
                        keccak_preimage(vec![var("arg_0"), konst(3)]),
                    ),
                    Stmt::Assign(
                        "var_2".into(),
                        var("address(arg_1).call.foo()"),
                    ),
                    Stmt::Log {
                        topics: vec![konst(7)],
                        data: vec![var("var_1")],
                        data_raw: None,
                    },
                    Stmt::SStore(
                        StoragePath::Slot(U256::from(0)),
                        var("var_2"),
                    ),
                    Stmt::Assign("var_3".into(), bin("+", var("var_1"), konst(1))),
                ],
                term: Some(Term::ReturnJump(vec![var("var_3")])),
            },
        );
        let effects = |outs: &BTreeMap<usize, BlockOut>| {
            outs.values()
                .flat_map(|o| o.stmts.iter())
                .filter(|stmt| stmt_has_effect(stmt))
                .count()
        };
        let before = effects(&outs);
        eliminate_temporaries(&mut outs);
        assert_eq!(effects(&outs), before);
        let rendered: Vec<String> = outs[&0x10]
            .stmts
            .iter()
            .flat_map(render_stmt)
            .collect();
        assert!(
            rendered
                .iter()
                .any(|l| l == "var_2 = address(arg_1).call.foo();"),
            "{rendered:?}"
        );
        assert!(
            rendered.iter().any(|l| l.starts_with("log(")),
            "{rendered:?}"
        );
        assert!(
            rendered.iter().any(|l| l == "storage_0 = var_2;"),
            "{rendered:?}"
        );
        // The dead slice hash is gone; the hash read twice
        // keeps its assignment, and the single-use sum
        // travelled into the return.
        assert!(
            !rendered.iter().any(|l| l.contains("slice not recovered")),
            "{rendered:?}"
        );
        assert!(
            rendered
                .iter()
                .any(|l| l.contains("keccak256(abi.encode(arg_0, 3))")),
            "{rendered:?}"
        );
        assert!(
            !rendered.iter().any(|l| l.starts_with("var_0 =")),
            "{rendered:?}"
        );
    }

    #[test]
    fn dispatcher_seed_recovers_residue_stack() {
        // Dispatcher leaves a zero word under the selector; the
        // body reads the zero as a storage slot. Seeding from
        // simulation must recover both words.
        let code = decode_hex(
            "6080604052348015600f57600080fd5b506000803560e01c8063123456781461002a5780638da5cb5b1461003a575b600080fd5b506000548060a01c60005260206000f35b5060015460005260206000f3",
        );
        let decompiler = Decompiler::new(&code);
        let seed = decompiler.dispatcher_stack([0x12, 0x34, 0x56, 0x78], 0x2a);
        let rendered: Vec<String> = seed.iter().map(|e| render(e, 0)).collect();
        assert_eq!(rendered, vec!["0".to_string(), "305419896".to_string()]);
    }
}
