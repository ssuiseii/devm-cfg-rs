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

use alloy_primitives::U256;
use expr::{as_const, bin, func, is_const, konst, negate, render, render_cond, un, var, E, Expr};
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
    SStore(String, E),
    TStore(String, E),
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

pub struct Decompiler {
    fe: Frontend,
    /// Internal function entry pc -> index into internal list.
    internal_ids: HashMap<usize, usize>,
    internal_done: HashMap<usize, (usize, usize)>, // params, returns
    internal_in_progress: HashSet<usize>,
    internal_funcs: Vec<FuncOut>,
    internal_call_args: HashMap<usize, usize>,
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
        let internal = std::mem::take(&mut self.internal_funcs);
        for f in &internal {
            let params = self
                .internal_call_args
                .get(&f.entry)
                .copied()
                .unwrap_or(f.params);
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
                out.push_str(&rename_inputs(&line, params));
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
        out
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
        };
        let (mut lines, blocks, gotos, unstructured, _, _) =
            self.structure_function(info.offset, &ctx);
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
        states.insert(entry, State::default());
        queue.push_back(entry);
        let mut iterations = 0usize;
        let mut exec_count: HashMap<usize, usize> = HashMap::new();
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
        let inputs = states.values().map(|s| s.inputs).max().unwrap_or(0);
        Region {
            blocks: outs,
            inputs,
            returns,
            unstructured,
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
            (Some(x), None) => x.clone(),
            (None, Some(y)) => y.clone(),
            _ => var(format!("phi_{block_pc:x}_{i}")),
        };
        if ea.map(|x| expr::key(x)) != Some(expr::key(&e)) {
            changed = true;
        }
        stack.push(e);
    }
    let mut mem = HashMap::new();
    for (k, v) in &a.mem {
        if let Some(w) = b.mem.get(k) {
            if expr::key(v) == expr::key(w) {
                mem.insert(k.clone(), v.clone());
            }
        }
    }
    if mem.len() != a.mem.len() {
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
                    if matches!(&*e, Expr::Func(n, _) if n == "__mapslot") {
                        st.push(e);
                    } else {
                        let v = self.fresh_var();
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
                    let _dst = st.pop(); let _off = st.pop(); let _len = st.pop();
                    st.mem.clear();
                }
                0x38 => st.push(var("address(this).code.length")),
                0x39 => { let _a = st.pop(); let _b = st.pop(); let _c = st.pop(); st.mem.clear(); }
                0x3a => st.push(var("tx.gasprice")),
                0x3b => { let a = st.pop(); st.push(func("extcodesize", vec![a])); }
                0x3c => { let _a = st.pop(); let _b = st.pop(); let _c = st.pop(); let _d = st.pop(); st.mem.clear(); }
                0x3d => st.push(var("returndatasize()")),
                0x3e => { let _a = st.pop(); let _b = st.pop(); let _c = st.pop(); st.mem.clear(); }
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
                    let e = match st.mem.get(&mem_key(&off)) {
                        Some(v) => v.clone(),
                        None => Rc::new(Expr::MLoad(off)),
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
                    let name = self.slot_name(&slot);
                    st.push(Rc::new(Expr::SLoad(name)));
                }
                0x55 => {
                    let slot = st.pop();
                    let val = st.pop();
                    let (name, value) = self.store_target(&slot, val);
                    out.stmts.push(Stmt::SStore(name, value));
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
                    let name = self.slot_name(&slot);
                    st.push(Rc::new(Expr::TLoad(name)));
                }
                0x5d => {
                    let slot = st.pop();
                    let val = st.pop();
                    let (name, value) = self.store_target(&slot, val);
                    out.stmts.push(Stmt::TStore(name, value));
                }
                0x5e => { let _a = st.pop(); let _b = st.pop(); let _c = st.pop(); st.mem.clear(); }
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
                BlockKind::DynJump(_) => Term::Goto(var("unknown")),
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
            if let Some(pos) = ret_pos {
                let ret = as_const(&st.stack[pos]).unwrap().as_limbs()[0] as usize;
                let args: Vec<E> = st.stack[pos + 1..].to_vec();
                let seen = self.internal_call_args.entry(to).or_insert(0);
                *seen = (*seen).max(args.len());
                let (params, returns) = self.ensure_internal(to, ctx);
                let _ = params;
                let id = self.internal_ids[&to];
                let call = func(format!("internal_{id}"), args);
                let base: Vec<E> = st.stack[..pos].to_vec();
                st.stack = base;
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
        };
        let (lines, blocks, gotos, unstructured, inputs, returns) =
            self.structure_function(entry, &ictx);
        self.internal_in_progress.remove(&entry);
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

    fn keccak_expr(&mut self, st: &State, off: &E, len: &E) -> E {
        if as_const(off).is_none() {
            if let Some(l) = as_const(len) {
                let l = l.as_limbs()[0];
                if l % 32 == 0 && l > 0 && l <= 320 {
                    let mut words = Vec::new();
                    let mut ok = true;
                    for i in 0..(l / 32) {
                        let key = if i == 0 {
                            mem_key(off)
                        } else {
                            mem_key(&bin("+", off.clone(), konst(32 * i)))
                        };
                        match st.mem.get(&key) {
                            Some(w) => words.push(w.clone()),
                            None => {
                                ok = false;
                                break;
                            }
                        }
                    }
                    if ok {
                        if words.len() == 2 {
                            if let Some(slot) = as_const(&words[1]) {
                                return func(
                                    "__mapslot",
                                    vec![words[0].clone(), Rc::new(Expr::Const(slot))],
                                );
                            }
                            if matches!(&*words[1], Expr::Func(n, _) if n == "__mapslot") {
                                return func("__mapslot", words);
                            }
                        }
                        if words.len() == 1 {
                            return func("keccak256", words);
                        }
                        return func("keccak256", vec![func("abi.encode", words)]);
                    }
                }
            }
        }
        if let (Some(o), Some(l)) = (as_const(off), as_const(len)) {
            let (o, l) = (o.as_limbs()[0], l.as_limbs()[0]);
            if l == 64 {
                if let (Some(k), Some(s)) = (
                    st.mem.get(&format!("{}", o)),
                    st.mem.get(&format!("{}", o + 32)),
                ) {
                    if let Some(slot) = as_const(s) {
                        // Mapping slot marker, resolved at load/store.
                        return func("__mapslot", vec![k.clone(), Rc::new(Expr::Const(slot))]);
                    }
                    if matches!(&**s, Expr::Func(n, _) if n == "__mapslot") {
                        return func("__mapslot", vec![k.clone(), s.clone()]);
                    }
                    return func(
                        "keccak256",
                        vec![func("abi.encode", vec![k.clone(), s.clone()])],
                    );
                }
            }
            if l % 32 == 0 && l <= 320 {
                let mut words = Vec::new();
                let mut ok = true;
                for i in 0..(l / 32) {
                    match st.mem.get(&format!("{}", o + 32 * i)) {
                        Some(w) => words.push(w.clone()),
                        None => {
                            ok = false;
                            break;
                        }
                    }
                }
                if ok && !words.is_empty() {
                    if words.len() == 1 {
                        return func("keccak256", vec![words[0].clone()]);
                    }
                    return func("keccak256", vec![func("abi.encode", words)]);
                }
            }
        }
        func("keccak256", vec![bin("+", off.clone(), len.clone())])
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
                    let key = if i == 0 {
                        mem_key(off)
                    } else {
                        mem_key(&bin("+", off.clone(), konst(32 * i)))
                    };
                    match st.mem.get(&key) {
                        Some(w) => words.push(w.clone()),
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
        if let (Some(o), Some(l)) = (as_const(off), as_const(len)) {
            let (o, l) = (o.as_limbs()[0], l.as_limbs()[0]);
            if l == 0 {
                return "revert()".to_string();
            }
            if let Some(word) = st.mem.get(&format!("{}", o)) {
                if let Some(sel) = selector_of(word) {
                    if sel == [0x08, 0xc3, 0x79, 0xa0] {
                        // Error(string)
                        if let Some(s) = decode_error_string(st, o) {
                            return format!("revert({s:?})");
                        }
                        return "revert(Error(string))".to_string();
                    }
                    if sel == [0x4e, 0x48, 0x7b, 0x71] {
                        if let Some(code) = st.mem.get(&format!("{}", o + 4)) {
                            return format!("revert(Panic({}))", render(code, 0));
                        }
                    }
                    let args = self.call_args(st, o, l);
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
        }
        "revert()".to_string()
    }

    fn call_args(&self, st: &State, base: u64, total_len: u64) -> Vec<String> {
        let mut args = Vec::new();
        let mut i = 0u64;
        while 4 + 32 * i < total_len && i < 16 {
            match st.mem.get(&format!("{}", base + 4 + 32 * i)) {
                Some(w) => args.push(render(w, 0)),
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
        let _ret_off = st.pop();
        let _ret_len = st.pop();
        let kind = match op {
            0xf1 => "call",
            0xf2 => "callcode",
            0xf4 => "delegatecall",
            _ => "staticcall",
        };
        let mut rendered = None;
        if is_const(&args_len, 0) {
            let value_part = if is_const(&value, 0) {
                String::new()
            } else {
                format!("{{value: {}}}", render(&value, 0))
            };
            rendered = Some(var(format!(
                "{}.{kind}{value_part}()",
                render(&to, 11)
            )));
        }
        if as_const(&args_off).is_none() {
            if let Some(l) = as_const(&args_len) {
                let l = l.as_limbs()[0];
                if l >= 4 {
                    if let Some(word) = st.mem.get(&mem_key(&args_off)) {
                        if let Some(sel) = selector_of(word) {
                            let mut args = Vec::new();
                            let mut i = 0u64;
                            while 4 + 32 * i < l && i < 16 {
                                let key = mem_key(&bin(
                                    "+",
                                    args_off.clone(),
                                    konst(4 + 32 * i),
                                ));
                                match st.mem.get(&key) {
                                    Some(w) => args.push(render(w, 0)),
                                    None => break,
                                }
                                i += 1;
                            }
                            let name = match dict::local_signature(sel) {
                                Some(sig) => {
                                    sig.split('(').next().unwrap_or(sig).to_string()
                                }
                                None => format!(
                                    "func_{:02x}{:02x}{:02x}{:02x}",
                                    sel[0], sel[1], sel[2], sel[3]
                                ),
                            };
                            let value_part = if is_const(&value, 0) {
                                String::new()
                            } else {
                                format!("{{value: {}}}", render(&value, 0))
                            };
                            rendered = Some(var(format!(
                                "{}.{kind}{value_part}.{name}({})",
                                render(&to, 11),
                                args.join(", ")
                            )));
                        }
                    }
                }
            }
        }
        if let (Some(o), Some(l)) = (as_const(&args_off), as_const(&args_len)) {
            let (o, l) = (o.as_limbs()[0], l.as_limbs()[0]);
            if l >= 4 {
                if let Some(word) = st.mem.get(&format!("{}", o)) {
                    if let Some(sel) = selector_of(word) {
                        let args = self.call_args(st, o, l);
                        let name = match dict::local_signature(sel) {
                            Some(sig) => sig.split('(').next().unwrap_or(sig).to_string(),
                            None => format!(
                                "func_{:02x}{:02x}{:02x}{:02x}",
                                sel[0], sel[1], sel[2], sel[3]
                            ),
                        };
                        let value_part = if is_const(&value, 0) {
                            String::new()
                        } else {
                            format!("{{value: {}}}", render(&value, 0))
                        };
                        rendered = Some(var(format!(
                            "{}.{kind}{value_part}.{name}({})",
                            render(&to, 11),
                            args.join(", ")
                        )));
                    }
                }
            }
        }
        rendered.unwrap_or_else(|| {
            func(
                format!("{}.{kind}", render(&to, 11)),
                vec![args_off, args_len],
            )
        })
    }

    fn slot_name(&mut self, slot: &E) -> String {
        let name = render_slot(slot, &self.fe.storage);
        let base = name
            .split(|c| c == '[' || c == '.')
            .next()
            .unwrap_or(&name)
            .to_string();
        self.used_storage.insert(base);
        name
    }

    fn store_target(&mut self, slot: &E, val: E) -> (String, E) {
        // Packed write: or(and(sload, keep_mask), shl(shift, field))
        if let Expr::Bin("|", a, b) = &*val {
            let field = extract_packed_write(a, b).or_else(|| extract_packed_write(b, a));
            if let Some((shift, value)) = field {
                let offset = (shift / 8) as u8;
                if let Some(c) = as_const(slot) {
                    let name = storage_name(c, offset, &self.fe.storage);
                    self.used_storage.insert(name.clone());
                    return (name, value);
                }
            }
        }
        (self.slot_name(slot), val)
    }
}

fn extract_packed_write(keep: &E, insert: &E) -> Option<(u64, E)> {
    // keep = and(sload, mask); insert = shl(shift, value) or value
    if let Expr::Bin("&", s, _) = &**keep {
        if matches!(&**s, Expr::SLoad(_)) {
            if let Expr::Bin("<<", value, shift) = &**insert {
                if let Some(sh) = as_const(shift) {
                    return Some((sh.as_limbs()[0], value.clone()));
                }
            }
            return Some((0, insert.clone()));
        }
    }
    None
}

pub fn render_slot(slot: &E, records: &[StorageRecord]) -> String {
    match &**slot {
        Expr::Const(c) => storage_name(*c, 0, records),
        Expr::Func(name, args) if name == "__mapslot" && args.len() == 2 => {
            let base = match as_const(&args[1]) {
                Some(c) => storage_name(c, 0, records),
                None => render_slot(&args[1], records),
            };
            format!("{base}[{}]", render(&args[0], 0))
        }
        Expr::Bin("+", a, b) => {
            if let Some(k) = as_const(b) {
                if k < U256::from(64) {
                    return format!("{}.m{}", render_slot(a, records), k.as_limbs()[0]);
                }
            }
            if let Some(k) = as_const(a) {
                if k < U256::from(64) {
                    return format!("{}.m{}", render_slot(b, records), k.as_limbs()[0]);
                }
            }
            format!("storage[{}]", render(slot, 0))
        }
        _ => format!("storage[{}]", render(slot, 0)),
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

fn decode_error_string(st: &State, base: u64) -> Option<String> {
    let len_word = st.mem.get(&format!("{}", base + 36))?;
    let len = as_const(len_word)?.as_limbs()[0] as usize;
    if len > 512 {
        return None;
    }
    let mut bytes = Vec::new();
    let mut i = 0;
    while bytes.len() < len {
        let word = st.mem.get(&format!("{}", base + 68 + 32 * i))?;
        let c = as_const(word)?;
        bytes.extend_from_slice(&c.to_be_bytes::<32>());
        i += 1;
    }
    bytes.truncate(len);
    String::from_utf8(bytes).ok()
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
        if let Expr::SLoad(name) = &**inner {
            if let Some(sh) = as_const(shift) {
                let offset = sh.as_limbs()[0] / 8;
                return var(format!("{name}_{offset}"));
            }
        }
    }
    if let Expr::SLoad(name) = &*x {
        // Low packed field read, unless the mask is a flag test.
        if m > U256::from(1) && m < (U256::from(1) << 248) {
            return var(format!("{name}_0"));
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
                    let merge = self.ipdom.get(&pc).copied().unwrap_or(EXIT);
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
                        self.text(indent, format!("if ({}) {{", render_cond(&negate(cond))));
                        self.structure(f, &inner_stop, loops, indent + 1);
                        self.text(indent, "}".to_string());
                    } else if f == merge && t != merge {
                        self.text(indent, format!("if ({}) {{", render_cond(cond)));
                        self.structure(t, &inner_stop, loops, indent + 1);
                        self.text(indent, "}".to_string());
                    } else if t != merge && f != merge {
                        self.text(indent, format!("if ({}) {{", render_cond(cond)));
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
                        self.text(indent, format!("return ({});", rendered.join(", ")));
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
                    self.text(indent, format!("while ({}) {{", render_cond(&cond)));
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
                        format!("while ({}) {{", render_cond(&negate(&cond))),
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
    if let Some(inner) = revert
        .strip_prefix("revert(")
        .and_then(|s| s.strip_suffix(')'))
    {
        if inner.is_empty() {
            return format!("require({});", render_cond(cond));
        }
        return format!("require({}, {});", render_cond(cond), inner);
    }
    format!("if (!({})) {revert};", render_cond(cond))
}

pub fn render_stmt(stmt: &Stmt) -> Vec<String> {
    match stmt {
        Stmt::Assign(name, e) => vec![format!("{name} = {};", render(e, 0))],
        Stmt::Expr(e) => vec![format!("{};", render(e, 0))],
        Stmt::SStore(name, e) => vec![format!("{name} = {};", render(e, 0))],
        Stmt::TStore(name, e) => vec![format!("tstore({name}, {});", render(e, 0))],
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
    }
}

fn rename_inputs(line: &str, params: usize) -> String {
    // in0 is the topmost input (last parameter); in{params} would be
    // the return address and should not appear in rendered text.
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
                if k < params {
                    out.push_str(&format!("param_{}", params - 1 - k));
                    i = j;
                    continue;
                }
            }
        }
        out.push(bytes[i] as char);
        i += 1;
    }
    out
}

/// Memory slot identity: constant offsets keep their decimal form
/// so word lookups by offset arithmetic find them.
fn mem_key(e: &E) -> String {
    match as_const(e) {
        Some(c) => format!("{}", c.as_limbs()[0]),
        None => expr::key(e),
    }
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
}
