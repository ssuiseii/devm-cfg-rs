//! Surface recovery over rendered pseudocode: names and shapes
//! that are provable from the output itself. Storage fields take
//! their name from a public getter that returns exactly that
//! slot, packed struct fields are reconstructed from slot and
//! offset access patterns, constants are named only when they
//! hash-match a known type string, and compiler plumbing guards
//! (calldata length, nonpayable check) are hidden the way source
//! level code never shows them. Anything not provable is left
//! exactly as rendered.

use std::collections::{BTreeMap, BTreeSet, HashMap};

use crate::dict;

/// Split output into function scopes: (header index, body range).
/// Lines outside functions belong to no scope.
fn function_scopes(lines: &[String]) -> Vec<(usize, usize, usize)> {
    let mut scopes = Vec::new();
    let mut i = 0;
    while i < lines.len() {
        if lines[i].starts_with("function ") && lines[i].ends_with('{') {
            let mut depth = 0i32;
            let mut j = i;
            while j < lines.len() {
                depth += lines[j].matches('{').count() as i32;
                depth -= lines[j].matches('}').count() as i32;
                j += 1;
                if depth == 0 {
                    break;
                }
            }
            scopes.push((i, i + 1, j - 1));
            i = j;
        } else {
            i += 1;
        }
    }
    scopes
}

fn word_replace(text: &str, from: &str, to: &str) -> String {
    let mut out = String::with_capacity(text.len());
    let bytes = text.as_bytes();
    let mut i = 0;
    while i < text.len() {
        if text[i..].starts_with(from)
            && (i == 0 || !(bytes[i - 1].is_ascii_alphanumeric() || bytes[i - 1] == b'_'))
            && (i + from.len() >= text.len()
                || !(bytes[i + from.len()].is_ascii_alphanumeric()
                    || bytes[i + from.len()] == b'_'))
        {
            out.push_str(to);
            i += from.len();
        } else {
            out.push(bytes[i] as char);
            i += 1;
        }
    }
    out
}

/// Storage names from public getters: a view function whose body
/// returns exactly one storage slot (or one mapping entry of it)
/// names that slot.
fn getter_names(lines: &[String]) -> BTreeMap<String, String> {
    let mut map: BTreeMap<String, String> = BTreeMap::new();
    let mut claimed: BTreeSet<String> = BTreeSet::new();
    // Storage declarations: base name and declared type.
    let mut decls: Vec<(String, String)> = Vec::new();
    for line in lines {
        let t = line.trim();
        if t.contains("; // slot ") {
            if let Some(base) = storage_base(t) {
                let ty = t[..t.find(&base).unwrap_or(0)].trim().to_string();
                decls.push((base, ty));
            }
        }
    }
    // Getter candidates whose returned slot could not be read
    // directly (the mapping slot hash was not recovered), kept
    // for type-based matching below.
    struct Candidate {
        name: String,
        args: Vec<String>,
        value_type: String,
    }
    let mut candidates: Vec<Candidate> = Vec::new();
    for (header, start, end) in function_scopes(lines) {
        let head = &lines[header];
        if head.contains(" internal") {
            continue;
        }
        let Some(open) = head.find('(') else { continue };
        let name = head["function ".len()..open].trim().to_string();
        if name.starts_with("func_") || name.is_empty() {
            continue;
        }
        let args: Vec<String> = {
            let close = head.rfind(')').unwrap_or(head.len());
            let inner = &head[open + 1..close];
            if inner.trim().is_empty() {
                Vec::new()
            } else {
                crate::split_types(&format!("f({inner})"))
                    .iter()
                    .map(|part| {
                        if part.starts_with('(') {
                            part.clone()
                        } else {
                            part.split_whitespace().next().unwrap_or(part).to_string()
                        }
                    })
                    .collect()
            }
        };
        let body: Vec<&String> = lines[start..end]
            .iter()
            .filter(|l| !l.trim().is_empty() && !l.trim().starts_with("//"))
            .collect();
        if body.len() > 12 {
            continue;
        }
        let mut slot: Option<String> = None;
        let mut unknown_return: Option<String> = None;
        let mut ok = true;
        for line in &body {
            let t = line.trim();
            if t.starts_with("require(!msg.value)")
                || t.starts_with("if (msg.data.length")
                || t == "revert();"
                || t == "} else {"
                || t == "}"
                || t.contains(" = keccak256(")
                || (t.contains(" = arg_") && t.ends_with(';'))
                || t.contains(" = mload(64);")
            {
                continue;
            }
            if let Some(ret) = t.strip_prefix("return ") {
                let ret = ret.trim_end_matches(';');
                if ret.starts_with('(') {
                    ok = false;
                    continue;
                }
                if let Some(base) = storage_base(ret) {
                    if slot.is_some() {
                        ok = false;
                    }
                    slot = Some(base);
                    continue;
                }
                if ret.contains("storage[") {
                    let value_type = if ret.starts_with("address(") {
                        "address"
                    } else if ret.contains("uint8(") && ret.ends_with("!= 0") {
                        "bool"
                    } else {
                        "uint256"
                    };
                    unknown_return = Some(value_type.to_string());
                    continue;
                }
            }
            ok = false;
        }
        if !ok {
            continue;
        }
        if let Some(base) = slot {
            if claimed.insert(base.clone()) {
                map.insert(base, format!("storage_{name}"));
            }
        } else if let Some(value_type) = unknown_return {
            candidates.push(Candidate {
                name,
                args,
                value_type,
            });
        }
    }
    // Type-based matching: a getter whose mapping slot hash was
    // not recovered still names the slot when exactly one
    // unclaimed declaration has mapping key types equal to the
    // getter arguments and the returned value type. A bytes32
    // argument matches a uint256 key declaration, which is how
    // the frontend reports hashed keys.
    for cand in candidates {
        let matches: Vec<&(String, String)> = decls
            .iter()
            .filter(|(base, ty)| {
                if claimed.contains(base) {
                    return false;
                }
                if cand.args.is_empty() {
                    return ty == &cand.value_type;
                }
                let mut keys: Vec<String> = Vec::new();
                let mut rest = ty.as_str();
                while let Some(pos) = rest.find("mapping(") {
                    let tail = &rest[pos + "mapping(".len()..];
                    if let Some(arrow) = tail.find("=>") {
                        keys.push(tail[..arrow].trim().to_string());
                    }
                    rest = tail;
                }
                if keys.len() != cand.args.len() {
                    return false;
                }
                let keys_ok = keys.iter().zip(&cand.args).all(|(k, a)| {
                    k == a || (k == "uint256" && a == "bytes32")
                });
                keys_ok && ty.contains(&format!("=> {}", cand.value_type))
            })
            .collect();
        if matches.len() == 1 {
            let base = matches[0].0.clone();
            claimed.insert(base.clone());
            map.insert(base, format!("storage_{}", cand.name));
        }
    }
    map
}

