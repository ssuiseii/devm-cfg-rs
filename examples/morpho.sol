// decompiled by cfg-decompiler (CFG structuring pilot)

// storage:
address storage_0; // slot 0, offset 0
address storage_1; // slot 1, offset 0
mapping(uint256 => mapping(address => uint128)) storage_2; // slot 2, offset 0
mapping(uint256 => uint128) storage_3; // slot 3, offset 0
mapping(address => bool) storage_4; // slot 4, offset 0
mapping(uint256 => bool) storage_5; // slot 5, offset 0
mapping(address => mapping(address => bool)) storage_6; // slot 6, offset 0
mapping(address => uint256) storage_7; // slot 7, offset 0
mapping(uint256 => address) storage_8; // slot 8, offset 0
uint256 storage; // inferred from use
uint256 storage_128; // inferred from use

// events:
event AccrueInterest(bytes32,uint256,uint256,uint256);
event Borrow(bytes32,address,address,address,uint256,uint256);
event CreateMarket(bytes32,(address,address,address,address,uint256));
event EnableIrm(address);
event FlashLoan(address,address,uint256);
event IncrementNonce(address,address,uint256);
event Repay(bytes32,address,address,uint256,uint256);
event SetAuthorization(address,address,address,bool);
event SetFeeRecipient(address);
event SetOwner(address);
event Supply(bytes32,address,address,uint256,uint256);
event SupplyCollateral(bytes32,address,address,uint256);
event Withdraw(bytes32,address,address,address,uint256,uint256);
event WithdrawCollateral(bytes32,address,address,address,uint256);

function setOwner(address arg_0) // selector 0x13af4035 {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = internal_1();
        internal_3(var_1, msg.sender == address(storage[in0]));
        var_2 = internal_4();
        internal_3(var_2, address(var_0) != address(storage[in0]));
        storage[in0] = storage[in0] | address(var_0);
        emit SetOwner(indexed: address(var_0));
        return mem[in0..in0 + in1]; // return data not recovered
    }
}

function accrueInterest((address,address,address,address,uint256) arg_0) // selector 0x151c1ade {
    require(!msg.value);
    if (msg.data.length - 4 < 160) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        var_1 = keccak256(var_0 + 160);
        var_2 = keccak256(in0 + 64);
        internal_2(mload(64));
        internal_3(mload(64), uint128(storage[var_2].m2) != 0);
        var_3 = internal_7(uint128(storage_3[var_1].m2), block.timestamp);
        if (!var_3) {
            return mem[in0..in0 + in1]; // return data not recovered
        } else {
            if (address(mload(var_0 + 96)) != 0) {
                var_4 = internal_8(__mapslot(var_1, 3), var_0, mload(64) + 4);
                var_5 = address(mload(var_0 + 96)).call(mload(64), var_4 - mload(64));
                require(var_5 != 0);
                if (var_5 != 0) {
                    if (32 > returndatasize()) {
                    }
                    internal_10(phi_3645_12, mload(64));
                    require(phi_3645_12 >= 32);
                    label_0x345f:
                    var_6 = internal_9(var_3, phi_345f_0);
                    var_7 = internal_9(phi_34b0_22, phi_34b0_22);
                    var_8 = internal_9(phi_34c7_20, phi_34c7_25 / 2000000000000000000);
                    var_9 = internal_11(phi_34e9_26, phi_34e9_24);
                    var_10 = internal_11(phi_34f0_24, phi_34f0_25);
                    var_11 = internal_9(phi_34f5_23, uint128(storage_3[var_1].m1));
                    var_12 = internal_12(phi_34fb_21 / 1000000000000000000);
                    var_13 = internal_13(phi_3506_21, uint128(storage_3[var_1].m1));
                    storage_3[var_1].m1 = storage_3[var_1].m1 | uint128(phi_3521_24);
                    var_14 = internal_12(phi_3521_14);
                    var_15 = internal_13(phi_3552_22, uint128(storage_3[var_1]));
                    storage_3[var_1] = storage_3[var_1] | uint128(phi_356b_25);
                    if (storage_3[var_1].m2 >> 128 != 0) {
                        var_16 = internal_9(storage_3[var_1].m2 >> 128, phi_35aa_14);
                        var_17 = internal_7(phi_35bf_23 / 1000000000000000000, uint128(storage_3[var_1]));
                        var_18 = internal_14(storage_3[var_1] >> 128, phi_35ce_16, phi_35ce_15);
                        var_19 = internal_11(phi_35e1_14, storage_2[var_1][address(storage_1)]);
                        storage_2[var_1][address(storage_1)] = phi_3602_15;
                        var_20 = internal_12(phi_3602_12);
                        var_21 = internal_13(__mapslot(var_1, 3), 2278, phi_3610_15, storage_3[var_1] >> 128);
                    }
                    log(topics: [96, 0x9d9bd501d0657d7dfe415f779a620a62b78bc508ddc0891fbbd8b7ac0f8fce87], data: mem[var_1..]); // event not recovered
                    label_0x33cf:
                    var_22 = keccak256(3);
                    storage[var_22].m2 = storage[var_22].m2 | block.timestamp & phi_33cf_3;
                } else {
                    goto label_0x345f;
                }
            } else {
                goto label_0x33cf;
            }
        }
    }
    // unstructured: no CFG block at 0xffffffffffffffff
}

function repay((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, bytes arg_4) // selector 0x20b76e81 {
    require(!msg.value);
    (var_0, var_1, var_2, var_3, var_4, var_5) = internal_16(msg.data.length);
    var_6 = keccak256(var_0 + 160);
    var_7 = keccak256(in1 + 64);
    var_8 = internal_18(uint128(storage[var_7].m2) != 0, 585);
    var_9 = internal_19(7585);
    var_10 = internal_20(5592);
    internal_21(var_1, var_4);
    if (var_10 != 0) {
        var_11 = keccak256(var_2 + 64);
        internal_22(storage[var_11].m1 >> 128, storage[var_11].m1 & in1, 3);
    } else {
        var_12 = keccak256(var_2 + 64);
        var_13 = internal_14(storage[var_12].m1 >> 128, storage[var_12].m1 & in1, var_0);
    }
    var_14 = internal_12(phi_2971_5);
    var_15 = keccak256(var_2 + 64);
    var_16 = keccak256(var_2 + 64);
    var_17 = internal_24(var_14, storage[var_16].m1 & in1);
    storage[var_16].m1 = storage[var_16].m1 | var_17 & in1;
    var_18 = internal_12(phi_2971_5);
    var_19 = keccak256(var_2 + 64);
    var_20 = internal_24(var_19 + 1, 2278, var_18, storage[var_19].m1 >> 128);
    var_21 = keccak256(!var_8 + 64);
    var_22 = internal_12((storage[var_21].m1 & var_20 > phi_2971_5) * ((storage[var_21].m1 & var_20) - phi_2971_5));
    var_23 = keccak256(!var_8 + 64);
    storage[var_23].m1 = storage[var_23].m1 & in1 | var_22 & var_20;
    emit Repay(indexed: phi_2971_13, indexed: msg.sender, indexed: var_1);
    if (address(0xffffffffffffffffffffffffffffffff) != 0) {
        require(extcodesize(msg.sender) != 0);
        var_24 = internal_25(address(0xffffffffffffffffffffffffffffffff), var_2, phi_2971_5, mload(64) + 4);
        var_25 = msg.sender.call(mload(64), var_24 - mload(64));
        require(var_25 != 0);
        if (var_25 != 0) {
            internal_28(mload(64));
        }
        internal_29(phi_2971_5, address(this), msg.sender, var_1 & phi_2971_4);
        return mem[mload(64)..mload(64) + 64]; // return data not recovered
    } else {
        var_26 = internal_26(extcodesize(address(var_1 & phi_2971_4)) != 0, 585);
        internal_6(mload(64));
        var_27 = msg.sender.call{value: address(this)}.transferFrom();
        var_28 = internal_27();
        internal_2(mload(64));
        internal_3(mload(64), var_27);
        if (mload(var_28) != 0) {
            var_29 = internal_30(var_28 + mload(var_28) + 32, var_28 + 32);
        }
        internal_2(mload(64));
        if (!phi_2f41_12) {
            require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000);
            internal_44(0, mload(64), 0x8c379a000000000000000000000000000000000000000000000000000000000, mload(64), 32, mload(64), 32);
            return mem[mload(64)..mload(64) + 64]; // return data not recovered
        } else {
            internal_31();
            return mem[mload(64)..mload(64) + 64]; // return data not recovered
        }
    }
}

function supplyCollateral((address,address,address,address,uint256) arg_0, uint256 arg_1, address arg_2, bytes arg_3) // selector 0x238d6579 {
    require(!msg.value);
    if (msg.data.length - 4 < 256) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        var_1 = internal_32();
        (var_2, var_3) = internal_17(msg.data.length, 4 + arg_3);
        var_4 = keccak256(var_0 + 160);
        var_5 = keccak256(in1 + 64);
        var_6 = internal_18(uint128(storage[var_5].m2) != 0, 585);
        var_7 = internal_33(1047);
        var_8 = internal_20();
        internal_3(var_8, address(var_2) != 0);
        var_9 = internal_12(var_3);
        var_10 = keccak256(var_1 + 64);
        var_11 = keccak256(var_1 + 64);
        var_12 = internal_13(var_11 + 1, 2278, var_9, storage[var_11].m1 >> 128);
        emit SupplyCollateral(indexed: var_12, indexed: msg.sender, indexed: var_7, 0xffffffffffffffffffffffffffffffffffffffff);
        if (var_6 != 0) {
            require(extcodesize(msg.sender) != 0);
            var_13 = internal_25(var_6, address(var_2), 0xffffffffffffffffffffffffffffffffffffffff, mload(64) + 4);
            var_14 = msg.sender.call(mload(64), var_13 - mload(64));
            require(var_14 != 0);
            if (var_14 != 0) {
                internal_28(mload(64));
            }
            label_0x282e:
            var_15 = internal_26(extcodesize(address(mload(var_1 + 32) & var_4)) != 0, 585);
            internal_6(mload(64));
            var_16 = msg.sender.call{value: address(this)}.transferFrom();
            var_17 = internal_27();
            internal_2(mload(64));
            internal_3(mload(64), phi_3b54_10);
            if (mload(phi_3b83_7) != 0) {
                var_18 = internal_30(phi_3bce_8 + phi_3bce_9 + 32, phi_3bce_8 + 32);
            }
            internal_2(mload(64));
            if (!phi_2f41_8) {
                require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000);
                internal_44(0, mload(64), 0x8c379a000000000000000000000000000000000000000000000000000000000, mload(64), 32, mload(64), 32);
                return mem[var_3..var_3 + var_3]; // return data not recovered
            } else {
                internal_31();
                return mem[var_3..var_3 + var_3]; // return data not recovered
            }
        } else {
            goto label_0x282e;
        }
    }
}

