# CFG-structuring decompiler pilot

Goal: clean pseudocode like the evmole.com decompiler, from a new
foundation: evmole crate frontend (selectors/CFG/storage dump),
stack-effect abstract interpretation once per basic block, region
structuring over dominators, internal function recovery. Not path
enumeration.

## Phase 0: survey (31 Dec 2026)
- Benchmark bytecode: ~/workspace/devm/examples/<bench>/bytecode.hex
  (wbnb, stbnb, morpho, ...). WeirdMachine:
  ~/workspace/foreign-benchmark/bytecode.hex.
- Comparison outputs: devm-rs examples (morpho 6915 lines, stbnb 6667,
  wbnb 179); evmole.com morpho 925 lines at
  ~/workspace/morpho-blind-test/output-a.sol.
- evmole crate 0.10.2 API confirmed from devm-evm adapter (read-only).

## Phase 1: pilot built (31 Dec 2026)
- New Rust workspace, evmole crate frontend only. Stack-effect
  abstract interpretation once per basic block with fixpoint merge
  and bounded widening, internal function recovery from the
  push-return-address pattern, region structuring over Cooper
  dominators/post-dominators (if/else, while, require-style revert
  branches, break/continue, small terminal tails inlined instead
  of goto). Storage/mapping/packed fields, events, external calls
  with offline dictionary names, tuple arguments, return/revert
  decoding from the memory model.
- Measured output (examples/*.sol), all selectors enumerated:
  morpho 1965 lines / 28 selectors / 49 internal / 20 goto
  (evmole.com 925, devm-rs 6915; liquidate 40 lines vs devm-rs
  1758); stbnb 2296 / 30 / 87 / 126 goto (devm-rs 6667);
  wbnb 189 / 11 / 11 / 2 goto (devm-rs 179);
  weirdmachine 1403 / 31 / 72 / 19 goto (evmole.com 872).
- Runtime: morpho about 0.4s. cargo test: 4 passed.
- Known gaps, measured in output: phi variables where merge states
  lose values (accrueInterest), abi-decode/revert helpers still
  shown as internal functions instead of inlined require/arg
  access, some dynamic jumps unresolved (marked in output),
  packed struct writes partially rendered, string returns not
  recovered. Foundation proven; cleanliness not yet evmole.com
  class. Next: value-preserving merge (phi assignments), helper
  inlining/classification, then blind test.