/// First `storage_N` base token in a rendered expression.
fn storage_base(text: &str) -> Option<String> {
    let pos = text.find("storage_")?;
    let tail = &text[pos + "storage_".len()..];
    let digits: String = tail.chars().take_while(|c| c.is_ascii_digit()).collect();
    if digits.is_empty() {
        return None;
    }
    Some(format!("storage_{digits}"))
}

/// Named constants: typehashes proven by hash, other repeated
/// 32-byte constants as const_<prefix>. Returns declaration lines
/// and rewrites occurrences.
fn recover_constants(lines: &mut Vec<String>) -> Vec<String> {
    let mut counts: BTreeMap<String, usize> = BTreeMap::new();
    let mut returned: BTreeSet<String> = BTreeSet::new();
    for line in lines.iter() {
        for c in hex_constants(line) {
            *counts.entry(c.clone()).or_insert(0) += 1;
            if line.trim().starts_with("return") {
                returned.insert(c);
            }
        }
    }
    let mut names: BTreeMap<String, String> = BTreeMap::new();
    let mut decls = Vec::new();
    for (value, count) in &counts {
        let hex = &value[2..];
        if hex.chars().all(|c| c == 'f')
            || hex.starts_with("ffffffff")
            || hex.ends_with("0000000000000000")
            || dict::local_event(hex).is_some()
        {
            continue;
        }
        // Printable ASCII left-aligned in the word is string
        // data, not a bytes32 constant.
        let bytes: Vec<u8> = (0..32)
            .filter_map(|i| u8::from_str_radix(&hex[i * 2..i * 2 + 2], 16).ok())
            .collect();
        let prefix = bytes
            .iter()
            .take_while(|b| (0x20..0x7f).contains(*b))
            .count();
        if prefix >= 4 && bytes[prefix..].iter().all(|b| *b == 0) {
            continue;
        }
        if let Some((name, text)) = dict::typehash_name(hex) {
            names.insert(value.clone(), name.to_string());
            decls.push(format!(
                "bytes32 constant {name} = keccak256({text:?}); // {value}"
            ));
        } else if *count >= 2 || returned.contains(value) {
            let name = format!("const_{}", &hex[..8]);
            names.insert(value.clone(), name.clone());
            decls.push(format!("bytes32 constant {name} = {value};"));
        }
    }
    if names.is_empty() {
        return decls;
    }
    for line in lines.iter_mut() {
        for (value, name) in &names {
            *line = line.replace(&format!("address({value})"), name);
            *line = word_replace(line, value, name);
        }
    }
    decls
}