function setFee((address,address,address,address,uint256) arg_0, uint256 arg_1) // selector 0x2b4f013c {
    require(!msg.value);
    if (msg.data.length - 4 < 192) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        var_1 = internal_1(msg.sender == address(storage[in0]), 585);
        var_2 = keccak256(0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b7fb);
        var_3 = keccak256(var_0 + 64);
        var_4 = internal_18(uint128(storage[var_3].m2) != 0, 585);
        var_5 = keccak256(var_2 + 64);
        var_6 = internal_4(9965 != storage[var_5].m2 >> 128, 585);
        internal_2(mload(64));
        internal_3(mload(64), 0xffffffffffffffffffffffffffffffff <= 250000000000000000);
        internal_21(var_2, 0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b, var_4, var_6);
        var_7 = keccak256(var_0 + 64);
        storage[var_7].m2 = uint128(storage[var_7].m2) | uint128(var_1) << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
        log(topics: [32, var_2], data: mem[mload(64)..]); // event not recovered
        return mem[var_0..var_0 + var_0]; // return data not recovered
    }
}

function idToMarketParams(bytes32 arg_0) view // selector 0x2c3c9157 {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = keccak256(in1 + 64);
        return (address(storage[var_0]), address(storage[var_0].m1), address(storage[var_0].m2), address(storage[var_0].m3), storage[var_0].m4);
    }
}

function DOMAIN_SEPARATOR() view // selector 0x3644e515 {
    require(!msg.value);
    if (msg.data.length - 4 < in0) {
        revert();
    } else {
        return 0xec6ac4ec6469375712b671d38548b711c7a4a17b4db99be41e0eb9f28cafdd2d;
    }
}

function feeRecipient() view // selector 0x46904840 {
    require(!msg.value);
    if (msg.data.length - 4 < in0) {
        revert();
    } else {
        return address(storage_1);
    }
}

function enableLltv(uint256 arg_0) // selector 0x4d98a93b {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_1(msg.sender == address(storage[in0]), 585);
        var_1 = keccak256(0x297b80e7a896fad470c630f6575072d609bde997260ff3db851939405ec29179);
        var_2 = internal_4(!uint8(storage[var_1]), 585);
        internal_2(mload(64));
        internal_3(mload(64), var_2 < 1000000000000000000);
        var_3 = keccak256(96);
        storage[var_3] = storage[var_3] | 1;
        log(topics: [arg_0], data: mem[mload(64)..]); // event not recovered
        return var_2;
    }
}

function borrow((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, address arg_4) // selector 0x50d8cd4b {
    require(!msg.value);
    (var_0, var_1, var_2, var_3, var_4) = internal_34(msg.data.length);
    var_5 = keccak256(var_0 + 160);
    var_6 = keccak256(in1 + 64);
    var_7 = internal_18(uint128(storage[var_6].m2) != 0, 585);
    var_8 = internal_19();
    internal_3(var_8, !var_7 ^ !var_1);
    var_9 = internal_20();
    internal_3(var_9, address(var_2) != 0);
    var_10 = internal_35(5612, var_5);
    internal_21(var_1, address(var_2));
    if (var_10 != 0) {
        var_11 = keccak256(var_0 + 64);
        var_12 = internal_37(storage[var_11].m1 >> 128, storage[var_11].m1 & var_3, 3);
    } else {
        var_13 = keccak256(var_0 + 64);
        internal_38(storage[var_13].m1 >> 128, storage[var_13].m1 & var_3, 32);
    }
    var_14 = internal_12(phi_215a_10);
    var_15 = keccak256(phi_215a_13 + 64);
    var_16 = internal_13(var_14, storage_3[uint128(in1)].m1 & var_3);
    storage_3[uint128(in1)].m1 = storage_3[uint128(in1)].m1 | var_16 & var_3;
    var_17 = internal_12(phi_215a_10);
    var_18 = keccak256(phi_215a_13 + 64);
    var_19 = internal_13(var_17, storage[var_18].m1 >> 128);
    storage[var_18].m1 = var_19 << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(storage[var_18].m1);
    var_20 = internal_12(phi_215a_6);
    var_21 = keccak256(phi_215a_13 + 64);
    var_22 = internal_13(var_20, storage[var_21].m1 & var_3);
    storage[var_21].m1 = storage[var_21].m1 | var_22 & var_3;
    var_23 = internal_41(0xffffffffffffffffffffffffffffffff, var_1, address(var_2));
    var_24 = internal_45();
    internal_3(var_24, var_23);
    var_25 = keccak256(phi_215a_13 + 64);
    var_26 = internal_43();
    internal_3(var_26, storage[var_25] & var_3 >= storage[var_25].m1 & var_3);
    emit Borrow(indexed: var_1, indexed: uint128(in1), indexed: phi_215a_9, msg.sender, phi_215a_6, phi_215a_3);
    internal_48(phi_215a_6, 0xffffffffffffffffffffffffffffffffffffffff, mload(address(var_2)) & in1);
    return (phi_215a_2, phi_215a_6);
}

function enableIrm(address arg_0) // selector 0x5a64f51e {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = internal_1(msg.sender == address(storage[in0]), 585);
        var_2 = keccak256(0x1000000000000000000000000000000000000003f);
        var_3 = internal_4(!uint8(storage[var_2]), 585);
        var_4 = keccak256((var_1 & var_0) + 64);
        storage[var_4] = storage[var_4] | 1;
        emit EnableIrm(indexed: var_3);
        return mem[var_1 & var_0..(var_1 & var_0) + (var_1 & var_0)]; // return data not recovered
    }
}

function withdraw((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, address arg_4) // selector 0x5c2bea49 {
    require(!msg.value);
    (var_0, var_1, var_2, var_3, var_4) = internal_34(msg.data.length);
    var_5 = keccak256(var_0 + 160);
    var_6 = keccak256(in1 + 64);
    var_7 = internal_18(uint128(storage[var_6].m2) != 0, 585);
    var_8 = internal_19();
    internal_3(var_8, !var_7 ^ !var_3);
    var_9 = internal_20(5592);
    var_10 = internal_35(5612, var_2);
    internal_21(var_3, var_5);
    if (var_10 != 0) {
        var_11 = keccak256(var_2 + var_4);
        var_12 = internal_37(storage[var_11] >> 128, uint128(storage[var_11]), var_9);
    } else {
        var_13 = keccak256(var_2 + var_4);
        internal_38(storage[var_13] >> 128, uint128(storage[var_13]), var_0);
    }
    var_14 = keccak256(var_2 + phi_1e39_15);
    var_15 = keccak256(phi_1e39_15);
    var_16 = internal_7(phi_1e39_5, storage[var_15]);
    storage[var_15] = var_16;
    var_17 = internal_12(phi_1e39_5);
    var_18 = keccak256(var_2 + phi_1e39_15);
    var_19 = internal_24(var_18, 2278, var_17, storage[var_18] >> 128);
    var_20 = internal_12(address(var_0));
    var_21 = keccak256(var_19 + var_2);
    var_22 = internal_24(var_20, uint128(storage[var_21]));
    storage[var_21] = storage[var_21] | uint128(var_22);
    var_23 = keccak256(var_19 + var_2);
    var_24 = internal_43(phi_1e39_15, uint128(storage[var_23]) >= uint128(storage[var_23].m1), 585);
    emit Withdraw(indexed: var_24, indexed: var_3, indexed: address(var_1), msg.sender, address(var_0), 2752);
    var_25 = internal_26(extcodesize(address(var_3 & var_5)) != 0, 585);
    internal_47(mload(64), address(var_0), mload(64), mload(64) + 36 + 64);
    internal_10(0, 0, address(var_3 & var_5), mload(64) + 32 - 0xffffffffffffffffffffffffffffffffffffffff, 0);
    goto phi_1e39_7; // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x3a9d to phi_1e39_7
}

function market(bytes32 arg_0) view // selector 0x5c60e39a {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = keccak256(in1 + 64);
        return (uint128(storage[var_0]), storage[var_0] >> 128, uint128(storage[var_0].m1), storage[var_0].m1 >> 128, uint128(storage[var_0].m2), storage[var_0].m2 >> 128);
    }
}

function isAuthorized(address arg_0, address arg_1) view // selector 0x65e4ad9e {
    require(!msg.value);
    if (msg.data.length - 4 < 64) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = internal_36();
        var_2 = keccak256(in1 + 64);
        var_3 = keccak256(abi.encode(address(var_1), var_2));
        return uint8(storage[var_3]) != 0;
    }
}

function nonce(address arg_0) view // selector 0x70ae92d2 {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = keccak256(in1 + 64);
        return storage[var_1];
    }
}

function extSloads(bytes32[] arg_0) view // selector 0x7784c685 {
    require(!msg.value);
    if (arg_0 + 35 >= msg.data.length) {
        revert();
    } else {
        if (calldataload(4 + arg_0) > 18446744073709551615) {
            revert();
        } else {
            var_0 = internal_39(calldataload(4 + arg_0));
            internal_10(var_0, mload(64));
            var_1 = internal_39(calldataload(4 + arg_0));
            while (phi_1b2b_9 < calldataload(4 + arg_0)) {
                var_2 = internal_40(phi_1b75_9);
                require(phi_1b83_9 < calldataload(4 + arg_0));
            }
            while (phi_1b4f_7 < 32) {
            }
            return mem[mload(64)..mload(64) + phi_1b57_3 - mload(64)]; // return data not recovered
        }
    }
}

