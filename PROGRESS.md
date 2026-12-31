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

## Phase 2: phi assignments + helper inlining (31 Dec 2026)
- Baseline measured from pilot output: unresolved phi variables
  (used, never assigned) morpho 141, stbnb 229, wbnb 7,
  weirdmachine 285. Internal definitions morpho 49, stbnb 87,
  wbnb 11, weirdmachine 72; goto 20/126/2/19.
- Helper shape survey: most internal functions are linear
  require+return (checked arithmetic, casts, calldata word
  reads), a few no-op allocators, revert guards, and abi-decode
  pointer helpers. Plan: explicit phi assignment on every
  predecessor edge for used phi variables; semantic helper
  classification (no-op, revert guard, linear pure/checked,
  abi-decode pointer) inlined at call sites, doubtful helpers
  left as internal functions; unreferenced internal definitions
  dropped from output.
- Phi phase interim: explicit predecessor-edge assignments,
  spurious fixpoint phis substituted away, dead phi assignments
  eliminated, unresolved origins noted in output. A jump to the
  dispatcher entry (destination lost in a merge) is now marked
  unresolved instead of analyzing the dispatcher as a 741-line
  internal function: morpho 1965 -> 1340 lines before helper
  inlining, phi used 141 -> 63, unresolved 22.
- Helper inlining: semantic classification (no-op allocator,
  revert guard -> require, straight-line pure/checked arithmetic
  with panic guards implied by the operator, abi-decode tuple
  pointer with reads through it rendered as argument words).
  Doubtful helpers stay internal functions; definitions left
  unreferenced after inlining are dropped. Checked-arithmetic
  and cast helpers now read as operators at the call site, and
  accrueInterest reads arg_0.3 directly instead of through a
  decoded memory pointer.
- Phase 2 measured (before -> after): morpho 1965 -> 1138 lines,
  internal 49 -> 22, goto 20 -> 15, unresolved phi 141 -> 33;
  stbnb 2296 -> 2699, internal 87 -> 50, goto 126, unresolved
  phi 229 -> 155; wbnb 189 -> 187, internal 11 -> 7, unresolved
  phi 7 -> 2; weirdmachine 1403 -> 1657, internal 72 -> 40,
  goto 19, unresolved phi 285 -> 290. All selectors still
  enumerated (28/30/11/31). liquidate 47 lines. cargo test:
  6 passed.
- Remaining blockers, measured: unresolved phi origins remain
  where the assigning predecessor block is not structured or the
  value arrives through another phi; stbnb/weirdmachine line
  counts rose because explicit phi assignments and inlined
  helper bodies cost more lines than the internal definitions
  they replaced; some abi-encode helpers still inline as bare
  mload(64) pointers; dynamic jump in liquidate still
  unresolved. Blind test readiness: morpho output is now in the
  evmole.com line-count order (1138 vs 925) with argument words
  and operators readable, but unresolved phi origins in
  accrueInterest arithmetic remain a comprehension risk.

## Phase 3: surface recovery (31 Dec 2026)
- Baseline (lines / function defs / goto-label lines /
  mload-mstore lines / phi lines / internal lines /
  unresolved phi tokens): morpho 1138/50/21/104/202/86/49
  (evmole.com 925/28/0/1/0/0/0), stbnb 2699/80/174/136/686/
  267/156, wbnb 187/18/4/16/25/15/2, weirdmachine
  1657/71/34/57/641/208/290.
- Work: storage struct recovery from slot/offset access
  patterns, abi encode/decode recovery from memory patterns,
  revert strings, verified constants and getter-derived
  storage names, remaining phi/goto/internal plumbing.
  Blind test explicitly deferred by the owner.
- Memory model: canonical base-plus-offset memory keys,
  union merge with conflicts dropped, calldata/returndata
  copies keep words known, symbolic-base call/revert/keccak
  lookup, hashing a decoded tuple pointer renders
  keccak256(abi.encode(arg words)), call result word reads
  render abi.decode(returndata, (uint256)).
- Helper classification extended: checked arithmetic with
  panic branches inlines as the plain operator (operand
  copies below the return address substituted), dynamic
  bytes decode inlines as its return tuple. Interim:
  morpho 1125 lines / 48 functions, stbnb 2726/77,
  wbnb 187/18, weirdmachine 1622/69.