fn hex_constants(line: &str) -> Vec<String> {
    let mut out = Vec::new();
    let bytes = line.as_bytes();
    let mut i = 0;
    while i + 66 <= line.len() {
        if &line[i..i + 2] == "0x"
            && line[i + 2..i + 66]
                .chars()
                .all(|c| c.is_ascii_hexdigit())
            && (i + 66 == line.len() || !bytes[i + 66].is_ascii_hexdigit())
        {
            out.push(line[i..i + 66].to_string());
            i += 66;
        } else {
            i += 1;
        }
    }
    out
}

// ------------------------------------------------------------------
// Storage struct recovery
// ------------------------------------------------------------------

#[derive(Default, Clone)]
struct Layout {
    max_word: usize,
    packed_words: BTreeSet<usize>,
    address_words: BTreeSet<usize>,
    depth: usize,
    bytes32_key: bool,
}

struct Access {
    start: usize,
    end: usize,
    base: String,
    brackets: String,
    word: Option<usize>,
    offset: Option<usize>,
}

/// Parse one storage access starting at `pos` (the `storage_`
/// token). Bracket groups are balanced.
fn parse_access(line: &str, pos: usize) -> Option<Access> {
    let tail = &line[pos..];
    if !tail.starts_with("storage_") {
        return None;
    }
    let mut i = "storage_".len();
    let digits_start = i;
    while i < tail.len() && tail.as_bytes()[i].is_ascii_digit() {
        i += 1;
    }
    if i == digits_start {
        return None;
    }
    let base = tail[..i].to_string();
    let brackets_start = i;
    while i < tail.len() && tail.as_bytes()[i] == b'[' {
        let mut depth = 0i32;
        while i < tail.len() {
            match tail.as_bytes()[i] {
                b'[' => depth += 1,
                b']' => {
                    depth -= 1;
                    if depth == 0 {
                        i += 1;
                        break;
                    }
                }
                _ => {}
            }
            i += 1;
        }
        if depth != 0 {
            return None;
        }
    }
    let brackets = tail[brackets_start..i].to_string();
    let mut word = None;
    let mut offset = None;
    if tail[i..].starts_with(".m") {
        let mut j = i + 2;
        let start = j;
        while j < tail.len() && tail.as_bytes()[j].is_ascii_digit() {
            j += 1;
        }
        if j > start {
            word = tail[start..j].parse().ok();
            i = j;
            if i < tail.len() && tail.as_bytes()[i] == b'_' {
                let mut k = i + 1;
                let ostart = k;
                while k < tail.len() && tail.as_bytes()[k].is_ascii_digit() {
                    k += 1;
                }
                if k > ostart {
                    offset = tail[ostart..k].parse().ok();
                    i = k;
                }
            }
        }
    }
    Some(Access {
        start: pos,
        end: pos + i,
        base,
        brackets,
        word,
        offset,
    })
}

fn accesses_in(line: &str) -> Vec<Access> {
    let mut out = Vec::new();
    let mut i = 0;
    while i < line.len() {
        if line[i..].starts_with("storage_")
            && (i == 0
                || !(line.as_bytes()[i - 1].is_ascii_alphanumeric()
                    || line.as_bytes()[i - 1] == b'_'))
        {
            if let Some(access) = parse_access(line, i) {
                i = access.end;
                out.push(access);
                continue;
            }
        }
        i += 1;
    }
    out
}

fn bracket_depth(brackets: &str) -> usize {
    let mut depth = 0;
    let mut cur = 0i32;
    for c in brackets.chars() {
        match c {
            '[' => {
                cur += 1;
                depth = depth.max(cur as usize);
            }
            ']' => cur -= 1,
            _ => {}
        }
    }
    // Sequential groups count as nested mapping levels.
    let groups = brackets.matches("][").count() + usize::from(!brackets.is_empty());
    depth.max(groups)
}

fn first_key(brackets: &str) -> Option<String> {
    if !brackets.starts_with('[') {
        return None;
    }
    let mut depth = 0i32;
    for (i, c) in brackets.char_indices() {
        match c {
            '[' => depth += 1,
            ']' => {
                depth -= 1;
                if depth == 0 {
                    return Some(brackets[1..i].to_string());
                }
            }
            _ => {}
        }
    }
    None
}

