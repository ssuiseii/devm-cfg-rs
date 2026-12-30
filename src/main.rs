//! Command line driver: bytecode hex file in, clean pseudocode out.

use std::process::ExitCode;

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let mut bytecode_file = None;
    let mut out_file = None;
    let mut iter = args.iter();
    while let Some(arg) = iter.next() {
        match arg.as_str() {
            "--bytecode-file" => bytecode_file = iter.next().cloned(),
            "--out" => out_file = iter.next().cloned(),
            other => {
                eprintln!("unknown argument {other}");
                eprintln!("usage: cfg-decompiler --bytecode-file <path> [--out <path>]");
                return ExitCode::FAILURE;
            }
        }
    }
    let Some(path) = bytecode_file else {
        eprintln!("usage: cfg-decompiler --bytecode-file <path> [--out <path>]");
        return ExitCode::FAILURE;
    };
    let raw = match std::fs::read(&path) {
        Ok(r) => r,
        Err(e) => {
            eprintln!("cannot read {path}: {e}");
            return ExitCode::FAILURE;
        }
    };
    let text = String::from_utf8_lossy(&raw);
    let trimmed = text.trim().strip_prefix("0x").unwrap_or(text.trim());
    let hex: String = trimmed.chars().filter(|c| !c.is_whitespace()).collect();
    let code: Vec<u8> = if !hex.is_empty()
        && hex.len() % 2 == 0
        && hex.chars().all(|c| c.is_ascii_hexdigit())
    {
        (0..hex.len())
            .step_by(2)
            .map(|i| u8::from_str_radix(&hex[i..i + 2], 16).unwrap_or(0))
            .collect()
    } else {
        raw
    };
    let mut decompiler = cfg_decompiler::Decompiler::new(&code);
    let output = decompiler.decompile();
    match out_file {
        Some(out) => {
            if let Err(e) = std::fs::write(&out, &output) {
                eprintln!("cannot write {out}: {e}");
                return ExitCode::FAILURE;
            }
            eprintln!("wrote {out}: {} lines", output.lines().count());
        }
        None => print!("{output}"),
    }
    ExitCode::SUCCESS
}