- Surface recovery module: getter-derived storage names
  (exact slot return, then unique type matching for mapping
  getters whose slot hash was not recovered), constants named
  only on proven typehash match or repeated/returned 32-byte
  values, storage struct reconstruction from slot/offset
  access patterns with bytes32 key upgrade and packed-field
  write rewriting, entry-guard unwrapping, dead allocator
  assignment removal, known-event log recovery, goto/label
  cleanup, assigned phi renamed to ordinary variables.
  Free-memory pointer renders as free_mem. Pure-branch and
  decode-guard helpers inline as conditional/plain values.
  Interim: morpho 951 lines / 45 functions / mload 17 /
  phi 64 / internal 67, stbnb 2662/75/71/276/239,
  wbnb 177/18/8/4/15, weirdmachine 1580/68/17/370/195.
- Phase 3 measured (before -> after; lines / functions /
  goto-label / mload-mstore / phi / internal / unresolved
  phi): morpho 1138/50/21/104/202/86/32 -> 951/45/21/17/
  64/67/32 (evmole.com 925/28/0/1/0/0/0); stbnb
  2699/80/174/136/686/267/215 -> 2664/75/174/71/276/239/
  215; wbnb 187/18/4/16/25/15/2 -> 177/18/4/8/4/15/2;
  weirdmachine 1657/71/34/57/641/208/290 ->
  1580/68/34/17/370/195/290. All selectors enumerated
  (28/30/11/31). cargo test: 8 passed.
- Remaining blockers, measured: unresolved phi origins in
  arithmetic paths (morpho 32) where merge stack slots lose
  their origin; goto/label pairs where the merge block was
  emitted inside one branch; internal helpers whose input
  slots do not map onto call arguments; external call
  argument encoding through memory that the model cannot
  yet prove (rendered as a raw call over free_mem);
  mapping slot hashes rendered keccak256(inK + 64) where
  the key/slot words were written on a path the memory
  model lost. Blind test deferred by the owner, not run.

## Phase 4: unresolved phi, call encoding, goto/internal (31 Dec 2026)
- Baseline (lines / functions / goto-label / mload-mstore / phi /
  internal / unresolved phi): morpho 951/45/21/17/64/67/32
  (evmole.com 925/28/0/1/0/0/0), stbnb 2664/75/174/71/276/239/
  215, wbnb 177/18/4/8/4/15/2, weirdmachine 1580/68/34/17/370/
  195/290. Blind test remains deferred by the owner.
- Work: unresolved phi origins in arithmetic paths, external
  call argument encoding recovery, merge-block goto/label
  structuring and unmapped internal helper inputs.
- Interim phi work: block refresh with final entry state, phi
  substitution inside rendered template text, spurious phi
  substitution to a fixpoint. Morpho 951 -> 915 lines, phi
  unresolved 32 -> 16; stbnb 2664 -> 2802 lines, unresolved
  215 -> 172; weirdmachine unresolved 290 -> 276.
- Call encoding: free_mem canonicalized with the mload(64)
  allocation base in the memory model, named calls render when
  the selector word and verified signature prove the shape even
  with a symbolic argument length, argument words accepted in
  packed or aligned layout when proven, unproven argument words
  marked with an ellipsis, stale string words rejected as
  arguments, symbolic value slots not shown as proven ether.
  Morpho raw encoded calls 9 -> 2; borrowRate and callback
  calls render by name with proven argument words marked
  partial where the encode writes were lost.
- Goto structuring: when the immediate post-dominator is the
  region exit, the first block reachable from both branch
  sides becomes the merge, so the shared tail is emitted after
  the branch instead of inside one side. stbnb goto/label
  174 -> 85, weirdmachine 34 -> 31, morpho unchanged at 21.
- Phase 4 measured (before -> after; lines / functions /
  goto-label / mload-mstore / phi / internal / unresolved
  phi): morpho 951/45/21/17/64/67/32 -> 943/45/21/22/32/67/16
  (evmole.com 925/28/0/1/0/0/0); stbnb 2664/75/174/71/276/
  239/215 -> 2720/75/85/71/238/239/172; wbnb unchanged
  177/18/4/8/4/15/2; weirdmachine 1580/68/34/17/370/195/290
  -> 1589/68/31/17/369/195/276. All selectors enumerated
  (28/30/11/31). cargo test: 9 passed.
- Remaining blockers, measured: unresolved phi origins
  (morpho 16, stbnb 172, weirdmachine 276) where predecessor
  assignments sit in blocks structuring does not emit or the
  value arrives through another phi; morpho goto/label 21
  where the merge block is inside one branch under a farther
  post-dominator; encoded call argument words written on
  paths the memory model lost, rendered partial with an
  ellipsis; internal helper input slots that do not map onto
  call arguments. Blind test deferred by the owner, not run.