fn infer_layouts(lines: &[String]) -> BTreeMap<String, Layout> {
    // Variables assigned a keccak hash, per function scope, mark
    // bytes32 mapping keys.
    let mut keccak_vars: BTreeSet<String> = BTreeSet::new();
    for line in lines {
        let t = line.trim();
        if let Some((lhs, rhs)) = t.split_once(" = ") {
            if rhs.starts_with("keccak256(") && lhs.starts_with("var_") {
                keccak_vars.insert(lhs.to_string());
            }
        }
    }
    let mut layouts: BTreeMap<String, Layout> = BTreeMap::new();
    for line in lines {
        for access in accesses_in(line) {
            if access.brackets.is_empty() {
                continue;
            }
            let layout = layouts.entry(access.base.clone()).or_default();
            layout.depth = layout.depth.max(bracket_depth(&access.brackets));
            let word = access.word.unwrap_or(0);
            layout.max_word = layout.max_word.max(word);
            let after = &line[access.end..];
            let before = &line[..access.start];
            if after.starts_with(" >> 128")
                || before.ends_with("uint128(")
                || before.ends_with("uint128((")
                || after.contains("<< 128")
                || line.contains("| uint128(")
                || access.offset.is_some()
            {
                layout.packed_words.insert(word);
            }
            if before.ends_with("address(") {
                layout.address_words.insert(word);
            }
            if let Some(key) = first_key(&access.brackets) {
                if key.starts_with("keccak256(")
                    || keccak_vars.contains(key.trim())
                    || key.contains("arg_") && line.contains("bytes32")
                {
                    layout.bytes32_key = true;
                }
            }
        }
    }
    layouts.retain(|_, l| l.max_word >= 1 || !l.packed_words.is_empty());
    layouts
}

/// Rewrite one access with its struct field name, consuming a
/// packed-half shift or mask and a redundant cast around it.
fn rewrite_access_line(line: &str, layouts: &BTreeMap<String, Layout>) -> String {
    let mut out = String::with_capacity(line.len());
    let mut i = 0;
    while i < line.len() {
        if line[i..].starts_with("storage_") {
            if let Some(access) = parse_access(line, i) {
                if let Some(layout) = layouts.get(&access.base) {
                    if !access.brackets.is_empty() {
                        let word = access.word.unwrap_or(0);
                        let packed = layout.packed_words.contains(&word);
                        let mut end = access.end;
                        let mut offset = access.offset;
                        let after = &line[end..];
                        if offset.is_none() && after.starts_with(" >> 128") {
                            offset = Some(16);
                            end += " >> 128".len();
                        }
                        let field = if packed {
                            format!(".m{word}_{}", offset.unwrap_or(0))
                        } else {
                            format!(".m{word}")
                        };
                        let rendered =
                            format!("{}{}{}", access.base, access.brackets, field);
                        // Drop a redundant cast directly around the
                        // access: uint128(X.m1) reads the packed
                        // field itself now.
                        let cast = ["uint128((", "uint128(", "address("]
                            .iter()
                            .find(|c| out.ends_with(**c));
                        if let Some(cast) = cast {
                            let closes = if cast.ends_with("((") { "))" } else { ")" };
                            if line[end..].starts_with(closes) {
                                for _ in 0..cast.len() {
                                    out.pop();
                                }
                                out.push_str(&rendered);
                                i = end + closes.len();
                                continue;
                            }
                        }
                        out.push_str(&rendered);
                        i = end;
                        continue;
                    }
                }
                out.push_str(&line[access.start..access.end]);
                i = access.end;
                continue;
            }
        }
        out.push(line.as_bytes()[i] as char);
        i += 1;
    }
    out
}

