# Blind audit — morpho.sol (943 lines, cfg-decompiler output)

Auditor read only this file. Anything not determinable from the text is marked uncertain.

## 1. What kind of contract
An isolated-market lending protocol: users supply a loan token and/or collateral into per-market pools, borrow against collateral, repay, withdraw, liquidate unhealthy positions, and take flash loans, with interest accruing per market via an external rate model. Callback hooks (onMorphoSupply/Repay/SupplyCollateral/FlashLoan) indicate integrator-facing design.

## 2. Main user-facing operations
- supply(params, assets, shares, onBehalf, data): deposit loan token, credit supply shares.
- supplyCollateral(params, assets, onBehalf, data): deposit collateral (no shares).
- borrow(params, assets, shares, onBehalf, receiver): borrow loan token against collateral.
- repay(params, assets, shares, onBehalf, data): repay debt.
- withdraw / withdrawCollateral: exit supply/collateral.
- liquidate(params, borrower, seizedAssets, repaidShares, data): seize collateral, repay debt.
- flashLoan(token, assets, data): uncollateralized intra-transaction loan.
- accrueInterest(params): public interest accrual trigger.
- createMarket(params): permissionless-looking market creation (gated by enabled IRM/LLTV, see Q3).
Views: market, position, idToMarketParams, isAuthorized, nonce, isIrmEnabled, isLltvEnabled, owner, feeRecipient, DOMAIN_SEPARATOR, extSloads.

## 3. Market identification
Market id = keccak256(abi.encode(arg_0.0..arg_0.4)) of a 5-tuple (address,address,address,address,uint256) — presumably loan token, collateral token, oracle, IRM, LLTV, but the file never names the fields; roles are inferred from usage (arg_0.3 is called for borrowRate, so IRM; an oracle is staticcalled for price() but via mload(arg+64), not clearly arg_0.2). createMarket requires two storage flags truthy (consistent with isIrmEnabled[irm] and isLltvEnabled[lltv]) and market not already created (last-update field zero), then stores params in storage_8[id], sets timestamp, and if IRM nonzero calls borrowRate once (probe). Which check is which is not provable: both render as require(uint8(storage[var])) with lost keys. No owner gate visible on createMarket.

## 4. Supply flow
supply: require(!msg.value); decode; exactly-one-of assets/shares style check is mangled (require(!var_8 ^ !var_6) with var_8=free_mem — operands lost). internal_21 accrues interest first (inferred). If shares path: internal_22 converts shares->assets; else internal_14 converts assets->shares with +1e6 virtual offsets visible. Market total supply assets (storage_3[id].m0_0) and supply shares (m0_16) increase; position supply shares (storage_2[id][onBehalf].m1_16-ish) increase — exact fields uncertain due to raw keccak slot arithmetic. Emits Supply (fields partly lost). If data nonempty: callback onMorphoSupply to msg.sender BEFORE pulling tokens, then internal_29 transferFrom loan token from msg.sender. Order (state, callback, transfer) is readable; amounts/token address in transferFrom are not (args shown as ... / mangled products var_24 & var_25). Return values not recovered.

## 5. Borrow flow
borrow: exactly-one-of assets/shares (mangled), receiver nonzero, authorization check for onBehalf (isAuthorized or self), accrue interest, convert assets<->shares (internal_36/37, virtual offsets), increase market total borrow assets/shares and position borrow shares, then health check internal_38: if position borrow shares zero pass; else oracle price() staticcall, internal_39 computes something with LLTV-scale constant 0xc097ce7bc90715b34b9f1000000000 — the actual inequality is NOT readable (unresolved dynamic jump, garbage expressions). Also require total supply >= total borrow (one readable check). Emits Borrow, transfers loan token via internal_42/43 (transfer, args mangled). On health-check failure: presumably revert, but the revert path/condition cannot be verified from text. This is the single most audit-critical gap.