## Phase 5: operand mapping, storage canonicalization, honesty gate (31 Dec 2026)
- Specification: BLIND-MORPHO.md (blind 5/10 vs evmole.com 8/10)
  and COMPARISON-MORPHO.md priorities 1-3. Reconstruction of the
  original program is the goal; blind score is only the measure.
- Baseline measured: morpho 943 lines, inN 104, keccak256 81,
  storage_ 54, phi unresolved 16, goto/label 21; stbnb 2720,
  inN 70; wbnb 177, inN 0; weirdmachine 1589, inN 17.
- Root cause found: public regions seeded with an empty stack,
  but dispatcher residue (Morpho: zero word under the selector)
  is read by bodies as storage slot 0, so pops fabricated inN.
  Fix: simulate the dispatcher prefix with the selector known
  and seed the entry stack; unprovable shapes seed empty.
  Morpho inN 104 -> 26, lines 943 -> 920, setOwner/owner now
  read storage_owner. Internal below-return operands are now
  passed explicitly at call sites and bound to declared
  parameters; unbindable slots render unknown. Public inN
  renders unknown with an unstructured note. Result: inN 0 in
  all four benchmarks. Top-aligned stack merge was tried and
  reverted: semantically purer but Morpho lines 920 -> 948 and
  phi grew, so bottom alignment stays until merge heights are
  modeled properly.
- Storage/honesty: proven mapping hashes render storage_N[key]
  wherever the slot value flows; hash assignments bind storage
  accesses in surface recovery; repeated unrecovered hash
  slices are CSEd; unrecovered slices render
  keccak256(mem[off..off+len]) marked, never keccak256(off+len);
  raw storage[...] lines carry a slot-not-recovered mark;
  small-constant address casts and unproven call targets render
  unknown; elided call args carry an args-not-recovered mark;
  free_mem inside a guard renders unknown. Morpho keccak256
  81 -> 34, storage_ 47 -> 99, lines 921.
- Heimdall reference (MIT, read-only study, no code copied):
  adopted ideas, implemented generically here: typed storage
  path identity instead of raw slot text (proven mapping hashes
  render storage_N[key] everywhere), keccak preimage capture at
  hash time with later access resolution through variable
  bindings, getter-based storage naming applied to body accesses
  not just declarations, CSE of repeated hash computations,
  decimal scale constants rendered 1e18-style. Rejected for this
  architecture: per-selector symbolic execution with branch/trace
  maps as the primary engine (that is path enumeration, the
  foundation this pilot replaced; it would reintroduce shared-
  tail duplication), and text-level postprocessing as the main
  recovery layer (their postprocessors run over a typed IR;
  our surface text passes stay a thin naming/marking layer, with
  identity fixed in the expression layer instead).
- Phase 5 measured (before -> after; lines / inN / keccak256 /
  storage_ / phi / goto-label): morpho 943/104/81/47/48/21 ->
  921/0/34/99/52/21; stbnb 2720/70/13/266/367/85 ->
  2721/0/13/288/367/85; wbnb 177/0/2/39/4/4 unchanged;
  weirdmachine 1589/17/26/118/579/31 -> 1589/0/26/126/579/31.
  All selectors enumerated (28/30/11/31). cargo test 11 passed.
  Remaining blockers: liquidate body still degenerates at the
  unresolved dynamic jump (internal health-check region not
  structured), phi unresolved in interest arithmetic, raw
  storage[...] accesses marked slot-not-recovered where the
  struct base arrives as a parameter, elided call arguments
  marked args-not-recovered. Blind retest is now meaningful:
  inN is zero and unproven values are marked, so the score
  measures reconstruction, not operand leakage.

## Phase 6: typed IR and storage paths (31 Dec 2026)
- Scope: generic decompiler for any contract; every benchmark
  below is one sample, and a fifth contract not used while
  developing this phase is measured alongside. No benchmark
  name, address or selector in the new code.
- Typed expression layer: StoragePath (root slot, mapping
  entry, struct field, packed field, raw unrecovered slot),
  storage and transient loads carrying a path, hash nodes
  carrying either a proven preimage or the marked memory
  slice, and an explicit unknown node replacing the unknown
  variable name on every path this phase touches. Stores carry
  a path instead of rendered text. Substitution, structural
  identity and rendering all walk the typed nodes, including
  mapping keys and hash preimages.
- Hash capture is all or nothing at hash time: a proven word
  length with every preimage word known in the memory model
  captures the preimage; any missing word yields the marked
  slice, never a partial preimage. A two-word preimage whose
  second word is a proven slot value is a mapping entry,
  recursively for nested mappings and for a mapping field
  inside a struct; a small constant offset from a slot value
  is a struct field, with offsets accumulating.