/// Packed-field writes rendered as read-modify-write or-patterns
/// become plain field assignments.
fn rewrite_packed_write(line: &str, layouts: &BTreeMap<String, Layout>) -> String {
    let indent_len = line.len() - line.trim_start().len();
    let (indent, t) = line.split_at(indent_len);
    let Some((lhs, rhs)) = t.split_once(" = ") else {
        return line.to_string();
    };
    let Some(access) = parse_access(lhs, 0) else {
        return line.to_string();
    };
    if access.end != lhs.len() || access.brackets.is_empty() {
        return line.to_string();
    }
    let Some(layout) = layouts.get(&access.base) else {
        return line.to_string();
    };
    let word = access.word.unwrap_or(0);
    if !layout.packed_words.contains(&word) {
        return line.to_string();
    }
    let rhs = rhs.trim_end_matches(';');
    // A = A | uint128(v)
    if let Some(rest) = rhs.strip_prefix(lhs) {
        if let Some(value) = rest.trim().strip_prefix('|') {
            let value = value.trim();
            if value.starts_with("uint128(") && value.ends_with(')') {
                return format!(
                    "{indent}{lhs}.m{word}_0 = {value};",
                    lhs = format!("{}{}", access.base, access.brackets)
                );
            }
        }
    }
    // A = uint128(A) | uint128(v) << 128 & mask
    // A = v << 128 & mask | uint128(A)
    if rhs.contains("<< 128") && rhs.contains(lhs) {
        if let Some(pos) = rhs.find("uint128(") {
            let tail = &rhs[pos..];
            if !tail.starts_with(&format!("uint128({lhs})")) {
                if let Some(close) = tail.find(") << 128") {
                    let value = &tail[..close + 1];
                    return format!(
                        "{indent}{}{}.m{word}_16 = {value};",
                        access.base, access.brackets
                    );
                }
            }
        }
        if let Some(pos) = rhs.find(" << 128") {
            let value = rhs[..pos].trim().trim_start_matches('(');
            if !value.contains('|') && !value.contains(lhs) {
                return format!(
                    "{indent}{}{}.m{word}_16 = uint128({value});",
                    access.base, access.brackets
                );
            }
        }
    }
    line.to_string()
}

fn storage_declarations(
    lines: &[String],
    layouts: &BTreeMap<String, Layout>,
) -> Vec<String> {
    let mut out = Vec::new();
    for line in lines {
        let t = line.trim();
        // Declaration lines carry a slot comment.
        if !t.contains("; // slot ") {
            out.push(line.clone());
            continue;
        }
        let Some(base) = storage_base(t) else {
            out.push(line.clone());
            continue;
        };
        let Some(layout) = layouts.get(&base) else {
            out.push(line.clone());
            continue;
        };
        let slot_comment = t.split(';').nth(1).unwrap_or("").trim();
        let num = &base["storage_".len()..];
        out.push(format!("struct struct_{num} {{"));
        for word in 0..=layout.max_word {
            if layout.packed_words.contains(&word) {
                out.push(format!("    uint128 m{word}_0;"));
                out.push(format!("    uint128 m{word}_16;"));
            } else if layout.address_words.contains(&word) {
                out.push(format!("    address m{word};"));
            } else {
                out.push(format!("    uint256 m{word};"));
            }
        }
        out.push("}".to_string());
        // Key types from the frontend declaration, with a proven
        // bytes32 first key upgraded from uint256.
        let mut keys: Vec<String> = Vec::new();
        let mut rest = t;
        while let Some(pos) = rest.find("mapping(") {
            let tail = &rest[pos + "mapping(".len()..];
            if let Some(arrow) = tail.find("=>") {
                keys.push(tail[..arrow].trim().to_string());
            }
            rest = tail;
        }
        if keys.is_empty() {
            keys.push("uint256".to_string());
        }
        if layout.bytes32_key && keys[0] == "uint256" {
            keys[0] = "bytes32".to_string();
        }
        while keys.len() < layout.depth {
            keys.push("address".to_string());
        }
        let mut ty = format!("struct_{num}");
        for key in keys.iter().rev() {
            ty = format!("mapping({key} => {ty})");
        }
        out.push(format!("{ty} {base}; {slot_comment}"));
    }
    out
}

// ------------------------------------------------------------------
// Plumbing cleanup
// ------------------------------------------------------------------

/// Hide compiler entry guards: the nonpayable check and the
/// calldata-length if/else wrapper around the whole body.
fn unwrap_entry_guards(lines: Vec<String>) -> Vec<String> {
    let scopes = function_scopes(&lines);
    let mut drop: BTreeSet<usize> = BTreeSet::new();
    let mut dedent: BTreeSet<usize> = BTreeSet::new();
    for (header, start, end) in scopes {
        if lines[header].contains(" internal") {
            continue;
        }
        let mut i = start;
        if i < end && lines[i].trim() == "require(!msg.value);" {
            if !lines[header].contains("payable") {
                drop.insert(i);
            }
            i += 1;
        }
        // if (msg.data.length - 4 < N) { revert(); } else { ... }
        if i + 2 < end
            && lines[i].trim().starts_with("if (msg.data.length - 4 < ")
            && lines[i].trim().ends_with(") {")
            && lines[i + 1].trim() == "revert();"
            && lines[i + 2].trim() == "} else {"
        {
            // The else block must close at the function end.
            let mut depth = 1i32;
            let mut close = None;
            for j in i + 3..end {
                depth += lines[j].matches('{').count() as i32;
                depth -= lines[j].matches('}').count() as i32;
                if depth == 0 {
                    close = Some(j);
                    break;
                }
            }
            if let Some(close) = close {
                let trailing_comments = (close + 1..end)
                    .all(|j| lines[j].trim().starts_with("//"));
                if close == end - 1 || trailing_comments {
                    drop.insert(i);
                    drop.insert(i + 1);
                    drop.insert(i + 2);
                    drop.insert(close);
                    for j in i + 3..close {
                        dedent.insert(j);
                    }
                }
            }
        }
    }
    lines
        .into_iter()
        .enumerate()
        .filter(|(i, _)| !drop.contains(i))
        .map(|(i, line)| {
            if dedent.contains(&i) && line.starts_with("    ") {
                line[4..].to_string()
            } else {
                line
            }
        })
        .collect()
}

