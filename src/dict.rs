//! Offline signature and event dictionary. A name is used only when
//! the selector or topic hash matches an entry exactly; names are
//! never guessed from the shape of a call. Entries are verified by
//! the test at the bottom of this module.

pub static LOCAL_SIGNATURES: &[(&str, &str)] = &[
    ("06fdde03", "name()"),
    ("95d89b41", "symbol()"),
    ("313ce567", "decimals()"),
    ("18160ddd", "totalSupply()"),
    ("70a08231", "balanceOf(address)"),
    ("a9059cbb", "transfer(address,uint256)"),
    ("23b872dd", "transferFrom(address,address,uint256)"),
    ("095ea7b3", "approve(address,uint256)"),
    ("dd62ed3e", "allowance(address,address)"),
    ("8da5cb5b", "owner()"),
    ("f2fde38b", "transferOwnership(address)"),
    ("715018a6", "renounceOwnership()"),
    ("5c975abb", "paused()"),
    ("8456cb59", "pause()"),
    ("3f4ba83a", "unpause()"),
    ("5c60da1b", "implementation()"),
    ("f851a440", "admin()"),
    ("3659cfe6", "upgradeTo(address)"),
    ("4f1ef286", "upgradeToAndCall(address,bytes)"),
    ("52d1902d", "proxiableUUID()"),
    ("0dfe1681", "token0()"),
    ("d21220a7", "token1()"),
    ("0902f1ac", "getReserves()"),
    ("022c0d9f", "swap(uint256,uint256,address,bytes)"),
    ("6a627842", "mint(address)"),
    ("89afcb44", "burn(address)"),
    ("fff6cae9", "sync()"),
    ("bc25cf77", "skim(address)"),
    ("c45a0155", "factory()"),
    ("d8dfeb45", "collateral()"),
    ("ad5c4648", "WETH()"),
    ("96ed28f9", "pairFor(address,address)"),
    ("d06ca61f", "getAmountsOut(uint256,address[])"),
    ("38ed1739", "swapExactTokensForTokens(uint256,uint256,address[],address,uint256)"),
    ("7ff36ab5", "swapExactETHForTokens(uint256,address[],address,uint256)"),
    ("18cbafe5", "swapExactTokensForETH(uint256,uint256,address[],address,uint256)"),
    ("e8e33700", "addLiquidity(address,address,uint256,uint256,uint256,uint256,address,uint256)"),
    ("baa2abde", "removeLiquidity(address,address,uint256,uint256,uint256,address,uint256)"),
    ("0c340a24", "governor()"),
    ("16e89c7e", "queue(address[],uint256[],string[],bytes[],bytes32)"),
    ("4289460c", "execute(address[],uint256[],string[],bytes[],bytes32)"),
    ("4b5ab953", "cancel(address[],uint256[],string[],bytes[],bytes32)"),
    ("da95691a", "propose(address[],uint256[],string[],bytes[],string)"),
    ("56781388", "castVote(uint256,uint8)"),
    ("3e4f49e6", "state(uint256)"),
    ("f8ce560a", "quorum(uint256)"),
    ("3932abb1", "votingDelay()"),
    ("02a251a3", "votingPeriod()"),
    ("b58131b0", "proposalThreshold()"),
    ("d33219b4", "timelock()"),
    ("c4d66de8", "initialize(address)"),
    ("485cc955", "initialize(address,address)"),
    ("15fe96dc", "setConfig(bytes32,uint256)"),
    ("52665f47", "getConfig(bytes32,address)"),
    ("6dd5b69d", "getConfig(bytes32)"),
    ("8ec872e3", "getConfig(bytes32,uint256)"),
    ("b21544f3", "setConfig(bytes32,address,uint256)"),
    ("ddf2be3f", "setConfig(bytes32,uint256,uint256)"),
    ("d0e30db0", "deposit()"),
    ("2e1a7d4d", "withdraw(uint256)"),
    ("4e71d92d", "claim()"),
    ("a694fc3a", "stake(uint256)"),
    ("2e17de78", "unstake(uint256)"),
    ("7b0a47ee", "rewardRate()"),
    ("008cc262", "earned(address)"),
    ("3d18b912", "getReward()"),
    ("e9fad8ee", "exit()"),
    ("7ecebe00", "nonces(address)"),
    ("3644e515", "DOMAIN_SEPARATOR()"),
    ("d505accf", "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"),
    ("1624f6c6", "initialize(string,string,uint8)"),
    ("8fcbaf0c", "permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)"),
    ("01ffc9a7", "supportsInterface(bytes4)"),
    ("01e1d114", "totalAssets()"),
    ("c6e6f592", "convertToShares(uint256)"),
    ("07a2d13a", "convertToAssets(uint256)"),
    ("2195995c", "removeLiquidityWithPermit(address,address,uint256,uint256,uint256,address,uint256,bool,uint8,bytes32,bytes32)"),
    ("ded9382a", "removeLiquidityETHWithPermit(address,uint256,uint256,uint256,address,uint256,bool,uint8,bytes32,bytes32)"),
    ("5b0d5984", "removeLiquidityETHWithPermitSupportingFeeOnTransferTokens(address,uint256,uint256,uint256,address,uint256,bool,uint8,bytes32,bytes32)"),
    ("1f00ca74", "getAmountsIn(uint256,address[])"),
    ("4a25d94a", "swapTokensForExactETH(uint256,uint256,address[],address,uint256)"),
    ("5c11d795", "swapExactTokensForTokensSupportingFeeOnTransferTokens(uint256,uint256,address[],address,uint256)"),
    ("791ac947", "swapExactTokensForETHSupportingFeeOnTransferTokens(uint256,uint256,address[],address,uint256)"),
    ("8803dbee", "swapTokensForExactTokens(uint256,uint256,address[],address,uint256)"),
    ("b6f9de95", "swapExactETHForTokensSupportingFeeOnTransferTokens(uint256,address[],address,uint256)"),
    ("fb3bdb41", "swapETHForExactTokens(uint256,address[],address,uint256)"),
    ("e6a43905", "getPair(address,address)"),
    ("c9c65396", "createPair(address,address)"),
    ("402d267d", "maxDeposit(address)"),
    ("ef8b30f7", "previewDeposit(uint256)"),
    ("13af4035", "setOwner(address)"),
    ("e74b981b", "setFeeRecipient(address)"),
    ("8c1358a2", "createMarket((address,address,address,address,uint256))"),
    ("a99aad89", "supply((address,address,address,address,uint256),uint256,uint256,address,bytes)"),
    ("5c2bea49", "withdraw((address,address,address,address,uint256),uint256,uint256,address,address)"),
    ("50d8cd4b", "borrow((address,address,address,address,uint256),uint256,uint256,address,address)"),
    ("20b76e81", "repay((address,address,address,address,uint256),uint256,uint256,address,bytes)"),
    ("d8eabcb8", "liquidate((address,address,address,address,uint256),address,uint256,uint256,bytes)"),
    ("e0232b42", "flashLoan(address,uint256,bytes)"),
    ("eecea000", "setAuthorization(address,bool)"),
    ("8069218f", "setAuthorizationWithSig((address,address,bool,uint256,uint256),(uint8,bytes32,bytes32))"),
    ("151c1ade", "accrueInterest((address,address,address,address,uint256))"),
    ("5a64f51e", "enableIrm(address)"),
    ("4d98a93b", "enableLltv(uint256)"),
    ("46904840", "feeRecipient()"),
    ("93c52062", "position(bytes32,address)"),
    ("5c60e39a", "market(bytes32)"),
    ("2c3c9157", "idToMarketParams(bytes32)"),
    ("f2b863ce", "isIrmEnabled(address)"),
    ("b485f3b8", "isLltvEnabled(uint256)"),
    ("65e4ad9e", "isAuthorized(address,address)"),
    ("70ae92d2", "nonce(address)"),
    ("7784c685", "extSloads(bytes32[])"),
    ("2b4f013c", "setFee((address,address,address,address,uint256),uint256)"),
    ("238d6579", "supplyCollateral((address,address,address,address,uint256),uint256,address,bytes)"),
    ("8720316d", "withdrawCollateral((address,address,address,address,uint256),uint256,address,address)"),
    ("31f57072", "onMorphoFlashLoan(uint256,bytes)"),
    ("a035b1fe", "price()"),
    ("9451fed4", "borrowRate((address,address,address,address,uint256),(uint128,uint128,uint128,uint128,uint128,uint128))"),
    ("2075be03", "onMorphoSupply(uint256,bytes)"),
    ("05b4591c", "onMorphoRepay(uint256,bytes)"),
    ("b1022fdf", "onMorphoSupplyCollateral(uint256,bytes)"),
    ("cf7ea196", "onMorphoLiquidate(uint256,bytes)"),
    ("5909c0d5", "price0CumulativeLast()"),
    ("5a3d5493", "price1CumulativeLast()"),
    ("7464fc3d", "kLast()"),
    ("3ddac953", "consult(address,uint256)"),
    ("883bdbfd", "observe(uint32[])"),
    ("3850c7bd", "slot0()"),
    ("40c10f19", "mint(address,uint256)"),
    ("9dc29fac", "burn(address,uint256)"),
    ("42966c68", "burn(uint256)"),
    ("c0406226", "run()"),
];
pub static LOCAL_EVENTS: &[(&str, &str)] = &[
    ("ddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "Transfer(address,address,uint256)"),
    ("8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925", "Approval(address,address,uint256)"),
    ("1c411e9a96e071241c2f21f7726b17ae89e3cab4c78be50e062b03a9fffbbad1", "Sync(uint112,uint112)"),
    ("8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0", "OwnershipTransferred(address,address)"),
    ("c7c0c772add429241571afb3805861fb3cfa2af374534088b76cdb4325a87e9a", "GovernorshipTransferred(address,address)"),
    ("bc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "Upgraded(address)"),
    ("7e644d79422f17c01e4894b5f4f588d331ebfa28653d42ae832dc59e38c9798f", "AdminChanged(address,address)"),
    ("62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258", "Paused(address)"),
    ("5db9ee0a495bf2e6ff9c91a7834c1ba4fdd244a5e8aa4e537bd38aeae4b073aa", "Unpaused(address)"),
    ("d78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822", "Swap(address,uint256,uint256,uint256,uint256,address)"),
    ("4c209b5fc8ad50758f13e2e1088ba56a560dff690a1c6fef26394f4c03821c4f", "Mint(address,uint256,uint256)"),
    ("dccd412f0b1252819cb1fd330b93224ca42612892bb3f4f789976e6d81936496", "Burn(address,uint256,uint256,address)"),
    ("e1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c", "Deposit(address,uint256)"),
    ("7fcf532c15f0a6db0bd6d0e038bea71d30d808c7d98cb3bf7268a95bf5081b65", "Withdrawal(address,uint256)"),    ("167d3e9c1016ab80e58802ca9da10ce5c6a0f4debc46a2e7a2cd9e56899a4fb5", "SetOwner(address)"),
    ("9d9bd501d0657d7dfe415f779a620a62b78bc508ddc0891fbbd8b7ac0f8fce87", "AccrueInterest(bytes32,uint256,uint256,uint256)"),
    ("edf8870433c83823eb071d3df1caa8d008f12f6440918c20d75a3602cda30fe0", "Supply(bytes32,address,address,uint256,uint256)"),
    ("a56fc0ad5702ec05ce63666221f796fb62437c32db1aa1aa075fc6484cf58fbf", "Withdraw(bytes32,address,address,address,uint256,uint256)"),
    ("570954540bed6b1304a87dfe815a5eda4a648f7097a16240dcd85c9b5fd42a43", "Borrow(bytes32,address,address,address,uint256,uint256)"),
    ("52acb05cebbd3cd39715469f22afbf5a17496295ef3bc9bb5944056c63ccaa09", "Repay(bytes32,address,address,uint256,uint256)"),
    ("a4946ede45d0c6f06a0f5ce92c9ad3b4751452d2fe0e25010783bcab57a67e41", "Liquidate(bytes32,address,address,uint256,uint256,uint256,uint256,uint256)"),
    ("c76f1b4fe4396ac07a9fa55a415d4ca430e72651d37d3401f3bed7cb13fc4f12", "FlashLoan(address,address,uint256)"),
    ("ac4b2400f169220b0c0afdde7a0b32e775ba727ea1cb30b35f935cdaab8683ac", "CreateMarket(bytes32,(address,address,address,address,uint256))"),
    ("139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b", "SetFee(bytes32,uint256)"),
    ("2e979f80fe4d43055c584cf4a8467c55875ea36728fc37176c05acd784eb7a73", "SetFeeRecipient(address)"),
    ("590e04cdebeccba40f566186b9746ad295a4cd358ea4fefaaea6ce79630d96c0", "EnableIrm(address)"),
    ("297b80e7a896fad470c630f6575072d609bde997260ff3db851939405ec29139", "EnableLltv(uint256)"),
    ("a3b9472a1399e17e123f3c2e6586c23e504184d504de59cdaa2b375e880c6184", "SupplyCollateral(bytes32,address,address,uint256)"),
    ("e80ebd7cc9223d7382aab2e0d1d6155c65651f83d53c8b9b06901d167e321142", "WithdrawCollateral(bytes32,address,address,address,uint256)"),
    ("d5e969f01efe921d3f766bdebad25f0a05e3f237311f56482bf132d0326309c0", "SetAuthorization(address,address,address,bool)"),
    ("a58af1a0c70dba0c7aa60d1a1a147ebd61000d1690a968828ac718bca927f2c7", "IncrementNonce(address,address,uint256)"),
];

/// Well-known EIP-712 type strings. A constant is named from
/// this list only when its value is exactly the keccak hash of
/// the string, verified by the test below.
pub static TYPEHASHES: &[(&str, &str)] = &[
    ("EIP712_DOMAIN_TYPEHASH", "EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),
    ("PERMIT_TYPEHASH", "Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)"),
    ("AUTHORIZATION_TYPEHASH", "Authorization(address authorizer,address authorized,bool isAuthorized,uint256 nonce,uint256 deadline)"),
    ("TRANSFER_WITH_AUTHORIZATION_TYPEHASH", "TransferWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce)"),
    ("RECEIVE_WITH_AUTHORIZATION_TYPEHASH", "ReceiveWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce)"),
    ("CANCEL_AUTHORIZATION_TYPEHASH", "CancelAuthorization(address authorizer,bytes32 nonce)"),
];

pub fn typehash_name(hash_hex: &str) -> Option<(&'static str, &'static str)> {
    use alloy_primitives::keccak256;
    let want = hash_hex.strip_prefix("0x").unwrap_or(hash_hex);
    TYPEHASHES.iter().find(|(_, text)| {
        format!("{:x}", keccak256(text.as_bytes())) == want
    }).map(|(name, text)| (*name, *text))
}

pub fn local_signature(selector: [u8; 4]) -> Option<&'static str> {
    let hex = format!("{:02x}{:02x}{:02x}{:02x}", selector[0], selector[1], selector[2], selector[3]);
    LOCAL_SIGNATURES.iter().find(|(s, _)| *s == hex).map(|(_, sig)| *sig)
}

pub fn local_event(topic_hex: &str) -> Option<&'static str> {
    let t = topic_hex.strip_prefix("0x").unwrap_or(topic_hex);
    LOCAL_EVENTS.iter().find(|(s, _)| *s == t).map(|(_, sig)| *sig)
}

#[cfg(test)]
mod tests {
    use super::*;
    use alloy_primitives::keccak256;

    #[test]
    fn dictionary_entries_hash_to_their_keys() {
        for (sel, sig) in LOCAL_SIGNATURES {
            let h = keccak256(sig.as_bytes());
            assert_eq!(&format!("{:02x}{:02x}{:02x}{:02x}", h[0], h[1], h[2], h[3]), sel, "{sig}");
        }
        for (name, text) in TYPEHASHES {
            let h = format!("{:x}", keccak256(text.as_bytes()));
            assert_eq!(typehash_name(&h), Some((*name, *text)));
        }
        for (topic, sig) in LOCAL_EVENTS {
            let h = keccak256(sig.as_bytes());
            assert_eq!(&format!("{h:x}"), topic, "{sig}");
        }
    }
}