- Paths flow: a hash proven to be a mapping slot binds its
  assigned variable to that path in the abstract state, merged
  by intersection so a path only flows where every predecessor
  proved it. The same path arriving at a merge under different
  variable names joins to that path; a different path stays a
  merge value. After merge assignments are materialized, a
  region pass resolves accesses through assignment and merge
  variables bound to one proven path, and leaves conflicting
  assignments raw and marked. Packed reads and read-modify-
  write packed writes decompose to packed fields over any
  proven parent path, not only plain slots.
- Moved from rendered-text recovery to the typed layer, with
  the text passes deleted: storage access canonicalization
  (now path binding and resolution), repeated hash slice
  reuse (now hash reuse in the abstract state, merged by
  intersection so reuse only happens where the defining
  assignment dominates), and honesty marks (raw slot, elided
  call arguments, allocator pointer in a guard), now applied
  where statements and conditions render. A raw path also no
  longer invents a storage declaration.
- Temporaries: pure single-assignment variables read nowhere
  are dropped, and pure variables read once in their own block
  are inlined at the read when nothing between can change the
  value. Effectful assignments are never touched; a test
  counts effects before and after. This is the first slice of
  the side-effect-only statement step, not the whole of it:
  multi-use and cross-block temporaries still render as
  assignments.
- Still text-level, with reasons: getter-derived storage
  names and constant naming need the whole contract and its
  declarations, while the typed layer is per region; struct
  layout inference and declaration synthesis aggregate access
  patterns contract-wide over declarations that are still
  emitted as text (packed write decomposition itself moved;
  the layout-known rewrite remains for patterns the typed
  layer cannot prove alone); entry-guard unwrapping, goto and
  label cleanup and assigned-merge renaming operate on
  structured shape, and the structurer still emits text lines
  rather than a structured statement tree; dead allocator
  assignments are paired with their decode comment, which the
  typed dead-temporary pass deliberately does not orphan;
  known-event log recovery remains for rendered log lines
  whose topic the typed log statement did not already emit.
- Measured before -> after (lines / unknown / phi / goto-label
  / mload-mstore / raw storage / keccak / named+raw calls /
  selectors / require with message of total / emit), same
  counting script both sides:
  morpho 921/36/52/27/19/50/34/12+2/28/0 of 63/16 ->
  875/35/47/27/17/49/33/12+2/28/0 of 63/16;
  stbnb 2721/185/367/121/83/37/13/27+2/30/7 of 165/11 ->
  2686/184/310/121/79/15/15/27+2/30/7 of 165/11;
  wbnb 177/0/4/6/10/0/2/0+0/11/0 of 4/5 ->
  174/0/4/6/10/0/0/0+0/11/0 of 4/5;
  weirdmachine 1589/21/579/48/23/54/26/1+0/31/1 of 31/0 ->
  1528/21/519/48/23/53/24/1+0/31/1 of 31/0;
  pancake-router (new foreign sample) 987/4/205/24/141/0/2/
  37+3/24/17 of 256/0 -> 985/4/205/24/141/0/1/37+3/24/17 of
  256/0. Call, emit and selector counts do not drop anywhere;
  storage write statement counts are unchanged in all five
  (31/69/8/36/0 by direct count). The keccak count rises by
  two in one sample because a slot value consumed as a plain
  value now renders its exact hash computation instead of
  masquerading as the stored value; raw storage accesses fall
  by twenty-two there in exchange.
- Examples: a packed boolean write over a nested mapping
  entry changed from a whole-word or-pattern to a packed
  field assignment; a struct mapping field whose slot hash
  was previously lost through assignments now renders as the
  nested entry with its field, in place of a raw access with
  a not-recovered mark.
- cargo test: 15 passed, including new tests for path join
  through a merge and merge assignments, all-or-nothing
  preimage capture with nested mapping recursion, and
  temporary elimination preserving effect counts.
- Remaining blockers: slot values passed as internal call
  arguments lose their path at the region boundary and render
  raw in the callee; helper template lines are still rendered
  text, so paths inside them cannot be resolved by the typed
  passes; struct field offsets are only claimed below sixty-
  four words; hash preimages are only captured for word
  multiples up to the existing cap, with packed or dynamic
  preimages staying marked slices; merge values whose
  predecessors carry genuinely different paths stay merge
  variables, which is the honest result but still the largest
  readability cost in the bigger samples.