/// Assigned phi variables are ordinary variables once every
/// predecessor assigns them; rename those, keep unresolved phi
/// names as the honest marker they are.
fn rename_assigned_phi(lines: Vec<String>) -> Vec<String> {
    let scopes = function_scopes(&lines);
    let mut out = lines.clone();
    for (_, start, end) in scopes {
        let mut assigned: BTreeSet<String> = BTreeSet::new();
        let mut max_var = 0usize;
        for line in &lines[start..end] {
            let t = line.trim();
            if let Some((lhs, _)) = t.split_once(" = ") {
                if lhs.starts_with("phi_") {
                    assigned.insert(lhs.to_string());
                }
            }
            let mut rest = line.as_str();
            while let Some(pos) = rest.find("var_") {
                let tail = &rest[pos + 4..];
                let digits: String =
                    tail.chars().take_while(|c| c.is_ascii_digit()).collect();
                if let Ok(n) = digits.parse::<usize>() {
                    max_var = max_var.max(n + 1);
                }
                rest = &tail[digits.len().max(1)..];
            }
        }
        if assigned.is_empty() {
            continue;
        }
        let mut rename: HashMap<String, String> = HashMap::new();
        for phi in &assigned {
            rename.insert(phi.clone(), format!("var_{max_var}"));
            max_var += 1;
        }
        for line in out[start..end].iter_mut() {
            for (from, to) in &rename {
                *line = word_replace(line, from, to);
            }
        }
    }
    out
}

/// Goto to the immediately following label, and labels nobody
/// jumps to, are structuring leftovers.
fn cleanup_goto_label(lines: Vec<String>) -> Vec<String> {
    let mut lines = lines;
    loop {
        let mut changed = false;
        // } else { goto label; } label:  ->  } label removed
        let mut i = 0;
        while i + 3 < lines.len() {
            if lines[i].trim() == "} else {"
                && lines[i + 1].trim().starts_with("goto label_")
                && lines[i + 2].trim() == "}"
            {
                let label = lines[i + 1]
                    .trim()
                    .trim_start_matches("goto ")
                    .trim_end_matches(';')
                    .to_string();
                if lines[i + 3].trim() == format!("{label}:") {
                    lines[i] = lines[i].replace("} else {", "}");
                    lines.drain(i + 1..=i + 3);
                    changed = true;
                    continue;
                }
            }
            if lines[i].trim().starts_with("goto label_") {
                let label = lines[i]
                    .trim()
                    .trim_start_matches("goto ")
                    .trim_end_matches(';')
                    .to_string();
                if lines[i + 1].trim() == format!("{label}:") {
                    lines.drain(i..=i + 1);
                    changed = true;
                    continue;
                }
            }
            i += 1;
        }
        // Unreferenced labels.
        let referenced: BTreeSet<String> = lines
            .iter()
            .filter_map(|l| {
                let t = l.trim();
                t.strip_prefix("goto label_")
                    .map(|s| format!("label_{}", s.trim_end_matches(';')))
            })
            .collect();
        let before = lines.len();
        lines.retain(|l| {
            let t = l.trim();
            !(t.starts_with("label_")
                && t.ends_with(':')
                && !referenced.contains(t.trim_end_matches(':')))
        });
        if lines.len() != before {
            changed = true;
        }
        if !changed {
            return lines;
        }
    }
}