function setAuthorizationWithSig((address,address,bool,uint256,uint256) arg_0, (uint8,bytes32,bytes32) arg_1) // selector 0x8069218f {
    require(!msg.value);
    internal_6(mload(64));
    var_0 = internal_0();
    var_1 = internal_36();
    require(!(arg_0.2 - (arg_0.2 != 0)));
    internal_2(mload(64));
    internal_3(mload(64), block.timestamp <= arg_0.4);
    var_2 = keccak256(in0 + 64);
    var_3 = internal_40(storage[var_2]);
    storage[var_2] = var_3;
    internal_2(mload(64));
    internal_3(mload(64), arg_0.3 == storage[var_2]);
    var_4 = keccak256(mload(64) + 32 + 192);
    if ((mload(64) + 352 > 18446744073709551615) | (mload(64) + 352 < mload(64) + 224) != 0) {
        revert(Panic(65));
    } else {
        var_5 = keccak256(mload(64) + 256 + 66);
        require(!(arg_1.0 - uint8(arg_1.0)));
        var_6 = 1.staticcall(mload(64) + 352, 128);
        require(var_6 != 0);
        if (address(in0) != 0) {
        }
        internal_2(mload(64) + 352);
        internal_3(mload(64) + 352, phi_1943_9);
        emit IncrementNonce(indexed: msg.sender, indexed: address(192), address(0x81d0284fb0e2cde18d0553b06189d6f7613c96a01bb5b5e7828eade6a0dcac91));
        var_7 = keccak256(in0 + 64);
        var_8 = keccak256(abi.encode(address(0x81d0284fb0e2cde18d0553b06189d6f7613c96a01bb5b5e7828eade6a0dcac91), var_7));
        storage[var_8] = uint8(address(13) != 0) | storage[var_8];
        emit SetAuthorization(indexed: msg.sender, indexed: address(192), indexed: address(0x81d0284fb0e2cde18d0553b06189d6f7613c96a01bb5b5e7828eade6a0dcac91), address(13) != 0);
        return mem[in0..in0 + in1]; // return data not recovered
    }
}

function withdrawCollateral((address,address,address,address,uint256) arg_0, uint256 arg_1, address arg_2, address arg_3) // selector 0x8720316d {
    require(!msg.value);
    if (msg.data.length - 4 < 256) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        var_1 = internal_32();
        var_2 = keccak256(var_0 + 160);
        var_3 = keccak256(in0 + 64);
        var_4 = internal_18(uint128(storage[var_3].m2) != 0, 585);
        var_5 = internal_33();
        internal_3(var_5, arg_3 != 0);
        var_6 = internal_20();
        internal_3(var_6, in0 != 0);
        var_7 = internal_35(var_4);
        var_8 = internal_46(var_7, 585);
        internal_21(in0);
        var_9 = internal_45(5693, var_1, var_4, var_8, 5630, 585);
        emit WithdrawCollateral(indexed: var_9, indexed: var_2, indexed: in0, msg.sender, arg_3);
        var_10 = internal_26(extcodesize(address(mload(address(arg_3) + var_0) & 32)) != 0, 585);
        internal_47(mload(64), arg_3, mload(64), mload(64) + 36 + 64);
        internal_10(0, 0, address(mload(address(arg_3) + var_0) & 32), mload(64) + 32 - 0xffffffffffffffffffffffffffffffffffffffff, 0);
        goto arg_1; // unresolved dynamic jump
    }
    // unstructured: unresolved dynamic jump at block 0x3a9d to arg_1
}

function createMarket((address,address,address,address,uint256) arg_0) // selector 0x8c1358a2 {
    require(!msg.value);
    if (msg.data.length - 4 < 160) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        var_1 = keccak256(var_0 + 160);
        var_2 = keccak256(in0 + 64);
        internal_2(mload(64));
        internal_3(mload(64), uint8(storage[var_2]));
        var_3 = keccak256(in0 + 64);
        internal_2(mload(64));
        internal_3(mload(64), uint8(storage[var_3]));
        var_4 = keccak256(in0 + 64);
        internal_2(mload(64));
        internal_3(mload(64), !uint128(storage[var_4].m2));
        var_5 = keccak256(in0 + 64);
        storage[var_5].m2 = storage[var_5].m2 | uint128(block.timestamp);
        var_6 = keccak256(in0 + 64);
        storage[var_6] = storage[var_6] | address(mload(var_0));
        storage[var_6].m1 = storage[var_6].m1 | address(mload(var_0 + 32));
        storage[var_6].m2 = storage[var_6].m2 | address(mload(var_0 + 64));
        storage[var_6].m3 = storage[var_6].m3 | address(mload(var_0 + 96));
        storage[var_6].m4 = mload(var_0 + 128);
        emit CreateMarket(indexed: var_1, address(mload(var_0)), address(mload(var_0 + 32)), address(mload(var_0 + 64)), address(mload(var_0 + 96)), mload(var_0 + 128));
        if (address(mload(var_0 + 96)) != 0) {
            var_7 = keccak256(in0 + 64);
            var_8 = internal_8(var_7, var_0, mload(64) + 4);
            var_9 = address(mload(var_0 + 96)).call(mload(64), var_8 - mload(64));
            require(var_9 != 0);
            if (var_9 != 0) {
                if (32 > returndatasize()) {
                }
                internal_10(phi_14e4_2, mload(64));
                require(phi_14e4_2 >= 32);
                return mem[in0..in0 + in0]; // return data not recovered
            } else {
                return mem[in0..in0 + in0]; // return data not recovered
            }
        } else {
            return mem[in0..in0 + in0]; // return data not recovered
        }
    }
}

function owner() view // selector 0x8da5cb5b {
    require(!msg.value);
    if (msg.data.length - 4 < in0) {
        revert();
    } else {
        return address(storage[in1]);
    }
}

function position(bytes32 arg_0, address arg_1) view // selector 0x93c52062 {
    require(!msg.value);
    if (msg.data.length - 4 < 64) {
        revert();
    } else {
        var_0 = internal_36();
        var_1 = keccak256(in1 + 64);
        var_2 = keccak256(abi.encode(address(var_0), var_1));
        return (storage[var_2], uint128(storage[var_2].m1), storage[var_2].m1 >> 128);
    }
}

function supply((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, bytes arg_4) // selector 0xa99aad89 {
    require(!msg.value);
    (var_0, var_1, var_2, var_3, var_4, var_5) = internal_16(msg.data.length);
    var_6 = keccak256(var_0 + 160);
    var_7 = keccak256(in1 + 64);
    var_8 = internal_18(uint128(storage[var_7].m2) != 0, 585);
    var_9 = internal_19();
    internal_3(var_9, !var_8 ^ !var_6);
    var_10 = internal_20(1047);
    internal_21(var_1, var_5);
    if (var_10 != 0) {
        var_11 = keccak256(var_4 + 64);
        internal_22(storage[var_11] >> 128, storage[var_11] & var_0, !var_8);
    } else {
        var_12 = keccak256(var_4 + 64);
        var_13 = internal_14(storage[var_12] >> 128, storage[var_12] & var_0, 32);
    }
    var_14 = keccak256(var_4 + 64);
    var_15 = internal_11(phi_f90_4, storage_3[var_2]);
    storage_3[var_2] = var_15;
    var_16 = internal_12(phi_f90_4);
    var_17 = keccak256(var_4 + 64);
    var_18 = internal_13(var_17, 2278, var_16, storage[var_17] >> 128);
    var_19 = internal_12(phi_f90_4);
    var_20 = keccak256(var_2 + 64);
    var_21 = internal_13(var_19, storage[var_20] & var_18);
    storage[var_20] = storage[var_20] | var_21 & var_18;
    emit Supply(indexed: var_0, indexed: msg.sender, indexed: phi_f90_11);
    if (address(var_1) != 0) {
        require(extcodesize(msg.sender) != 0);
        var_22 = internal_25(address(var_1), var_2, phi_f90_4, mload(64) + 4);
        var_23 = msg.sender.call(mload(64), var_22 - mload(64));
        require(var_23 != 0);
        if (var_23 != 0) {
            internal_28(mload(64));
            if (var_2 != 0) {
                revert();
            } else {
                internal_29(phi_f90_4, address(this), msg.sender, phi_f90_11 & phi_f90_3);
                return mem[mload(64)..mload(64) + 64]; // return data not recovered
            }
        } else {
            internal_29(phi_f90_4, address(this), msg.sender, phi_f90_11 & phi_f90_3);
            return mem[mload(64)..mload(64) + 64]; // return data not recovered
        }
    } else {
        internal_29(phi_f90_4, address(this), msg.sender, phi_f90_11 & phi_f90_3);
        return mem[mload(64)..mload(64) + 64]; // return data not recovered
    }
}

function isLltvEnabled(uint256 arg_0) view // selector 0xb485f3b8 {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = keccak256(in1 + 64);
        return uint8(storage[var_0]) != 0;
    }
}

function liquidate((address,address,address,address,uint256) arg_0, address arg_1, uint256 arg_2, uint256 arg_3, bytes arg_4) // selector 0xd8eabcb8 {
    require(!msg.value);
    if (msg.data.length - 4 < 288) {
        revert();
    } else {
        var_0 = internal_5(msg.data.length);
        (var_1, var_2) = internal_17(msg.data.length, 4 + arg_4);
        var_3 = keccak256(var_0 + 160);
        var_4 = keccak256(in1 + 64);
        var_5 = internal_18(uint128(storage[var_4].m2) != 0, 585);
        var_6 = internal_19();
        internal_3(var_6, !var_3 ^ !var_5);
        internal_21(in1, arg_2);
        var_7 = address(mload(arg_2 + 64)).staticcall.price();
        require(var_7 != 0);
        if (var_7 != 0) {
            if (32 > returndatasize()) {
            }
            internal_10(phi_e5e_9, mload(64));
            if (phi_e5e_9 < 32) {
                revert();
            } else {
                label_0x617:
                internal_42(phi_617_8, arg_1, in1, arg_2);
                internal_2(mload(64));
                if (true) {
                    while (phi_2f85_14 < 0x8c379a000000000000000000000000000000000000000000000000000000000) {
                    }
                    revert();
                } else {
                    goto phi_2f47_8; // unresolved dynamic jump
                }
            }
        } else {
            goto label_0x617;
        }
    }
    // unstructured: unresolved dynamic jump at block 0x2f47 to var_2
    // unstructured: unresolved dynamic jump at block 0x2f47 to phi_2f47_8
}

