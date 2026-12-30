# cfg-decompiler

Clean-output EVM decompiler pilot built on control-flow
structuring: evmole crate frontend (selectors, CFG, storage dump),
stack-effect abstract interpretation once per basic block, internal
function recovery, and region structuring over dominators and
post-dominators. No path enumeration.

Usage:

    cargo build --release
    ./target/release/cfg-decompiler --bytecode-file <hex> --out <file.sol>

Example outputs for wbnb, morpho, stbnb and WeirdMachine are in
examples/. Progress and measured gaps are in PROGRESS.md.