/// Dead free-memory-pointer assignments and decode-pointer
/// assignments whose pointer is never read again.
fn drop_dead_alloc(lines: Vec<String>) -> Vec<String> {
    let scopes = function_scopes(&lines);
    let mut drop: BTreeSet<usize> = BTreeSet::new();
    for (_, start, end) in scopes {
        for i in start..end {
            let t = lines[i].trim();
            let Some((lhs, rhs)) = t.split_once(" = ") else {
                continue;
            };
            if (rhs != "mload(64);" && rhs != "free_mem;") || !lhs.starts_with("var_") {
                continue;
            }
            let uses = lines[start..end]
                .iter()
                .enumerate()
                .filter(|(j, l)| {
                    start + *j != i
                        && !l.trim().starts_with("//")
                        && word_replace(l, lhs, "\0") != **l
                })
                .count();
            if uses == 0 {
                drop.insert(i);
                // Its decode comment directly below goes too.
                if i + 1 < end
                    && lines[i + 1].trim().starts_with(&format!("// {lhs} is the abi-decoded"))
                {
                    drop.insert(i + 1);
                }
            }
        }
    }
    lines
        .into_iter()
        .enumerate()
        .filter(|(i, _)| !drop.contains(i))
        .map(|(_, l)| l)
        .collect()
}

/// A log whose topic hash names a known event renders as emit,
/// with unrecovered data marked.
fn recover_logs(lines: Vec<String>) -> Vec<String> {
    lines
        .into_iter()
        .map(|line| {
            let t = line.trim();
            if !t.starts_with("log(topics: [") {
                return line;
            }
            for c in hex_constants(&line) {
                if let Some(sig) = dict::local_event(&c[2..]) {
                    let name = sig.split('(').next().unwrap_or(sig);
                    let indent = &line[..line.len() - t.len()];
                    return format!(
                        "{indent}emit {name}(...); // event data not recovered"
                    );
                }
            }
            line
        })
        .collect()
}


/// A variable assigned a proven mapping-slot hash names that
/// mapping entry everywhere it is used as a slot: storage[var]
/// becomes storage_N[key]. Assignments are tracked per function
/// scope in program order; a reassignment to anything else
/// drops the binding.
fn canonicalize_storage_access(lines: Vec<String>) -> Vec<String> {
    let mut lines = lines;
    for (header, start, end) in function_scopes(&lines.clone()) {
        let _ = header;
        let mut bindings: BTreeMap<String, String> = BTreeMap::new();
        for i in start..end {
            let line = lines[i].clone();
            let trimmed = line.trim().trim_end_matches(';');
            if let Some((lhs, rhs)) = trimmed.split_once(" = ") {
                let lhs = lhs.trim();
                if lhs.starts_with("var_") {
                    match parse_map_hash(rhs.trim()) {
                        Some(access) => {
                            bindings.insert(lhs.to_string(), access);
                        }
                        None => {
                            bindings.remove(lhs);
                        }
                    }
                }
            }
            let mut out = line;
            for (var, access) in &bindings {
                out = out.replace(&format!("storage[{var}]"), access);
            }
            lines[i] = out;
        }
    }
    lines
}

/// keccak256(abi.encode(key, SLOT)) with a small constant slot is
/// the mapping entry storage_SLOT[key].
fn parse_map_hash(rhs: &str) -> Option<String> {
    let inner = rhs
        .strip_prefix("keccak256(abi.encode(")?
        .strip_suffix("))")?;
    let (key, slot) = inner.rsplit_once(", ")?;
    let slot: u64 = slot.trim().parse().ok()?;
    if slot > 1024 {
        return None;
    }
    Some(format!("storage_{slot}[{}]", key.trim()))
}

/// Honesty marks that survive every recovery pass: elided call
/// arguments say so, and the allocator pointer inside a guard
/// is an unproven value, not a condition.
fn honesty_marks(lines: Vec<String>) -> Vec<String> {
    lines
        .into_iter()
        .map(|line| {
            let mut out = line;
            if out.contains("...)") && !out.contains("not recovered") {
                out.push_str(" // args not recovered");
            }
            if out.contains("storage[") && !out.contains("slot not recovered") {
                out.push_str(" // slot not recovered");
            }
            let trimmed = out.trim_start().to_string();
            if trimmed.starts_with("require(") && out.contains("free_mem") {
                out = out.replace("free_mem", "unknown");
            }
            out
        })
        .collect()
}


/// The same unrecovered hash slice computed repeatedly in one
/// function is one value: later assignments reuse the first
/// variable instead of minting unrelated ones.
fn cse_hash_slices(lines: Vec<String>) -> Vec<String> {
    let mut lines = lines;
    for (_, start, end) in function_scopes(&lines.clone()) {
        let mut seen: BTreeMap<String, String> = BTreeMap::new();
        for i in start..end {
            let line = lines[i].clone();
            let trimmed = line.trim().trim_end_matches(';');
            if let Some((lhs, rhs)) = trimmed.split_once(" = ") {
                let lhs = lhs.trim();
                let rhs = rhs.trim();
                if lhs.starts_with("var_") && rhs.starts_with("keccak256(mem[") {
                    match seen.get(rhs) {
                        Some(first) => {
                            let indent = &line[..line.len() - line.trim_start().len()];
                            lines[i] = format!("{indent}{lhs} = {first};");
                        }
                        None => {
                            seen.insert(rhs.to_string(), lhs.to_string());
                        }
                    }
                }
            }
        }
    }
    lines
}