## 6. Liquidation
liquidate: anyone (no auth check visible), accrue interest, oracle price() staticcall, then internal_39(...) and the function degenerates: if(true) loop then revert(Error(string)), unresolved dynamic jumps. Seized/repaid computation, incentive/bonus, bad-debt handling, where collateral goes, callback: none determinable. Only the entry shape (seizedAssets vs repaidShares choice) and price fetch are visible. Not auditable.

## 7. Interest accrual
accrueInterest public; also internal_21 copy invoked at start of supply/borrow/repay/withdraw/etc. If elapsed = block.timestamp - lastUpdate is zero, no-op. Rate from IRM arg_0.3 borrowRate(...) (args elided), Taylor-style compounding visible: rate*time, squared/2e18, cubed/3e18 terms — but several operands are unresolved phi (phi_34b0_22, phi_34c7_20/25, phi_34fb_21), so exact formula/rounding unverifiable. Interest added to total borrow assets (m1_0) and total supply assets (m0_0) — one of them via a phi-derived amount, unclear which is exact. Fee: if fee field m2_16 nonzero, a share is converted to supply shares (internal_14) and credited to storage_2[id][feeRecipient].m0 (supply shares), increasing total supply shares. setFee(params, fee) caps fee at 0.25e18 (require <= 250000000000000000) — but the owner check is not readable (operands are constants/free_mem garbage), so who can set fee is unproven. lastUpdate write is mangled (storage[var].m2 = ... | block.timestamp & 2).

## 8. Privileged roles
owner (slot 0): setOwner requires msg.sender == current owner and new != current (readable, though storage[in0] key lost; note write renders as OR, suspicious). enableIrm/enableLltv/setFeeRecipient/setFee presumably owner-only but their guards render as garbage (free_mem comparisons, in1/in2/in3/in4 operands) — cannot confirm. feeRecipient receives fee shares. IRM and oracle per market are trusted externals. Privilege transfer: setOwner only; no renounce/timelock visible. Whether enableIrm is one-way (no disable function) appears yes from function list.

## 9. Authorization
setAuthorization(authorized, bool): msg.sender grants/revokes; requires state actually changes. isAuthorized mapping gates borrow/withdraw/withdrawCollateral onBehalf. setAuthorizationWithSig((authorizer,authorized,bool,nonce,deadline),(v,r,s)): deadline check readable; nonce incremented then compared — order renders as increment-then-require(arg nonce == stored), which looks wrong/off-by-one and cannot be trusted as rendered; ecrecover via staticcall to address 1, recovered compared to something rendered address(192) (authorizer lost); DOMAIN_SEPARATOR constant and AUTHORIZATION_TYPEHASH present, but digest construction (keccak over free_mem offsets) is unreadable, and the final storage write uses address(13) garbage. Signature path existence: yes. Correctness: unverifiable.

## 10. Dangerous/surprising + obstructions
Cannot responsibly claim vulnerabilities from this text; several alarming renderings are likely decompiler artifacts, which is itself the problem: setOwner OR-write, setFeeRecipient writing in1&in2|in3 with no readable guard, nonce increment-before-check, liquidate always-revert shape, supply callback before transferFrom (reentrancy surface if real — state updated first, but health/liquidity recheck after callback not visible), flashLoan callback then transferFrom repayment (standard shape, amount/token args mangled), extSloads raw storage reads.
Top 3 obstructions:
1. Lost operands everywhere: in0/in1/in2..., free_mem as values, storage[keccak(inK+64)] instead of named mapping access — guards, keys, amounts, and token addresses cannot be pinned.
2. Core math unreadable: unresolved phi in interest formula; health check (internal_38/39) and liquidation body degenerate into unresolved jumps; share/asset conversions (internal_14/22/36/37) have mangled params (in2/in3...).
3. Elided call arguments (...) and unrecovered returns/events: transferFrom/transfer/borrowRate/callback argument lists, event fields, and return values missing, so fund-flow amounts/destinations are inference, not evidence.

## Score
Readability 5/10. Architecture, operation set, market identity, accrual trigger, fee destination, and authorization shape are reconstructable; exact arithmetic, health/liquidation logic, guards on admin functions, and signature verification are not. Could not audit from this file alone — usable as a map, not as evidence.