function flashLoan(address arg_0, uint256 arg_1, bytes arg_2) // selector 0xe0232b42 {
    require(!msg.value);
    if (msg.data.length - 4 < 96) {
        revert();
    } else {
        var_0 = internal_0();
        (var_1, var_2) = internal_17(msg.data.length, 4 + arg_2);
        var_3 = internal_33();
        internal_3(var_3, arg_1 != 0);
        emit FlashLoan(indexed: msg.sender, indexed: address(var_0), arg_1);
        internal_48(arg_1, msg.sender, address(var_0));
        require(extcodesize(msg.sender) != 0);
        var_4 = internal_25(var_2, var_1, arg_1, mload(64) + 4);
        var_5 = msg.sender.call(mload(64), var_4 - mload(64));
        require(var_5 != 0);
        if (var_5 != 0) {
            internal_28(mload(64));
            if (in0 != 0) {
                revert();
            } else {
                internal_29(arg_1, address(this), msg.sender, address(var_0));
                return mem[in0..in0 + in1]; // return data not recovered
            }
        } else {
            internal_29(arg_1, address(this), msg.sender, address(var_0));
            return mem[in0..in0 + in1]; // return data not recovered
        }
    }
}

function setFeeRecipient(address arg_0) // selector 0xe74b981b {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = internal_1(msg.sender == address(storage[in0]), 585);
        var_2 = internal_4();
        internal_3(var_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000, var_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000, var_0, storage_1, 0xffffffffffffffffffffffffffffffffffffffff, var_2, var_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 != storage_1);
        storage_1 = in1 & in2 | in3;
        emit SetFeeRecipient(indexed: in4);
        return mem[in0..in0 + in5]; // return data not recovered
    }
}

function setAuthorization(address arg_0, bool arg_1) // selector 0xeecea000 {
    require(!msg.value);
    if (msg.data.length - 4 < 64) {
        revert();
    } else {
        var_0 = internal_0();
        require(!(arg_1 - (arg_1 != 0)));
        var_1 = keccak256(in0 + 64);
        var_2 = keccak256(abi.encode(address(var_0), var_1));
        var_3 = internal_4();
        internal_3(var_3, arg_1 != 0 != uint8(storage[var_2]) != 0);
        var_4 = keccak256(in0 + 64);
        var_5 = keccak256(abi.encode(address(var_0), var_4));
        storage[var_5] = uint8(arg_1 != 0) | storage[var_5];
        emit SetAuthorization(indexed: msg.sender, indexed: msg.sender, indexed: address(var_0), arg_1 != 0);
        return mem[in0..in0 + in1]; // return data not recovered
    }
}

function isIrmEnabled(address arg_0) view // selector 0xf2b863ce {
    require(!msg.value);
    if (msg.data.length - 4 < 32) {
        revert();
    } else {
        var_0 = internal_0();
        var_1 = keccak256(in0 + 64);
        return uint8(storage[var_1]) != 0;
    }
}

// internal function at 0x2c5a
function internal_0() internal returns (uint256) {
    return (arg_0);
}

// internal function at 0x2cf3
function internal_2(uint256 param_0) internal {
    return;
}

// internal function at 0x2f08
function internal_1(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x2f41
function internal_3(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6) internal {
    if (!param_6) {
        while (phi_2f85_5 < mload(param_5)) {
        }
        revert();
    } else {
        return;
    }
}

// internal function at 0x2fdd
function internal_4(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x2cd7
function internal_6(uint256 param_0) internal {
    return;
}

// internal function at 0x2d50
function internal_5(uint256 param_0) internal returns (uint256) {
    require(param_0 - 4 >= 160);
    internal_6(mload(64));
    if (arg_0.0 - address(arg_0.0) != 0) {
        revert();
    } else {
        if (arg_0.1 - address(arg_0.1) != 0) {
            revert();
        } else {
            if (arg_0.2 - address(arg_0.2) != 0) {
                revert();
            } else {
                if (arg_0.3 - address(arg_0.3) != 0) {
                    revert();
                } else {
                    return (mload(64));
                }
            }
        }
    }
}

// internal function at 0x3221
function internal_7(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_1 - param_0 <= param_1, Panic(17));
    return (param_1 - param_0);
}

// internal function at 0x304f
function internal_8(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    return (param_2 + 352);
}

// internal function at 0x383b
function internal_9(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require((param_1 * param_0 / in2 == in3) | !in2 != 0, Panic(17));
    return (param_1 * param_0);
}

// internal function at 0x2d0f
function internal_10(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal {
    return;
}

// internal function at 0x316b
function internal_11(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    require(param_3 <= param_3 + param_2, Panic(17));
    return (param_3 + param_2);
}

// internal function at 0x3c78
function internal_12(uint256 param_0) internal returns (uint256) {
    internal_2(mload(64));
    internal_3(mload(64), param_0 <= 0xffffffffffffffffffffffffffffffff);
    return (uint128(param_0));
}

// internal function at 0x3178
function internal_13(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    require(uint128(param_3) + uint128(param_2) <= 0xffffffffffffffffffffffffffffffff, Panic(17));
    return (uint128(param_3) + uint128(param_2));
}

// internal function at 0x384e
function internal_15(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 != 0, Panic(18));
    return (in2 / in3);
}

// internal function at 0x3be8
function internal_14(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(in5 <= param_0 + 1000000, Panic(17));
    if (in4 > in4 + 1) {
        revert(Panic(17));
    } else {
        if (!((in3 * (param_0 + 1000000) / in3 == param_0 + 1000000) | !in3)) {
            revert(Panic(17));
        } else {
            var_0 = internal_15(in4 + 1, in3 * (param_0 + 1000000));
            return (var_0);
        }
    }
}

// internal function at 0x2de8
function internal_17(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_1 + 31 < param_0);
    if (calldataload(param_1) > 18446744073709551615) {
        revert();
    } else {
        if (param_1 + calldataload(param_1) + 32 > param_0) {
            revert();
        } else {
            return (param_1 + 32, calldataload(param_1));
        }
    }
}

// internal function at 0x2e16
function internal_16(uint256 param_0) internal returns (uint256, uint256, uint256, uint256, uint256, uint256) {
    require(param_0 - 4 >= 288);
    var_0 = internal_5(param_0);
    if (arg_3 - address(arg_3) != 0) {
        revert();
    } else {
        if (arg_4 > 18446744073709551615) {
            revert();
        } else {
            (var_1, var_2) = internal_17(in1, 4 + arg_4);
            return (var_0, arg_1, arg_2, arg_3, var_1, var_2);
        }
    }
}

// internal function at 0x3016
function internal_18(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x30f9
function internal_19(uint256 param_0) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x3132
function internal_20(uint256 param_0) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x336e
function internal_21(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_0 = internal_7(uint128(storage_3[param_2].m2), block.timestamp);
    if (!var_0) {
        return;
    } else {
        if (address(mload(param_3 + 96)) != 0) {
            var_1 = internal_8(__mapslot(param_2, 3), param_3, mload(64) + 4);
            var_2 = address(mload(param_3 + 96)).call(mload(64), var_1 - mload(64));
            require(var_2 != 0);
            if (var_2 != 0) {
                if (32 > returndatasize()) {
                }
                internal_10(phi_3645_12, mload(64));
                require(phi_3645_12 >= 32);
                label_0x345f:
                var_3 = internal_9(var_0, phi_345f_0);
                var_4 = internal_9(phi_34b0_22, phi_34b0_22);
                var_5 = internal_9(phi_34c7_20, phi_34c7_25 / 2000000000000000000);
                var_6 = internal_11(phi_34e9_26, phi_34e9_24);
                var_7 = internal_11(phi_34f0_24, phi_34f0_25);
                var_8 = internal_9(phi_34f5_23, uint128(storage_3[param_2].m1));
                var_9 = internal_12(phi_34fb_21 / 1000000000000000000);
                var_10 = internal_13(phi_3506_21, uint128(storage_3[param_2].m1));
                storage_3[param_2].m1 = storage_3[param_2].m1 | uint128(phi_3521_24);
                var_11 = internal_12(phi_3521_14);
                var_12 = internal_13(phi_3552_22, uint128(storage_3[param_2]));
                storage_3[param_2] = storage_3[param_2] | uint128(phi_356b_25);
                if (storage_3[param_2].m2 >> 128 != 0) {
                    var_13 = internal_9(storage_3[param_2].m2 >> 128, phi_35aa_14);
                    var_14 = internal_7(phi_35bf_23 / 1000000000000000000, uint128(storage_3[param_2]));
                    var_15 = internal_14(storage_3[param_2] >> 128, phi_35ce_16, phi_35ce_15);
                    var_16 = internal_11(phi_35e1_14, storage_2[param_2][address(storage_1)]);
                    storage_2[param_2][address(storage_1)] = phi_3602_15;
                    var_17 = internal_12(phi_3602_12);
                    var_18 = internal_13(__mapslot(param_2, 3), 2278, phi_3610_15, storage_3[param_2] >> 128);
                }
                log(topics: [96, 0x9d9bd501d0657d7dfe415f779a620a62b78bc508ddc0891fbbd8b7ac0f8fce87], data: mem[param_2..]); // event not recovered
                label_0x33cf:
                var_19 = keccak256(3);
                storage[var_19].m2 = storage[var_19].m2 | block.timestamp & phi_33cf_3;
            } else {
                goto label_0x345f;
            }
        } else {
            goto label_0x33cf;
        }
    }
}

// internal function at 0x7d4
function internal_23(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 != 0, Panic(18));
    return (in2 / in3);
}