pub fn recover_surface(text: &str) -> String {
    let mut lines: Vec<String> = text.lines().map(|l| l.to_string()).collect();
    // Getter-derived storage names.
    let getters = getter_names(&lines);
    for line in lines.iter_mut() {
        for (from, to) in &getters {
            *line = word_replace(line, from, to);
        }
    }
    lines = recover_logs(lines);
    // Constants, declared before storage.
    let const_decls = recover_constants(&mut lines);
    // Storage struct layout from access patterns.
    let layouts = infer_layouts(&lines);
    if !layouts.is_empty() {
        lines = lines
            .iter()
            .map(|l| rewrite_packed_write(l, &layouts))
            .collect();
        lines = lines
            .iter()
            .map(|l| rewrite_access_line(l, &layouts))
            .collect();
        lines = storage_declarations(&lines, &layouts);
    }
    if !const_decls.is_empty() {
        if let Some(pos) = lines.iter().position(|l| l == "// storage:") {
            let mut block = vec!["// constants:".to_string()];
            block.extend(const_decls);
            block.push(String::new());
            lines.splice(pos..pos, block);
        }
    }
    lines = cse_hash_slices(lines);
    lines = canonicalize_storage_access(lines);
    lines = unwrap_entry_guards(lines);
    lines = honesty_marks(lines);
    lines = drop_dead_alloc(lines);
    lines = cleanup_goto_label(lines);
    lines = rename_assigned_phi(lines);
    // require((cond)); -> require(cond);
    for line in lines.iter_mut() {
        let t = line.trim();
        if t.starts_with("require((") && t.ends_with("));") {
            let indent = line[..line.len() - t.len()].to_string();
            *line = format!("{indent}require({});", &t["require((".len()..t.len() - 3]);
        }
    }
    let mut out = lines.join("\n");
    out.push('\n');
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn getter_names_and_struct_recovery() {
        let text = "\
// decompiled

// storage:
address storage_0; // slot 0, offset 0
mapping(uint256 => uint128) storage_3; // slot 3, offset 0

function owner() view // selector 0x8da5cb5b {
    require(!msg.value);
    return address(storage_0);
}

function accrue(bytes32 arg_0) // selector 0x00000001 {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = keccak256(abi.encode(arg_0));
        require((uint128(storage_3[var_0].m2) != 0));
        var_1 = storage_3[var_0].m2 >> 128;
        storage_3[var_0].m1 = storage_3[var_0].m1 | uint128(var_1);
        phi_10_0 = 1;
        var_2 = phi_10_0 + phi_20_1;
    }
}
";
        let out = recover_surface(text);
        assert!(out.contains("address storage_owner;"), "{out}");
        assert!(out.contains("return address(storage_owner);"), "{out}");
        assert!(out.contains("struct struct_3 {"), "{out}");
        assert!(out.contains("uint128 m2_0;"), "{out}");
        assert!(out.contains("uint128 m2_16;"), "{out}");
        assert!(out.contains("mapping(bytes32 => struct_3) storage_3;"), "{out}");
        assert!(out.contains("require(storage_3[var_0].m2_0 != 0);"), "{out}");
        assert!(out.contains("var_1 = storage_3[var_0].m2_16;"), "{out}");
        assert!(out.contains("storage_3[var_0].m1_0 = uint128(var_1);"), "{out}");
        // Entry guards hidden, assigned phi renamed, unresolved kept.
        assert!(!out.contains("msg.data.length"), "{out}");
        assert!(!out.contains("require(!msg.value)"), "{out}");
        assert!(!out.contains("phi_10_0"), "{out}");
        assert!(out.contains("phi_20_1"), "{out}");
    }

    #[test]
    fn constants_named_only_when_proven() {
        let hash = format!(
            "{:x}",
            alloy_primitives::keccak256(
                "Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)"
                    .as_bytes()
            )
        );
        let text = format!(
            "// decompiled\n\n// storage:\nuint256 storage_0; // slot 0, offset 0\n\nfunction f() // selector 0x00000001 {{\n    return 0x{hash};\n}}\n"
        );
        let out = recover_surface(&text);
        assert!(out.contains("PERMIT_TYPEHASH = keccak256("), "{out}");
        assert!(out.contains("return PERMIT_TYPEHASH;"), "{out}");
    }
}