// internal function at 0x3c55
function internal_22(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_1 <= param_1 + 1, Panic(17));
    if (param_0 > param_0 + 1000000) {
        revert(Panic(17));
    } else {
        var_0 = internal_9(param_1 + 1, param_2);
        if (param_0 + 1000000 - 1 > param_0 + 1000000) {
            revert(Panic(17));
        } else {
            if (var_0 > var_0 + param_0 + 1000000 - 1) {
                revert(Panic(17));
            } else {
                var_1 = internal_23(param_0 + 1000000, var_0 + param_0 + 1000000 - 1);
                goto phi_371d_0; // unresolved dynamic jump
            }
        }
    }
}

// internal function at 0x322e
function internal_24(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    require(uint128(param_3) - uint128(param_2) <= 0xffffffffffffffffffffffffffffffff, Panic(17));
    return (uint128(param_3) - uint128(param_2));
}

// internal function at 0x319c
function internal_25(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    return ((param_3 + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + param_3 + 96);
}

// internal function at 0x389b
function internal_26(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x38d4
function internal_27() internal returns (uint256) {
    if (!returndatasize()) {
        return (96);
    } else {
        internal_10((returndatasize() + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 32, mload(64));
        return (mload(64));
    }
}

// internal function at 0x2cc3
function internal_28(uint256 param_0) internal {
    return;
}

// internal function at 0x3932
function internal_30(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    if (mload(param_1) - (mload(param_1) != 0) != 0) {
        revert();
    } else {
        return (mload(param_1));
    }
}

// internal function at 0x2c7d
function internal_32() internal returns (uint256) {
    return (arg_2);
}

// internal function at 0x32c2
function internal_33(uint256 param_0) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x2e98
function internal_34(uint256 param_0) internal returns (uint256, uint256, uint256, uint256, uint256) {
    require(param_0 - 4 >= 288);
    var_0 = internal_5(in1);
    if (arg_3 - address(arg_3) != 0) {
        revert();
    } else {
        if (arg_4 - address(arg_4) != 0) {
            revert();
        } else {
            return (var_0, arg_1, arg_2, arg_3, arg_4);
        }
    }
}

// internal function at 0x3328
function internal_35(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (msg.sender != address(param_1)) {
        return (uint8(storage_6[address(param_1)][msg.sender]));
    } else {
        return (msg.sender == address(param_1));
    }
}

// internal function at 0x2ca0
function internal_36() internal returns (uint256) {
    return (arg_0.1);
}

// internal function at 0x3c0d
function internal_37(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(param_1 + 1 >= in3, Panic(17));
    if (in4 > in4 + 1000000) {
        revert(Panic(17));
    } else {
        if (!((param_0 * (param_1 + 1) / param_0 == param_1 + 1) | !param_0)) {
            revert(Panic(17));
        } else {
            var_0 = internal_15(in4 + 1000000, param_0 * (param_1 + 1));
            return (var_0);
        }
    }
}

// internal function at 0x3c33
function internal_38(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_0 <= param_0 + 1000000, Panic(17));
    if (param_1 > param_1 + 1) {
        revert(Panic(17));
    } else {
        var_0 = internal_9(param_0 + 1000000, param_2);
        if (param_1 > param_1 + 1) {
            revert(Panic(17));
        } else {
            if (var_0 > var_0 + param_1) {
                revert(Panic(17));
            } else {
                var_1 = internal_23(param_1 + 1, var_0 + param_1);
                goto phi_371d_0; // unresolved dynamic jump
            }
        }
    }
}

// internal function at 0x3823
function internal_39(uint256 param_0) internal returns (uint256) {
    return (32 + (in1 << 5));
}

// internal function at 0x32fb
function internal_40(uint256 param_0) internal returns (uint256) {
    require(param_0 != 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, Panic(17));
    return (1 + in1);
}

// internal function at 0x376d
function internal_42(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    internal_22(storage_3[param_2].m1 >> 128, uint128(storage_3[param_2].m1), uint128(storage_2[param_2][address(param_1)].m1));
    var_0 = keccak256(65);
    var_1 = keccak256(65);
    var_2 = internal_9(storage[var_1 + param_0] >> param_3);
    var_3 = internal_9(mload(param_3 + 128), var_2 / 0xc097ce7bc90715b34b9f1000000000);
    goto address(param_1); // unresolved dynamic jump
}

// internal function at 0x367c
function internal_41(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    if (!uint128(storage_2[param_1][address(param_0)].m1)) {
        return (1);
    } else {
        var_0 = address(mload(param_2 + 64)).staticcall.price();
        require(var_0 != 0);
        if (var_0 != 0) {
            if (32 > returndatasize()) {
            }
            internal_10(phi_372e_8, mload(64));
            require(phi_372e_8 >= 32);
            internal_42(phi_3710_2, param_0, param_1, param_2);
            return (in3);
        } else {
            internal_42(phi_3710_2, param_0, param_1, param_2);
            return (in3);
        }
    }
}

// internal function at 0x3250
function internal_43(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x2f85
function internal_44(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6) internal {
    while (phi_2f85_3 < param_6) {
    }
    revert();
}

// internal function at 0x3289
function internal_45(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x31e8
function internal_46(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_2(mload(64));
    return (mload(64));
}

// internal function at 0x3a06
function internal_47(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_0 = param_0.call(param_1, mload(param_3));
    var_1 = internal_27();
    internal_2(mload(64));
    internal_3(mload(64), var_0);
    if (mload(var_1) != 0) {
        var_2 = internal_30(var_1 + mload(var_1) + 32, var_1 + 32);
    }
    internal_2(mload(64));
    if (!phi_2f41_1) {
        while (phi_2f85_5 < 0x8c379a000000000000000000000000000000000000000000000000000000000) {
        }
        revert();
    } else {
        return;
    }
}

// internal function at 0x394a
function internal_48(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_0 = internal_26(extcodesize(address(param_2)) != 0, 585);
    internal_47(mload(64), param_0, mload(64), mload(64) + 36 + 64);
    internal_10(0, 0, address(param_2), mload(64) + 32 - param_1, 0);
    return;
}

// internal function at 0x0
function internal_31() internal {
    while (msg.data.length >= 4) {
        if (330252341 == msg.sig) {
            require(!msg.value);
            if (msg.data.length - 4 < 32) {
                revert();
            } else {
                var_0 = internal_0();
                var_1 = internal_1();
                internal_3(var_1, msg.sender == address(storage_0));
                var_2 = internal_4();
                internal_3(var_2, address(var_0) != address(storage_0));
                storage_0 = storage_0 | address(var_0);
                emit SetOwner(indexed: address(var_0));
                return;
            }
        } else {
            if (354163422 == msg.sig) {
                if (msg.value != 0) {
                    revert();
                } else {
                    if (msg.data.length - 4 < 160) {
                        revert();
                    } else {
                        var_3 = internal_5(msg.data.length);
                        var_4 = keccak256(var_3 + 160);
                        internal_2(128);
                        label_0x249:
                        label_0x2f41:
                        if (!phi_2f41_62) {
                            while (phi_2f85_66 < 0x8c379a000000000000000000000000000000000000000000000000000000000) {
                            }
                            revert("");
                        } else {
                        }
                    }
                }
            } else {
                if (548892289 == msg.sig) {
                    if (msg.value != 0) {
                        revert();
                    } else {
                        (var_5, var_6, var_7, var_8, var_9, var_10) = internal_16(msg.data.length);
                        var_11 = keccak256(var_5 + 160);
                        var_12 = internal_18(uint128(storage_3[var_11].m2) != 0, 585);
                        var_13 = internal_19(7585);
                        var_14 = internal_20(5592);
                        internal_21(var_6, var_9);
                        if (var_14 != 0) {
                            var_15 = keccak256(var_7 + 64);
                            internal_22(storage[var_15].m1 >> 128, storage[var_15].m1 & phi_2af7_65, 3);
                        } else {
                            var_16 = keccak256(var_7 + 64);
                            var_17 = internal_14(storage[var_16].m1 >> 128, storage[var_16].m1 & phi_2950_65, phi_2950_64);
                        }
                        var_18 = internal_12(phi_2971_65);
                        var_19 = keccak256(var_7 + 64);
                        var_20 = keccak256(var_7 + 64);
                        var_21 = internal_24(var_18, storage[var_20].m1 & phi_2950_65);
                        storage[var_20].m1 = storage[var_20].m1 | var_21 & phi_2950_65;
                        var_22 = internal_12(phi_29a1_65);
                        var_23 = keccak256(phi_29a1_68 + 64);
                        var_24 = internal_24(var_23 + 1, 2278, var_22, storage[var_23].m1 >> 128);
                        var_25 = keccak256(!var_12 + 64);
                        var_26 = internal_12((storage[var_25].m1 & var_24 > phi_29f0_65) * ((storage[var_25].m1 & var_24) - phi_29f0_65));
                        var_27 = keccak256(!var_12 + 64);
                        storage[var_27].m1 = storage[var_27].m1 & phi_2950_65 | var_26 & var_24;
                        emit Repay(indexed: phi_2971_73, indexed: msg.sender, indexed: var_6);
                        if (address(phi_291d_62) != 0) {
                            require(extcodesize(msg.sender) != 0);
                            var_28 = internal_25(address(phi_291d_62), var_7, phi_2a0f_65, 132);
                            var_29 = msg.sender.call(128, var_28 - 128);
                            require(var_29 != 0);
                            if (var_29 != 0) {
                                internal_28(128);
                            }
                            var_30 = internal_29(phi_105a_65, address(this), msg.sender, mload(phi_105a_68) & phi_105a_64);
                            return mem[mload(phi_1070_65)..mload(phi_1070_65) + phi_1070_65]; // return data not recovered
                        } else {
                            label_0x3ab9:
                            var_31 = internal_26(extcodesize(address(mload(phi_29a1_68) & phi_2a0f_64)) != 0, 585);
                            internal_6(128);
                            var_32 = msg.sender.call{value: address(this)}.transferFrom(0);
                            var_33 = internal_27();
                            internal_2(128);
                            internal_3(128, var_32);
                            if (mload(var_33) != 0) {
                                var_34 = internal_30(var_33 + mload(var_33) + 32, var_33 + 32);
                            }
                            internal_2(128);
                            goto label_0x2f41;
                        }
                    }
                } else {
                    if (596469113 == msg.sig) {
                        if (msg.value != 0) {
                            revert();
                        } else {
                            if (msg.data.length - 4 < 256) {
                                revert();
                            } else {
                                var_35 = internal_5(msg.data.length);
                                var_36 = internal_32();
                                (var_37, var_38) = internal_17(msg.data.length, 4 + arg_3);
                                var_39 = keccak256(var_35 + 160);
                                var_40 = internal_18(uint128(storage_3[var_39].m2) != 0, 585);
                                var_41 = internal_33(1047);
                                var_42 = internal_20();
                                internal_3(var_42, address(var_37) != 0);
                                var_43 = internal_12(var_38);
                                var_44 = keccak256(var_36 + 64);
                                var_45 = keccak256(var_36 + 64);
                                var_46 = internal_13(var_45 + 1, 2278, var_43, storage[var_45].m1 >> 128);
                                emit SupplyCollateral(indexed: var_46, indexed: msg.sender, indexed: var_41, 0xffffffffffffffffffffffffffffffffffffffff);
                                if (var_40 != 0) {
                                    require(extcodesize(msg.sender) != 0);
                                    var_47 = internal_25(var_40, address(var_37), 0xffffffffffffffffffffffffffffffffffffffff, 132);
                                    var_48 = msg.sender.call(128, var_47 - 128);
                                    require(var_48 != 0);
                                    if (var_48 != 0) {
                                        internal_28(128);
                                    }
                                    label_0x282e:
                                    goto label_0x3ab9;
                                } else {
                                    goto label_0x282e;
                                }
                            }
                        }
                    } else {
                        if (726597948 == msg.sig) {
                            if (msg.value != 0) {
                                revert();
                            } else {
                                if (msg.data.length - 4 < 192) {
                                    revert();
                                } else {
                                    var_49 = internal_5(msg.data.length);
                                    var_50 = internal_1(msg.sender == address(storage_0), 585);
                                    var_51 = keccak256(0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b7fb);
                                    var_52 = keccak256(var_49 + 64);
                                    var_53 = internal_18(uint128(storage[var_52].m2) != 0, 585);
                                    var_54 = keccak256(var_51 + 64);
                                    var_55 = internal_4(9965 != storage[var_54].m2 >> 128, 585);
                                    internal_2(128);
                                    internal_3(128, 0xffffffffffffffffffffffffffffffff <= 250000000000000000);
                                    internal_21(var_51, 0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b, var_53, var_55);
                                    var_56 = keccak256(phi_2697_61 + 64);
                                    storage[var_56].m2 = uint128(storage[var_56].m2) | uint128(var_50) << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
                                    log(topics: [phi_2697_63, phi_2697_62], data: mem[128..]); // event not recovered
                                    return mem[phi_2697_61..phi_2697_61 + phi_2697_61]; // return data not recovered
                                }
                            }
                        } else {
                            if (742166871 == msg.sig) {
                                if (msg.value != 0) {
                                    revert();
                                } else {
                                    if (msg.data.length - 4 < 32) {
                                        revert();
                                    } else {
                                        return (address(storage_8[arg_0.0]), address(storage_8[arg_0.0].m1), address(storage_8[arg_0.0].m2), address(storage_8[arg_0.0].m3), storage_8[arg_0.0].m4);
                                    }
                                }
                            } else {
                                if (910484757 == msg.sig) {
                                    if (msg.value != 0) {
                                        revert();
                                    } else {
                                        if (msg.data.length - 4 < 0) {
                                            revert();
                                        } else {
                                            return 0xec6ac4ec6469375712b671d38548b711c7a4a17b4db99be41e0eb9f28cafdd2d;
                                        }
                                    }
                                } else {
                                    if (1183860800 == msg.sig) {
                                        if (msg.value != 0) {
                                            revert();
                                        } else {
                                            if (msg.data.length - 4 < 0) {
                                                revert();
                                            } else {
                                                return address(storage_1);
                                            }
                                        }
                                    } else {
                                        if (1301850427 == msg.sig) {
                                            if (msg.value != 0) {
                                                revert();
                                            } else {
                                                if (msg.data.length - 4 < 32) {
                                                    revert();
                                                } else {
                                                    var_57 = internal_1(msg.sender == address(storage_0), 585);
                                                    var_58 = keccak256(0x297b80e7a896fad470c630f6575072d609bde997260ff3db851939405ec29179);
                                                    var_59 = internal_4(!uint8(storage[var_58]), 585);
                                                    internal_2(128);
                                                    internal_3(128, var_59 < 1000000000000000000);
                                                    storage_128[var_59] = storage_128[var_59] | 1;
                                                    log(topics: [arg_0.0], data: mem[128..]); // event not recovered
                                                    return var_59;
                                                }
                                            }
                                        } else {
                                            if (1356385611 == msg.sig) {
                                                if (msg.value != 0) {
                                                    revert();
                                                } else {
                                                    (var_60, var_61, var_62, var_63, var_64) = internal_34(msg.data.length);
                                                    var_65 = keccak256(var_60 + 160);
                                                    var_66 = internal_18(uint128(storage_3[var_65].m2) != 0, 585);
                                                    var_67 = internal_19();
                                                    internal_3(var_67, !var_66 ^ !phi_20df_61);
                                                    var_68 = internal_20();
                                                    internal_3(var_68, address(var_62) != 0);
                                                    var_69 = internal_35(5612, var_65);
                                                    internal_21(var_61, address(var_62));
                                                    if (var_69 != 0) {
                                                        var_70 = keccak256(var_60 + 64);
                                                        var_71 = internal_37(storage[var_70].m1 >> 128, storage[var_70].m1 & var_63, phi_22e6_62);
                                                    } else {
                                                        var_72 = keccak256(var_60 + 64);
                                                        internal_38(storage[var_72].m1 >> 128, storage[var_72].m1 & var_63, phi_2130_63);
                                                    }
                                                    var_73 = internal_12(phi_215a_70);
                                                    var_74 = keccak256(phi_215a_73 + 64);
                                                    var_75 = internal_13(var_73, storage_3[0].m1 & var_63);
                                                    storage_3[0].m1 = storage_3[0].m1 | var_75 & var_63;
                                                    var_76 = internal_12(phi_215a_70);
                                                    var_77 = keccak256(phi_215a_73 + 64);
                                                    var_78 = internal_13(var_76, storage[var_77].m1 >> 128);
                                                    storage[var_77].m1 = var_78 << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(storage[var_77].m1);
                                                    var_79 = internal_12(phi_21e1_66);
                                                    var_80 = keccak256(phi_215a_73 + 64);
                                                    var_81 = internal_13(var_79, storage[var_80].m1 & phi_2194_72);
                                                    storage[var_80].m1 = storage[var_80].m1 | var_81 & phi_2194_72;
                                                    var_82 = internal_41(0xffffffffffffffffffffffffffffffff, phi_2194_71, phi_2249_68);
                                                    var_83 = internal_45();
                                                    internal_3(var_83, var_82);
                                                    var_84 = keccak256(phi_215a_73 + 64);
                                                    var_85 = internal_43();
                                                    internal_3(var_85, storage[var_84] & phi_2194_72 >= storage[var_84].m1 & phi_2194_72);
                                                    emit Borrow(indexed: phi_2194_71, indexed: phi_2249_70, indexed: phi_2249_69, msg.sender, phi_2262_66, phi_2289_63);
                                                    internal_48(phi_2262_66, phi_2262_65, mload(phi_2249_68) & phi_2249_67);
                                                    return mem[128..192]; // return data not recovered
                                                }
                                            } else {
                                                if (1516565790 == msg.sig) {
                                                    if (msg.value != 0) {
                                                        revert();
                                                    } else {
                                                        if (msg.data.length - 4 < 32) {
                                                            revert();
                                                        } else {
                                                            var_86 = internal_0();
                                                            var_87 = internal_1(msg.sender == address(storage_0), 585);
                                                            var_88 = keccak256(0x1000000000000000000000000000000000000003f);
                                                            var_89 = internal_4(!uint8(storage[var_88]), 585);
                                                            var_90 = keccak256((var_87 & var_86) + 64);
                                                            storage[var_90] = storage[var_90] | 1;
                                                            emit EnableIrm(indexed: var_89);
                                                            return mem[var_87 & var_86..(var_87 & var_86) + (var_87 & var_86)]; // return data not recovered
                                                        }
                                                    }
                                                } else {
                                                    if (1546381897 == msg.sig) {
                                                        if (msg.value != 0) {
                                                            revert();
                                                        } else {
                                                            (var_91, var_92, var_93, var_94, var_95) = internal_34(msg.data.length);
                                                            var_96 = keccak256(var_91 + 160);
                                                            var_97 = internal_18(uint128(storage_3[var_96].m2) != 0, 585);
                                                            var_98 = internal_19();
                                                            internal_3(var_98, !var_97 ^ !var_94);
                                                            var_99 = internal_20(5592);
                                                            var_100 = internal_35(5612, var_93);
                                                            internal_21(var_94, var_96);
                                                            if (var_100 != 0) {
                                                                var_101 = keccak256(var_93 + phi_1de3_63);
                                                                var_102 = internal_37(storage[var_101] >> 128, uint128(storage[var_101]), var_99);
                                                            } else {
                                                                var_103 = keccak256(var_93 + phi_1de3_63);
                                                                internal_38(storage[var_103] >> 128, uint128(storage[var_103]), var_91);
                                                            }
                                                            var_104 = keccak256(var_93 + phi_1e39_75);
                                                            var_105 = keccak256(phi_1e39_75);
                                                            var_106 = internal_7(phi_1e39_65, storage[var_105]);
                                                            storage[var_105] = var_106;
                                                            var_107 = internal_12(phi_1e39_65);
                                                            var_108 = keccak256(var_93 + phi_1e39_75);
                                                            var_109 = internal_24(var_108, 2278, var_107, storage[var_108] >> 128);
                                                            var_110 = internal_12(phi_1e6c_68);
                                                            var_111 = keccak256(var_109 + var_93);
                                                            var_112 = internal_24(var_110, uint128(storage[var_111]));
                                                            storage[var_111] = storage[var_111] | uint128(var_112);
                                                            var_113 = keccak256(var_109 + var_93);
                                                            var_114 = internal_43(phi_1e39_75, uint128(storage[var_113]) >= uint128(storage[var_113].m1), 585);
                                                            emit Withdraw(indexed: var_114, indexed: var_94, indexed: phi_1eda_72, msg.sender, phi_1eda_68, phi_1eda_66);
                                                            label_0x394a:
                                                            var_115 = internal_26(extcodesize(address(mload(phi_1eda_71) & phi_1eda_70)) != 0, 585);
                                                            internal_47(128, phi_1eda_68, 128, 228);
                                                            internal_10(0, 0, address(mload(phi_1eda_71) & phi_1eda_70), 160 - phi_1eda_69, 0);
                                                            goto phi_3a9d_59; // unresolved dynamic jump
                                                        }
                                                    } else {
                                                        if (1549853594 == msg.sig) {
                                                            if (msg.value != 0) {
                                                                revert();
                                                            } else {
                                                                if (msg.data.length - 4 < 32) {
                                                                    revert();
                                                                } else {
                                                                    return (uint128(storage_3[arg_0.0]), storage_3[arg_0.0] >> 128, uint128(storage_3[arg_0.0].m1), storage_3[arg_0.0].m1 >> 128, uint128(storage_3[arg_0.0].m2), storage_3[arg_0.0].m2 >> 128);
                                                                }
                                                            }
                                                        } else {
                                                            if (1709485470 == msg.sig) {
                                                                if (msg.value != 0) {
                                                                    revert();
                                                                } else {
                                                                    if (msg.data.length - 4 < 64) {
                                                                        revert();
                                                                    } else {
                                                                        var_116 = internal_0();
                                                                        var_117 = internal_36();
                                                                        return uint8(storage_6[address(var_116)][address(var_117)]) != 0;
                                                                    }
                                                                }
                                                            } else {
                                                                if (1890489042 == msg.sig) {
                                                                    if (msg.value != 0) {
                                                                        revert();
                                                                    } else {
                                                                        if (msg.data.length - 4 < 32) {
                                                                            revert();
                                                                        } else {
                                                                            var_118 = internal_0();
                                                                            return storage_7[address(var_118)];
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (2005190277 == msg.sig) {
                                                                        if (msg.value != 0) {
                                                                            revert();
                                                                        } else {
                                                                            if (arg_0.0 > 18446744073709551615) {
                                                                                revert();
                                                                            } else {
                                                                                if (arg_0.0 + 35 >= msg.data.length) {
                                                                                    revert();
                                                                                } else {
                                                                                    if (calldataload(4 + arg_0.0) > 18446744073709551615) {
                                                                                        revert();
                                                                                    } else {
                                                                                        var_119 = internal_39(calldataload(4 + arg_0.0));
                                                                                        internal_10(var_119, 128);
                                                                                        var_120 = internal_39(calldataload(4 + arg_0.0));
                                                                                        while (phi_1b2b_70 < calldataload(4 + arg_0.0)) {
                                                                                            var_121 = internal_40(phi_1b75_70);
                                                                                            require(phi_1b83_70 < calldataload(4 + arg_0.0), Panic(50));
                                                                                        }
                                                                                        while (phi_1b4f_68 < mload(128)) {
                                                                                        }
                                                                                        return mem[mload(64)..mload(64) + phi_1b57_64 - mload(64)]; // return data not recovered
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if (2154373519 == msg.sig) {
                                                                            if (msg.value != 0) {
                                                                                revert();
                                                                            } else {
                                                                                if (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 256) {
                                                                                    revert();
                                                                                } else {
                                                                                    if (160 > 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) {
                                                                                        revert();
                                                                                    } else {
                                                                                        internal_6(128);
                                                                                        var_122 = internal_0();
                                                                                        var_123 = internal_36();
                                                                                        require(!(arg_0.2 - (arg_0.2 != 0)));
                                                                                        internal_2(128);
                                                                                        internal_3(128, block.timestamp <= arg_0.4);
                                                                                        var_124 = keccak256(phi_1743_60 + 64);
                                                                                        var_125 = internal_40(storage[var_124]);
                                                                                        storage[var_124] = var_125;
                                                                                        internal_2(128);
                                                                                        internal_3(128, arg_0.3 == storage[var_124]);
                                                                                        var_126 = keccak256(128 + phi_17aa_63 + 192);
                                                                                        if ((480 > 18446744073709551615) | (480 < 352) != 0) {
                                                                                            revert(Panic(65));
                                                                                        } else {
                                                                                            var_127 = keccak256(450);
                                                                                            if (arg_1 - uint8(arg_1) != 0) {
                                                                                                revert();
                                                                                            } else {
                                                                                                var_128 = 1.staticcall(480, 128);
                                                                                                require(var_128 != 0);
                                                                                                if (address(mload(phi_18e4_60)) != 0) {
                                                                                                }
                                                                                                internal_2(480);
                                                                                                internal_3(480, phi_1943_70);
                                                                                                emit IncrementNonce(indexed: msg.sender, indexed: address(192));
                                                                                                var_129 = keccak256(phi_1951_60 + 64);
                                                                                                storage_7[address(mload(phi_17b9_62))] = uint8(mload(phi_1951_61) != 0) | storage_7[address(mload(phi_17b9_62))];
                                                                                                emit SetAuthorization(indexed: msg.sender, indexed: address(192), indexed: address(mload(phi_17b9_62)));
                                                                                                return mem[phi_1951_60..phi_1951_60 + phi_1951_60]; // return data not recovered
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (2267033965 == msg.sig) {
                                                                                if (msg.value != 0) {
                                                                                    revert();
                                                                                } else {
                                                                                    if (msg.data.length - 4 < 256) {
                                                                                        revert();
                                                                                    } else {
                                                                                        var_130 = internal_5(msg.data.length);
                                                                                        var_131 = internal_32();
                                                                                        if (arg_3 - address(arg_3) != 0) {
                                                                                            revert();
                                                                                        } else {
                                                                                            var_132 = keccak256(var_130 + 160);
                                                                                            var_133 = internal_18(uint128(storage_3[var_132].m2) != 0, 585);
                                                                                            var_134 = internal_33();
                                                                                            internal_3(var_134, phi_15c5_63 != 0);
                                                                                            var_135 = internal_20();
                                                                                            internal_3(var_135, 0);
                                                                                            var_136 = internal_35(var_133);
                                                                                            var_137 = internal_46(var_136, 585);
                                                                                            internal_21(0);
                                                                                            var_138 = internal_45(5693, var_131, var_133, var_137, 5630, 585);
                                                                                            emit WithdrawCollateral(indexed: var_138, indexed: var_132, indexed: 0, msg.sender, phi_163d_63);
                                                                                            goto label_0x394a;
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (2350078114 == msg.sig) {
                                                                                    if (msg.value != 0) {
                                                                                        revert();
                                                                                    } else {
                                                                                        if (msg.data.length - 4 < 160) {
                                                                                            revert();
                                                                                        } else {
                                                                                            var_139 = internal_5(msg.data.length);
                                                                                            var_140 = keccak256(var_139 + 160);
                                                                                            internal_2(128);
                                                                                            internal_3(128, uint8(storage_4[address(mload(var_139 + 96))]));
                                                                                            internal_2(128);
                                                                                            internal_3(128, uint8(storage_5[mload(var_139 + 128)]));
                                                                                            internal_2(128);
                                                                                            internal_3(128, !uint128(storage_3[var_140].m2));
                                                                                            var_141 = keccak256(phi_1328_60 + 64);
                                                                                            storage[var_141].m2 = storage[var_141].m2 | uint128(block.timestamp);
                                                                                            var_142 = keccak256(phi_1328_60 + 64);
                                                                                            storage[var_142] = storage[var_142] | address(mload(var_139));
                                                                                            storage[var_142].m1 = storage[var_142].m1 | address(mload(var_139 + 32));
                                                                                            storage[var_142].m2 = storage[var_142].m2 | address(mload(var_139 + 64));
                                                                                            storage[var_142].m3 = storage[var_142].m3 | address(mload(var_139 + 96));
                                                                                            storage[var_142].m4 = mload(var_139 + 128);
                                                                                            emit CreateMarket(indexed: var_140);
                                                                                            if (address(mload(var_139 + 96)) != 0) {
                                                                                                var_143 = keccak256(phi_1328_60 + 64);
                                                                                                var_144 = internal_8(var_143, var_139, 132);
                                                                                                var_145 = address(mload(var_139 + 96)).call(128, var_144 - 128);
                                                                                                require(var_145 != 0);
                                                                                                if (var_145 != 0) {
                                                                                                    if (32 > returndatasize()) {
                                                                                                    }
                                                                                                    internal_10(phi_14e4_63, 128);
                                                                                                    if (phi_14e4_63 < 32) {
                                                                                                        revert();
                                                                                                    } else {
                                                                                                        return mem[phi_1328_60..phi_1328_60 + phi_1328_60]; // return data not recovered
                                                                                                    }
                                                                                                } else {
                                                                                                    return mem[phi_1328_60..phi_1328_60 + phi_1328_60]; // return data not recovered
                                                                                                }
                                                                                            } else {
                                                                                                return mem[phi_1328_60..phi_1328_60 + phi_1328_60]; // return data not recovered
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (2376452955 == msg.sig) {
                                                                                        if (msg.value != 0) {
                                                                                            revert();
                                                                                        } else {
                                                                                            if (msg.data.length - 4 < 0) {
                                                                                                revert();
                                                                                            } else {
                                                                                                return address(storage_0);
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        if (2479169634 == msg.sig) {
                                                                                            if (msg.value != 0) {
                                                                                                revert();
                                                                                            } else {
                                                                                                if (msg.data.length - 4 < 64) {
                                                                                                    revert();
                                                                                                } else {
                                                                                                    var_146 = internal_36();
                                                                                                    return (storage_2[arg_0.0][address(var_146)], uint128(storage_2[arg_0.0][address(var_146)].m1), storage_2[arg_0.0][address(var_146)].m1 >> 128);
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (2845486473 == msg.sig) {
                                                                                                if (msg.value != 0) {
                                                                                                    revert();
                                                                                                } else {
                                                                                                    (var_147, var_148, var_149, var_150, var_151, var_152) = internal_16(msg.data.length);
                                                                                                    var_153 = keccak256(var_147 + 160);
                                                                                                    var_154 = internal_18(uint128(storage_3[var_153].m2) != 0, 585);
                                                                                                    var_155 = internal_19();
                                                                                                    internal_3(var_155, !var_154 ^ !var_153);
                                                                                                    var_156 = internal_20(1047);
                                                                                                    internal_21(var_148, var_152);
                                                                                                    if (var_156 != 0) {
                                                                                                        var_157 = keccak256(var_151 + 64);
                                                                                                        internal_22(storage[var_157] >> 128, storage[var_157] & phi_f6c_64, !var_154);
                                                                                                    } else {
                                                                                                        var_158 = keccak256(var_151 + 64);
                                                                                                        var_159 = internal_14(storage[var_158] >> 128, storage[var_158] & phi_f6c_64, phi_f71_63);
                                                                                                    }
                                                                                                    var_160 = keccak256(var_151 + 64);
                                                                                                    var_161 = internal_11(phi_f90_64, storage_3[var_160]);
                                                                                                    storage_3[var_160] = var_161;
                                                                                                    var_162 = internal_12(phi_fb1_64);
                                                                                                    var_163 = keccak256(var_151 + 64);
                                                                                                    var_164 = internal_13(var_163, 2278, var_162, storage[var_163] >> 128);
                                                                                                    var_165 = internal_12(phi_fbf_64);
                                                                                                    var_166 = keccak256(var_149 + 64);
                                                                                                    var_167 = internal_13(var_165, storage[var_166] & var_164);
                                                                                                    storage[var_166] = storage[var_166] | var_167 & var_164;
                                                                                                    emit Supply(indexed: phi_f6c_64, indexed: msg.sender, indexed: phi_f90_71);
                                                                                                    if (address(phi_f3e_61) != 0) {
                                                                                                        if (!extcodesize(msg.sender)) {
                                                                                                            revert();
                                                                                                        } else {
                                                                                                            var_168 = internal_25(address(phi_f3e_61), var_149, phi_101c_64, 132);
                                                                                                            var_169 = msg.sender.call(128, var_168 - 128);
                                                                                                            require(var_169 != 0);
                                                                                                            if (var_169 != 0) {
                                                                                                                internal_28(128);
                                                                                                                if (var_149 != 0) {
                                                                                                                    revert();
                                                                                                                } else {
                                                                                                                    var_30 = internal_29(phi_105a_65, address(this), msg.sender, mload(phi_105a_68) & phi_105a_64);
                                                                                                                    return mem[mload(phi_1070_65)..mload(phi_1070_65) + phi_1070_65]; // return data not recovered
                                                                                                                }
                                                                                                            } else {
                                                                                                                var_30 = internal_29(phi_105a_65, address(this), msg.sender, mload(phi_105a_68) & phi_105a_64);
                                                                                                                return mem[mload(phi_1070_65)..mload(phi_1070_65) + phi_1070_65]; // return data not recovered
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        var_30 = internal_29(phi_105a_65, address(this), msg.sender, mload(phi_105a_68) & phi_105a_64);
                                                                                                        return mem[mload(phi_1070_65)..mload(phi_1070_65) + phi_1070_65]; // return data not recovered
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                if (3028677560 == msg.sig) {
                                                                                                    if (msg.value != 0) {
                                                                                                        revert();
                                                                                                    } else {
                                                                                                        if (msg.data.length - 4 < 32) {
                                                                                                            revert();
                                                                                                        } else {
                                                                                                            return uint8(storage_5[arg_0.0]) != 0;
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    if (3639262392 == msg.sig) {
                                                                                                        if (msg.value != 0) {
                                                                                                            revert();
                                                                                                        } else {
                                                                                                            if (msg.data.length - 4 < 288) {
                                                                                                                revert();
                                                                                                            } else {
                                                                                                                var_170 = internal_5(msg.data.length);
                                                                                                                if (arg_1 - address(arg_1) != 0) {
                                                                                                                    revert();
                                                                                                                } else {
                                                                                                                    if (arg_4 > 18446744073709551615) {
                                                                                                                        revert();
                                                                                                                    } else {
                                                                                                                        (var_171, var_172) = internal_17(msg.data.length, 4 + arg_4);
                                                                                                                        var_173 = keccak256(var_170 + 160);
                                                                                                                        var_174 = internal_18(uint128(storage_3[var_173].m2) != 0, 585);
                                                                                                                        var_175 = internal_19();
                                                                                                                        internal_3(var_175, !var_173 ^ !var_174);
                                                                                                                        internal_21(0, arg_2);
                                                                                                                        var_176 = address(mload(arg_2 + 64)).staticcall.price();
                                                                                                                        require(var_176 != 0);
                                                                                                                        if (var_176 != 0) {
                                                                                                                            if (32 > returndatasize()) {
                                                                                                                            }
                                                                                                                            internal_10(phi_e5e_69, 128);
                                                                                                                            if (phi_e5e_69 < 32) {
                                                                                                                                revert();
                                                                                                                            } else {
                                                                                                                                label_0x617:
                                                                                                                                internal_42(phi_617_68, arg_1, 0, phi_617_61);
                                                                                                                                internal_2(128);
                                                                                                                                goto label_0x2f41;
                                                                                                                            }
                                                                                                                        } else {
                                                                                                                            goto label_0x617;
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        if (3760401218 == msg.sig) {
                                                                                                            if (msg.value != 0) {
                                                                                                                revert();
                                                                                                            } else {
                                                                                                                if (msg.data.length - 4 < 96) {
                                                                                                                    revert();
                                                                                                                } else {
                                                                                                                    var_177 = internal_0();
                                                                                                                    if (arg_0.2 > 18446744073709551615) {
                                                                                                                        revert();
                                                                                                                    } else {
                                                                                                                        (var_178, var_179) = internal_17(msg.data.length, 4 + arg_0.2);
                                                                                                                        var_180 = internal_33();
                                                                                                                        internal_3(var_180, arg_0.1 != 0);
                                                                                                                        emit FlashLoan(indexed: msg.sender, indexed: address(var_177), arg_0.1);
                                                                                                                        internal_48(arg_0.1, msg.sender, address(var_177));
                                                                                                                        if (!extcodesize(msg.sender)) {
                                                                                                                            revert();
                                                                                                                        } else {
                                                                                                                            var_181 = internal_25(var_179, var_178, arg_0.1, 132);
                                                                                                                            var_182 = msg.sender.call(128, var_181 - 128);
                                                                                                                            if (!var_182) {
                                                                                                                                revert();
                                                                                                                            } else {
                                                                                                                                if (var_182 != 0) {
                                                                                                                                    internal_28(128);
                                                                                                                                    if (false) {
                                                                                                                                        revert();
                                                                                                                                    } else {
                                                                                                                                        var_183 = internal_29(arg_0.1, address(this), msg.sender, address(var_177));
                                                                                                                                        return mem[phi_4bb_61..phi_4bb_61 + phi_4bb_61]; // return data not recovered
                                                                                                                                    }
                                                                                                                                } else {
                                                                                                                                    var_183 = internal_29(arg_0.1, address(this), msg.sender, address(var_177));
                                                                                                                                    return mem[phi_4bb_61..phi_4bb_61 + phi_4bb_61]; // return data not recovered
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        } else {
                                                                                                            if (3880491035 == msg.sig) {
                                                                                                                if (msg.value != 0) {
                                                                                                                    revert();
                                                                                                                } else {
                                                                                                                    if (msg.data.length - 4 < 32) {
                                                                                                                        revert();
                                                                                                                    } else {
                                                                                                                        var_184 = internal_0();
                                                                                                                        var_185 = internal_1(msg.sender == address(storage_0), 585);
                                                                                                                        var_186 = internal_4();
                                                                                                                        internal_3(var_185 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000, var_185 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000, var_184, storage_1, 0xffffffffffffffffffffffffffffffffffffffff, var_186, var_185 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 != storage_1);
                                                                                                                        storage_1 = 0 | phi_361_58;
                                                                                                                        emit SetFeeRecipient(indexed: phi_361_57);
                                                                                                                        return mem[phi_361_56..phi_361_56 + phi_361_56]; // return data not recovered
                                                                                                                    }
                                                                                                                }
                                                                                                            } else {
                                                                                                                if (4006518784 == msg.sig) {
                                                                                                                    if (msg.value != 0) {
                                                                                                                        revert();
                                                                                                                    } else {
                                                                                                                        if (msg.data.length - 4 < 64) {
                                                                                                                            revert();
                                                                                                                        } else {
                                                                                                                            var_187 = internal_0();
                                                                                                                            if (arg_0.1 - (arg_0.1 != 0) != 0) {
                                                                                                                                revert();
                                                                                                                            } else {
                                                                                                                                var_188 = internal_4();
                                                                                                                                goto label_0x249;
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                } else {
                                                                                                                    require(4072170446 == msg.sig);
                                                                                                                    if (msg.value != 0) {
                                                                                                                        revert();
                                                                                                                    } else {
                                                                                                                        if (msg.data.length - 4 < 32) {
                                                                                                                            revert();
                                                                                                                        } else {
                                                                                                                            var_189 = internal_0();
                                                                                                                            return uint8(storage_4[address(var_189)]) != 0;
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    revert();
}

// internal function at 0x3ab9
function internal_29(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_0 = internal_26(extcodesize(address(param_3)) != 0, 585);
    internal_6(mload(64));
    var_1 = param_2.call{value: param_1}.transferFrom();
    var_2 = internal_27();
    internal_2(mload(64));
    internal_3(mload(64), var_1);
    if (mload(var_2) != 0) {
        var_3 = internal_30(var_2 + mload(var_2) + 32, var_2 + 32);
    }
    internal_2(mload(64));
    if (!phi_2f41_3) {
        require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000);
        internal_44(0, mload(64), 0x8c379a000000000000000000000000000000000000000000000000000000000, mload(64), 32, mload(64), 32);
        return;
    } else {
        internal_31();
        return;
    }
}

