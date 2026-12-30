// decompiled by cfg-decompiler (CFG structuring pilot)

// storage:
bool storage_0; // slot 0, offset 0
bool storage_0_1; // slot 0, offset 1
mapping(address => mapping(uint256 => address)) storage_1; // slot 1, offset 0
uint112 storage_2; // slot 2, offset 0
uint32 storage_2_14; // slot 2, offset 14
uint256 storage_3; // slot 3, offset 0
uint32 storage_3_24; // slot 3, offset 24
mapping(address => mapping(address => uint256)) storage_4; // slot 4, offset 0
mapping(address => address) storage_5; // slot 5, offset 0
mapping(address => uint256) storage_6; // slot 6, offset 0
uint256 storage; // inferred from use

// events:
event Approval(address,address,uint256);
event Deposit(address,uint256);
event Transfer(address,address,uint256);

function func_009901b2(uint256 arg_0, uint256 arg_1) // selector 0x009901b2 {
    require(!msg.value);
    (var_0, var_1) = internal_0(msg.data.length, 4);
    require(var_1 >= block.timestamp);
    require(tx.origin == msg.sender);
    (var_2, var_3) = internal_2();
    require(var_0 <= storage_6[msg.sender]);
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transfer(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_0);
    require(var_4 != 0);
    var_5 = internal_7(mload(64) + returndatasize(), mload(64));
    if (!var_5) {
        internal_8();
    }
    var_6 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call.burn(msg.sender);
    require(var_6 != 0);
    (var_7, var_8) = internal_9(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
    var_9 = internal_10(1000000, var_8);
    require(var_7 == var_9);
    var_10 = internal_11(var_0, storage_6[msg.sender]);
    storage_6[msg.sender] = var_10;
    log(topics: [0x9b5b890a0f02029d8dd4178241ee58dc32dca7430928bfe0a9948e1ed64ae887, msg.sender], data: [var_0]); // event not recovered
    internal_12(msg.sender, 2 * var_7);
    return;
}

function name() view // selector 0x06fdde03 {
    require(!msg.value);
    var_0 = internal_22(mload(64), 64 + mload(64));
    return mem[64 + mload(64)..64 + mload(64) + var_0 - (64 + mload(64))]; // return data not recovered
}

function approve(address arg_0, uint256 arg_1) // selector 0x095ea7b3 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    var_2 = internal_26(var_0, var_1);
    return var_2 != 0;
}

function func_174c8ae8(uint256 arg_0) payable // selector 0x174c8ae8 {
    var_0 = internal_28(msg.data.length, 4);
    require(var_0 >= block.timestamp);
    require(tx.origin == msg.sender);
    (var_1, var_2) = internal_2();
    var_3 = internal_10(1000000, msg.value);
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_4 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call{value: var_3 * 1000000}.deposit();
    require(var_4 != 0);
    var_5 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), var_3 * 1000000);
    require(var_5 != 0);
    var_6 = internal_7(mload(64) + returndatasize(), mload(64));
    if (!var_6) {
        internal_8();
    }
    internal_29(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_3);
    var_7 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.mint(address(this));
    require(var_7 != 0);
    var_8 = internal_49(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
    storage_6[msg.sender] = var_8 + storage_6[msg.sender];
    log(topics: [0x16b33788edba7f1ceb7811fdcdee8a2b2de7e57f32a0c1116cfe0597e356c26c, msg.sender], data: [var_8]); // event not recovered
    internal_73(msg.sender, 2 * var_3);
    return;
}

function func_177cf9d8(address arg_0) view // selector 0x177cf9d8 {
    require(!msg.value);
    var_0 = internal_74(msg.data.length, 4);
    return storage_6[address(var_0)];
}

function totalSupply() view // selector 0x18160ddd {
    require(!msg.value);
    var_0 = internal_20(storage_3);
    var_1 = internal_65(storage_3);
    var_2 = internal_69(storage_3);
    var_3 = internal_66(storage_3);
    if (var_2 > 0) {
    }
    if (phi_dd4_8 != 0) {
        if (false) {
            internal_5();
        }
    }
    if (var_3 > 0) {
    }
    if (phi_e03_8 != 0) {
        if (false) {
            internal_5();
        }
    }
    var_4 = internal_16(storage_3);
    return mem[mload(64)..mload(64) + 32]; // return data not recovered
}

function func_1dc437b1(uint256 arg_0) payable // selector 0x1dc437b1 {
    var_0 = internal_28(msg.data.length, 4);
    internal_75(var_0);
    return;
}

function transferFrom(address arg_0, address arg_1, uint256 arg_2) // selector 0x23b872dd {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_77(msg.data.length, 4);
    internal_78(var_0, msg.sender, var_2);
    internal_29(var_0, var_1, var_2);
    return 1;
}

function func_2c8d1547(address arg_0) view // selector 0x2c8d1547 {
    require(!msg.value);
    var_0 = internal_74(msg.data.length, 4);
    return storage_1[var_0];
}

function withdraw(uint256 arg_0) payable // selector 0x2e1a7d4d {
    var_0 = internal_28(msg.data.length, 4);
    var_1 = internal_47(msg.sender);
    require(var_1 >= var_0);
    internal_80(var_0, 0);
    return;
}

function func_3072cf60() view // selector 0x3072cf60 {
    require(!msg.value);
    return uint8(storage_0) != 0;
}

function decimals() view // selector 0x313ce567 {
    require(!msg.value);
    return 12;
}

function func_39509351(address arg_0, uint256 arg_1) // selector 0x39509351 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    var_2 = internal_79(msg.sender, var_0);
    var_3 = internal_52(var_1, var_2);
    require(msg.sender != 0);
    require(address(var_0) != 0);
    storage_4[msg.sender][address(var_0)] = var_3;
    emit Approval(indexed: msg.sender, indexed: address(var_0), var_3);
    return 1;
}

function func_3af5c4bc(address arg_0) view // selector 0x3af5c4bc {
    require(!msg.value);
    var_0 = internal_74(msg.data.length, 4);
    var_1 = internal_13(var_0);
    if (0 - var_1 != 0) {
        var_2 = internal_20(storage_1[address(var_0)]);
    } else {
    }
    return phi_2c0_0;
}

function func_441a3e70(uint256 arg_0, uint256 arg_1) payable // selector 0x441a3e70 {
    (var_0, var_1) = internal_0(msg.data.length, 4);
    var_2 = internal_47(msg.sender);
    require(var_2 >= var_0);
    internal_80(var_0, var_1);
    return;
}

function func_54838293(uint256 arg_0, uint256 arg_1) // selector 0x54838293 {
    require(!msg.value);
    (var_0, var_1) = internal_0(msg.data.length, 4);
    require(var_1 >= block.timestamp);
    require(tx.origin == msg.sender);
    (var_2, var_3) = internal_2();
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transferFrom(msg.sender, address(this), var_0);
    require(var_4 != 0);
    var_5 = internal_7(mload(64) + returndatasize(), mload(64));
    storage_6[msg.sender] = var_0 + storage_6[msg.sender];
    log(topics: [0x16b33788edba7f1ceb7811fdcdee8a2b2de7e57f32a0c1116cfe0597e356c26c, msg.sender], data: [var_0]); // event not recovered
    var_6 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_6 != 0);
    var_7 = internal_49(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
    if (!var_7) {
        internal_5();
    }
    internal_73(msg.sender, uint112(2 * var_2) * var_0 / var_7);
    return;
}

function func_5d51abe8() // selector 0x5d51abe8 {
    require(!msg.value);
    if (uint8(storage_0 / 256) == 0) {
    }
    if (phi_10fc_2 == 0) {
        if (extcodesize(address(this)) == 0) {
        }
    }
    require(!phi_1117_2);
    storage_0 = 1 | ~255 & storage_0;
    if (uint8(storage_0 / 256) == 0) {
        storage_0 = 256 | ~65280 & storage_0;
    }
    if (uint8(storage_0 / 256) != 0) {
    } else {
        storage_0 = ~65280 & storage_0;
    }
    return;
}

function balanceOf(address arg_0) view // selector 0x70a08231 {
    require(!msg.value);
    var_0 = internal_74(msg.data.length, 4);
    if (address(var_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
        var_1 = internal_13(var_0);
        if (0 - var_1 != 0) {
            var_2 = internal_51(storage_1[address(var_0)], 128, 32);
            if (var_2 > 0) {
            }
            if (phi_2712_11 != 0) {
                var_3 = internal_20(storage_1[address(var_0)]);
                if (false) {
                    internal_5();
                }
            }
            var_4 = internal_52(phi_274a_10, uint64(storage_1[address(var_0)]));
        } else {
            internal_50(storage_1[address(var_0)]);
        }
        return mem[mload(64)..mload(64) + 32]; // return data not recovered
    } else {
        internal_48();
        goto phi_ae7_3; // unresolved dynamic jump
    }
    // unstructured: unresolved dynamic jump at block 0xae7 to phi_ae7_3
}

function func_8129fc1c() // selector 0x8129fc1c {
    require(!msg.value);
    internal_82(msg.sender, 120000000000000);
    internal_84();
    return;
}

function func_8bb12432() view // selector 0x8bb12432 {
    require(!msg.value);
    var_0 = internal_22(mload(64), mload(64));
    return mem[mload(64)..mload(64) + var_0 - mload(64)]; // return data not recovered
}

function func_8bdcb645(uint256 arg_0, uint256 arg_1) // selector 0x8bdcb645 {
    require(!msg.value);
    (var_0, var_1) = internal_0(msg.data.length, 4);
    require(var_1 >= block.timestamp);
    require(tx.origin == msg.sender);
    (var_2, var_3) = internal_2();
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transfer(msg.sender, var_0);
    require(var_4 != 0);
    var_5 = internal_7(mload(64) + returndatasize(), mload(64));
    var_6 = internal_11(var_0, storage_6[msg.sender]);
    storage_6[msg.sender] = var_6;
    log(topics: [0x9b5b890a0f02029d8dd4178241ee58dc32dca7430928bfe0a9948e1ed64ae887, msg.sender], data: [var_0]); // event not recovered
    var_7 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_7 != 0);
    var_8 = internal_49(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
    if (!var_8) {
        internal_5();
    }
    var_9 = internal_13(msg.sender);
    require(var_9 > 0);
    var_10 = internal_15(storage_1[msg.sender], block.timestamp);
    var_11 = internal_20(var_10);
    require(var_11 >= uint64(uint112(2 * var_2) * var_0 / var_8));
    var_12 = internal_20(var_10);
    var_13 = internal_21(var_10, var_12 - uint64(uint112(2 * var_2) * var_0 / var_8));
    storage_1[msg.sender] = var_13;
    return;
}

function func_92fc46f3(address arg_0, uint256 arg_1) view // selector 0x92fc46f3 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    var_2 = keccak256(abi.encode(var_1, 1 + __mapslot(address(var_0), 1)));
    return (address(storage[var_2]), storage[var_2].m1);
}

function symbol() view // selector 0x95d89b41 {
    require(!msg.value);
    var_0 = internal_22(mload(64), 64 + mload(64));
    return mem[64 + mload(64)..64 + mload(64) + var_0 - (64 + mload(64))]; // return data not recovered
}

function func_a457c2d7(address arg_0, uint256 arg_1) // selector 0xa457c2d7 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    var_2 = internal_79(msg.sender, var_0);
    require(var_2 >= var_1);
    require(msg.sender != 0);
    require(address(var_0) != 0);
    storage_4[msg.sender][address(var_0)] = var_2 - var_1;
    emit Approval(indexed: msg.sender, indexed: address(var_0), var_2 - var_1);
    return 1;
}

function transfer(address arg_0, uint256 arg_1) // selector 0xa9059cbb {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    require(msg.sender != 0);
    require(address(var_0) != 0);
    if (0 - uint64(var_1) != 0) {
        if (msg.sender - address(var_0) != 0) {
            internal_30(msg.sender, var_0, uint64(var_1));
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                }
            }
            if (!phi_1c67_8) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_2 = internal_13(msg.sender);
                    if (var_2 <= 0) {
                        if (address(var_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_3 = internal_13(var_0);
                            if (var_3 <= 0) {
                                internal_58(msg.sender, var_0, uint64(var_1));
                            } else {
                                var_4 = internal_56(msg.sender, var_0, storage_1[address(var_0)], uint64(var_1));
                                storage_1[address(var_0)] = var_4;
                            }
                        } else {
                            var_5 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(var_1));
                        }
                        label_0x1ff4:
                        var_6 = internal_61(msg.sender, var_0);
                        if (phi_2000_9 > 0) {
                            if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_7 = internal_13(msg.sender);
                                if (phi_3970_14 <= 0) {
                                    var_8 = internal_63(storage_3, block.timestamp, uint64(var_1));
                                } else {
                                    var_9 = internal_68(storage_3, block.timestamp);
                                    var_10 = internal_20(phi_425c_18);
                                    var_11 = internal_11(uint64(var_1), phi_426b_20);
                                    var_12 = internal_72(phi_292f_14, block.timestamp, uint64(var_1), 0, 4588, phi_292f_19, phi_292f_20, 0, 3795, phi_292f_19, 64, phi_292f_20);
                                    label_0x395e:
                                }
                            } else {
                                var_13 = internal_16(storage_3);
                                var_14 = internal_11(uint64(var_1), phi_394d_15);
                                var_15 = internal_6(storage_3, phi_3957_14);
                                goto label_0x395e;
                            }
                            if (address(var_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_16 = internal_13(var_0);
                                if (phi_39ef_14 <= 0) {
                                    var_17 = internal_70(phi_398f_12, block.timestamp, uint64(var_1));
                                } else {
                                    var_18 = internal_68(phi_398f_12, block.timestamp);
                                    var_19 = internal_20(phi_2871_18);
                                    var_20 = internal_21(phi_287e_14, uint64(var_1) + phi_287e_19);
                                    label_0x39dd:
                                }
                            } else {
                                var_21 = internal_16(phi_398f_12);
                                var_22 = internal_6(phi_398f_12, uint64(var_1) + phi_39d5_15);
                                goto label_0x39dd;
                            }
                            storage_3 = phi_3a0e_12;
                        }
                        label_0x1b1f:
                        emit Transfer(indexed: msg.sender, indexed: address(var_0), uint64(var_1));
                        label_0xae7:
                        goto phi_ae7_24; // unresolved dynamic jump
                    } else {
                        var_23 = internal_15(storage_1[msg.sender], block.timestamp);
                        var_24 = internal_16(var_23);
                        if (var_24 >= uint64(var_1)) {
                            var_25 = internal_16(var_23);
                            var_26 = internal_6(var_23, var_25 - uint64(var_1));
                            var_27 = internal_13(var_0);
                            if (var_27 <= 0) {
                                if (address(var_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                    label_0x1f42:
                                    storage_1[msg.sender] = phi_1f42_9;
                                    goto label_0x1ff4;
                                } else {
                                    var_28 = internal_20(var_26);
                                    var_29 = internal_52(uint64(var_1), var_28);
                                    var_30 = internal_21(var_26, var_29);
                                    (var_31, var_32, var_33) = internal_18(storage_1[address(var_0)]);
                                    if (var_33 <= 10) {
                                        if (var_33 <= 20) {
                                            if (var_33 <= 30) {
                                                if (var_33 <= 40) {
                                                    if (var_33 <= 50) {
                                                        if (var_33 <= 60) {
                                                            label_0x2be6:
                                                            require(var_32 < 4294967295);
                                                            var_34 = keccak256(abi.encode(var_32, 1 + __mapslot(address(var_0), 1)));
                                                            storage[var_34] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_34];
                                                            storage[var_34].m1 = uint64(uint64(var_1));
                                                            var_35 = internal_54(storage_1[address(var_0)], var_32 + 1);
                                                            var_36 = internal_55(var_35, uint64(uint64(var_1)));
                                                            label_0x1ed2:
                                                            storage_1[address(var_0)] = phi_1ed2_11;
                                                            goto label_0x1f42;
                                                        } else {
                                                            require(uint64(uint64(var_1)) > 1000000000000);
                                                            goto label_0x2be6;
                                                        }
                                                    } else {
                                                        require(uint64(uint64(var_1)) > 10000000000);
                                                        label_0x2a9d:
                                                        goto label_0x2be6;
                                                    }
                                                } else {
                                                    require(uint64(uint64(var_1)) > 100000000);
                                                    goto label_0x2a9d;
                                                }
                                            } else {
                                                require(uint64(uint64(var_1)) > 1000000);
                                                goto label_0x2a9d;
                                            }
                                        } else {
                                            require(uint64(uint64(var_1)) > 10000);
                                            goto label_0x2a9d;
                                        }
                                    } else {
                                        require(uint64(uint64(var_1)) > 100);
                                        goto label_0x2a9d;
                                    }
                                }
                            } else {
                                var_37 = internal_15(uint64(var_1), 7612, storage_1[address(var_0)], block.timestamp);
                                goto label_0x1ed2;
                            }
                        } else {
                            label_0x44b4:
                            internal_23(0x8c379a000000000000000000000000000000000000000000000000000000000, 4 + mload(64) + 32 + 32, mload(64) + 32);
                            goto phi_44a0_14; // unresolved dynamic jump
                        }
                    }
                } else {
                    var_38 = internal_13(var_0);
                    if (var_38 <= 0) {
                        var_39 = internal_53(__mapslot(address(var_0), 1), storage_1[address(var_0)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(var_1));
                        storage_1[address(var_0)] = var_39;
                    } else {
                        var_40 = internal_15(storage_1[address(var_0)], block.timestamp);
                        var_41 = internal_55(var_40, uint64(var_1));
                        storage_1[address(var_0)] = var_41;
                    }
                    goto label_0x1ff4;
                }
            } else {
                var_42 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_42 != 0);
                var_43 = internal_49(mload(64) + returndatasize(), mload(64));
                require(var_43 > 0x4e1003b28d9280000);
                goto label_0x1d49;
            }
        } else {
            var_44 = internal_47(msg.sender);
            if (var_44 >= uint64(var_1)) {
                if (address(this) != msg.sender) {
                }
                if (!phi_295c_12) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(var_0) != 0) {
                            var_45 = internal_31(msg.sender);
                            if (var_45 <= 0) {
                                var_46 = internal_31(var_0);
                                if (var_46 <= 0) {
                                    label_0x14cd:
                                    goto label_0x1b1f;
                                } else {
                                    var_47 = internal_34(storage_5[address(var_0)]);
                                    if (var_47 == block.timestamp) {
                                        (var_48, var_49, var_50, var_51) = internal_35(storage_5[address(var_0)]);
                                        if (tx.origin - address(var_48) != 0) {
                                            require(1 == var_51);
                                            label_0x42f9:
                                            var_52 = internal_39(address(phi_42f9_22), phi_42f9_23);
                                            var_53 = internal_40(phi_430d_27, phi_430d_24);
                                            var_54 = internal_42(phi_4319_27, phi_4319_25);
                                            storage_5[address(phi_4325_21)] = phi_4325_27;
                                            goto phi_42f9_20; // unresolved dynamic jump
                                        } else {
                                            if (1 - var_51 != 0) {
                                                label_0x46df:
                                                require(phi_46df_26 - uint64(var_1) <= phi_46df_26, Panic(17));
                                                goto label_0xae7;
                                            } else {
                                                goto label_0x42f9;
                                            }
                                        }
                                    } else {
                                        goto label_0x42f9;
                                    }
                                }
                            } else {
                                var_55 = internal_34(storage_5[msg.sender]);
                                if (var_55 == block.timestamp) {
                                    (var_56, var_57, var_58, var_59) = internal_35(storage_5[msg.sender]);
                                    if (tx.origin - address(var_56) != 0) {
                                        require(!var_59);
                                        goto label_0x42f9;
                                    } else {
                                        if (0 - var_59 != 0) {
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_56, var_57, var_58 + uint64(var_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    goto label_0x42f9;
                                }
                            }
                        } else {
                            var_60 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (var_60 == block.timestamp) {
                                (var_61, var_62, var_63, var_64) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                                if (tx.origin - address(var_61) != 0) {
                                    require(1 == var_64);
                                    goto label_0x42f9;
                                } else {
                                    if (1 - var_64 != 0) {
                                        var_65 = internal_11(uint64(var_1), var_63);
                                    } else {
                                    }
                                    goto label_0x42f9;
                                }
                            } else {
                                goto label_0x42f9;
                            }
                        }
                    } else {
                        var_66 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                        if (var_66 == block.timestamp) {
                            (var_67, var_68, var_69, var_70) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (tx.origin - address(var_67) != 0) {
                                require(!var_70);
                                goto label_0x42f9;
                            } else {
                                if (0 - var_70 != 0) {
                                    require(var_69 >= uint64(var_1));
                                    var_71 = internal_11(uint64(var_1), var_69);
                                    goto label_0x42f9;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_67, var_68, var_69 + uint64(var_1), 0);
                                    internal_62(msg.sender, var_0, uint64(var_1));
                                    goto label_0x1b1f;
                                }
                            }
                        } else {
                            goto label_0x42f9;
                        }
                    }
                } else {
                    goto label_0x1b1f;
                }
            } else {
                goto label_0x44b4;
            }
        }
    } else {
        internal_30(msg.sender, var_0, uint64(var_1));
        goto label_0x1b1f;
    }
    // unstructured: unresolved dynamic jump at block 0x44a0 to phi_44a0_14
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_19
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_19
    // unstructured: unresolved dynamic jump at block 0xae7 to phi_ae7_24
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_42f9_20
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_42f9_20
    // unstructured: block 0x23e not structured
    // unstructured: block 0x267 not structured
    // unstructured: block 0xed3 not structured
    // unstructured: block 0xef9 not structured
}

function func_b1ba3cb6(uint256 arg_0, uint256 arg_1) payable // selector 0xb1ba3cb6 {
    (var_0, var_1) = internal_0(msg.data.length, 4);
    require(var_1 >= block.timestamp);
    internal_75(var_0);
    return;
}

function deposit() payable // selector 0xd0e30db0 {
    if (0 - msg.value != 0) {
        require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
        var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call{value: msg.value}.deposit();
        require(var_0 != 0);
        var_1 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), msg.value);
        require(var_1 != 0);
        var_2 = internal_7(mload(64) + returndatasize(), mload(64));
        var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1));
        require(var_3 != 0);
        var_4 = internal_49(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
        if (false) {
            internal_5();
        }
        var_5 = internal_6(storage_3, var_4 / 1000000);
        storage_3 = var_5;
        require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
        var_6 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
        require(var_6 != 0);
        if (false) {
            internal_5();
        }
        internal_82(msg.sender, msg.value / 1000000);
        emit Deposit(indexed: msg.sender, msg.value);
        return;
    } else {
        return;
    }
}

function allowance(address arg_0, address arg_1) view // selector 0xdd62ed3e {
    require(!msg.value);
    (var_0, var_1) = internal_86(msg.data.length, 4);
    return storage_4[address(var_0)][address(var_1)];
}

function func_f7ff7d40() view // selector 0xf7ff7d40 {
    require(!msg.value);
    require(0 < 4, Panic(33));
    return 0;
}

function sync() // selector 0xfff6cae9 {
    require(!msg.value);
    (var_0, var_1) = internal_2();
    return (uint112(var_0), uint112(var_1));
}

// internal function at 0x4442
function internal_0(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    return (calldataload(param_1), calldataload(in2 + 32));
}

// internal function at 0x4631
function internal_1(uint256 param_0) internal returns (uint256) {
    return (96 + in1);
}

// internal function at 0x4705
function internal_4(uint256 param_0) internal returns (uint256) {
    require(mload(param_0) == uint112(mload(param_0)));
    return (mload(param_0));
}

// internal function at 0x4721
function internal_3(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    var_0 = internal_4(param_1);
    var_1 = internal_4(param_1 + 32);
    require(mload(param_1 + 64) == uint32(mload(param_1 + 64)));
    return (var_0, var_1, mload(param_1 + 64));
}

// internal function at 0x461b
function internal_5() internal {
    revert(Panic(18));
}

// internal function at 0x1666
function internal_6(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return ((param_1 & 9223372036854775807) + ((~0 ^ 9223372036854775807) & param_0));
}

// internal function at 0x14fd
function internal_2() internal returns (uint256, uint256) {
    var_0 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
    require(var_0 != 0);
    (var_1, var_2, var_3) = internal_3(mload(64) + returndatasize(), mload(64));
    if (false) {
        internal_5();
    }
    if (uint112(var_1) - uint112(uint112(var_2) / 1000000) != 0) {
        var_4 = internal_6(storage_3, uint112(uint112(var_2) / 1000000));
        storage_3 = var_4;
        require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
        var_5 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
        require(var_5 != 0);
        return (uint112(var_2) / 1000000, var_2);
    } else {
        return (uint112(var_2) / 1000000, var_2);
    }
}

// internal function at 0x45e0
function internal_7(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(mload(param_1) == mload(param_1) != 0);
    return (mload(param_1));
}

// internal function at 0x466d
function internal_8() internal {
    revert(Panic(1));
}

// internal function at 0x4683
function internal_9(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    return (mload(param_1), mload(in2 + 32));
}

// internal function at 0x46bd
function internal_10(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 != 0, Panic(18));
    return (in2 / in3);
}

// internal function at 0x46df
function internal_11(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_1 - param_0 <= param_1, Panic(17));
    return (param_1 - param_0);
}

// internal function at 0x47b4
function internal_14(uint256 param_0) internal returns (uint256) {
    if (mload(param_0) < 3) {
    }
    return (phi_47e3_0);
}

// internal function at 0x23e2
function internal_13(uint256 param_0) internal returns (uint256) {
    if (0 - extcodesize(param_0) != 0) {
        if (23 - extcodesize(param_0) != 0) {
            return (0);
        } else {
            var_0 = internal_14(mload(64));
            if (0xef01000000000000000000000000000000000000000000000000000000000000 - (var_0 & ~0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) != 0) {
                return (0);
            } else {
                return (1);
            }
        }
    } else {
        return (1);
    }
}

// internal function at 0x20e2
function internal_16(uint256 param_0) internal returns (uint256) {
    return (param_0 & 9223372036854775807);
}

// internal function at 0x3abc
function internal_17(uint256 param_0) internal returns (uint256) {
    return (uint32(param_0 >> 128));
}

// internal function at 0x3ace
function internal_18(uint256 param_0) internal returns (uint256, uint256, uint256) {
    require(uint32(param_0 >> 192) < 4294967295);
    require(uint32(param_0 >> 160) <= uint32(param_0 >> 192));
    return (uint32(param_0 >> 160), uint32(param_0 >> 192), uint32(param_0 >> 192) - uint32(param_0 >> 160));
}

// internal function at 0x3b5c
function internal_19(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return ((uint32(param_1) << 128) + ((~0 ^ 0xffffffff00000000000000000000000000000000) & param_0));
}

// internal function at 0x2098
function internal_20(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    return (param_2 >> 64 & 9223372036854775807);
}

// internal function at 0x2895
function internal_15(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    var_0 = internal_16(param_2);
    var_1 = internal_17(param_2);
    (var_2, var_3, var_4) = internal_18(param_2);
    if (var_3 <= 0) {
        if (var_1 != 0) {
        }
        if (phi_28d5_4 != 0) {
            var_5 = internal_20(param_2);
            if (false) {
                internal_5();
            }
            var_6 = internal_6(param_2, var_5 * (param_3 - var_1) / 1577880000 + var_0 + (param_3 - var_1) * var_0 / 1051920000);
        }
    }
    var_7 = internal_19(phi_291b_0, phi_291b_1);
    return (var_7);
}

// internal function at 0x292f
function internal_21(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (((param_1 & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & param_0));
}

// internal function at 0x1849
function internal_12(uint256 param_0, uint256 param_1) internal {
    var_0 = internal_13(param_0);
    require(var_0 > 0);
    var_1 = internal_15(storage_1[address(param_0)], block.timestamp);
    var_2 = internal_20(var_1);
    require(var_2 >= uint64(in2));
    var_3 = internal_20(var_1);
    var_4 = internal_21(var_1, var_3 - uint64(in2));
    storage_1[address(param_0)] = var_4;
    return;
}

// internal function at 0x4464
function internal_23(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    while (phi_4467_0 < param_0) {
    }
    return;
}

// internal function at 0x44b4
function internal_22(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_23(mload(param_0), param_1 + 32 + 32, param_0 + 32);
    return (32 + (~31 & 31 + mload(param_0)) + param_1 + 32);
}

// internal function at 0x44c7
function internal_25(uint256 param_0) internal {
    require(param_0 == address(param_0));
    return;
}

// internal function at 0x44dc
function internal_24(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    internal_25(calldataload(param_1));
    return (calldataload(param_1), calldataload(32 + in2));
}

// internal function at 0x1916
function internal_27(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(address(param_0) != 0);
    require(address(param_1) != 0);
    storage_4[address(param_0)][address(param_1)] = param_2;
    emit Approval(indexed: address(param_0), indexed: address(param_1), param_2);
    return;
}

// internal function at 0xad6
function internal_26(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_27(msg.sender, param_0, param_1);
    return (1);
}

// internal function at 0x4508
function internal_28(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    return (calldataload(in2));
}

// internal function at 0x48f1
function internal_32(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_23(mload(param_0), param_1, param_0 + 32);
    return (mload(param_0) + in2);
}

// internal function at 0x490d
function internal_33(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(mload(param_1) == address(mload(param_1)));
    return (mload(param_1));
}

// internal function at 0x3e93
function internal_31(uint256 param_0) internal returns (uint256) {
    var_0 = internal_13(param_0);
    if (var_0 <= 0) {
        var_1 = internal_32(mload(64), mload(64) + 36);
        var_2 = address(param_0).staticcall(mload(64) + 36, var_1 - (mload(64) + 36));
        if (returndatasize() == 0) {
        } else {
        }
        if (var_2 != 0) {
        }
        if (!phi_3f44_3) {
            var_3 = internal_33(32 + phi_3f30_4 + mload(phi_3f30_4), 32 + phi_3f30_4);
            if (address(var_3) - address(address(this)) != 0) {
                var_4 = internal_32(mload(64), mload(64) + 36);
                var_5 = address(param_0).staticcall(mload(64) + 36, var_4 - (mload(64) + 36));
                if (returndatasize() == 0) {
                } else {
                }
                if (var_5 != 0) {
                }
                if (!phi_401c_3) {
                    var_6 = internal_33(32 + phi_4007_4 + mload(phi_4007_4), 32 + phi_4007_4);
                    if (address(var_6) - address(address(this)) != 0) {
                        return (0);
                    } else {
                        return (1);
                    }
                } else {
                    return (0);
                }
            } else {
                return (1);
            }
        } else {
            return (0);
        }
    } else {
        return (0);
    }
}

// internal function at 0x42e7
function internal_34(uint256 param_0) internal returns (uint256) {
    return (uint32(param_0 >> 160));
}

// internal function at 0x4401
function internal_36(uint256 param_0) internal returns (uint256) {
    return (~0 + 2 ** 160 & param_0);
}

// internal function at 0x440f
function internal_37(uint256 param_0) internal returns (uint256) {
    return (param_0 >> 192 & 9223372036854775807);
}

// internal function at 0x4425
function internal_38(uint256 param_0) internal returns (uint256) {
    return ((~0 + 2 ** 1 << 255 & param_0) >> 255);
}

// internal function at 0x4349
function internal_35(uint256 param_0) internal returns (uint256, uint256, uint256, uint256) {
    var_0 = internal_36(param_0);
    var_1 = internal_34(param_0);
    var_2 = internal_37(param_0);
    var_3 = internal_38(param_0);
    return (var_0, var_1, var_2, var_3);
}

// internal function at 0x4242
function internal_39(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return ((uint32(param_1) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & param_0));
}

// internal function at 0x43e3
function internal_40(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (((param_1 & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & param_0));
}

// internal function at 0x46a7
function internal_44() internal {
    revert(Panic(17));
}

// internal function at 0x4801
function internal_45(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    while (phi_4806_0 > 1) {
        if (phi_480f_3 > ~0 / phi_480f_3) {
            internal_44();
        }
        if (phi_4822_0 & 1 != 0) {
        }
    }
    return (phi_483c_2, phi_483c_3);
}

// internal function at 0x48e5
function internal_43(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (param_0 != 0) {
        if (param_1 != 0) {
            if (param_1 == 1) {
            } else {
                if (param_1 == 2) {
                    if (param_0 > 255) {
                        internal_44();
                    }
                    return (phi_ed3_1);
                } else {
                    if (!((param_1 < 11) & (param_0 < 78) | (param_1 < 307) & (param_0 < 32))) {
                        (var_0, var_1) = internal_45(param_0, param_1);
                        if (var_0 > ~0 / var_1) {
                            internal_44();
                        }
                    } else {
                        return (phi_ed3_1);
                    }
                }
            }
        } else {
            return (phi_ed3_1);
        }
    } else {
        return (phi_ed3_1);
    }
    return (phi_ed3_1);
}

// internal function at 0x43f1
function internal_42(uint256 param_0, uint256 param_1) internal returns (uint256) {
    var_0 = internal_43(1, 2);
    require(param_1 < var_0);
    return ((param_1 << 255) + ((~0 + var_0 << 255 ^ ~0) & param_0));
}

// internal function at 0x42f9
function internal_41(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal {
    var_0 = internal_39(address(param_1), param_2);
    var_1 = internal_40(var_0, param_3);
    var_2 = internal_42(var_1, param_4);
    storage_5[address(in8)] = var_2;
    return;
}

// internal function at 0x3cb3
function internal_46(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_0 = internal_39(address(param_1), param_2);
    var_1 = internal_40(var_0, param_3);
    var_2 = internal_42(var_1, 1);
    storage_5[address(in6)] = var_2;
    return;
}

// internal function at 0x293d
function internal_30(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    if (address(this) != address(param_0)) {
    }
    if (!phi_295c_0) {
        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_0) != 0) {
            if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_1) != 0) {
                var_0 = internal_31(param_0);
                if (var_0 <= 0) {
                    var_1 = internal_31(param_1);
                    if (var_1 <= 0) {
                        return;
                    } else {
                        var_2 = internal_34(storage_5[address(param_1)]);
                        if (var_2 == block.timestamp) {
                            (var_3, var_4, var_5, var_6) = internal_35(storage_5[address(param_1)]);
                            if (tx.origin - address(var_3) != 0) {
                                require(1 == var_6);
                                label_0x42f9:
                                var_7 = internal_39(address(phi_42f9_10), phi_42f9_11);
                                var_8 = internal_40(phi_430d_15, phi_430d_12);
                                var_9 = internal_42(phi_4319_15, phi_4319_13);
                                storage_5[address(phi_4325_9)] = phi_4325_15;
                                goto phi_42f9_8; // unresolved dynamic jump
                            } else {
                                if (1 - var_6 != 0) {
                                    label_0x46df:
                                    require(phi_46df_14 - param_2 <= phi_46df_14, Panic(17));
                                    goto phi_ae7_12; // unresolved dynamic jump
                                } else {
                                    goto label_0x42f9;
                                }
                            }
                        } else {
                            goto label_0x42f9;
                        }
                    }
                } else {
                    var_10 = internal_34(storage_5[address(param_0)]);
                    if (var_10 == block.timestamp) {
                        (var_11, var_12, var_13, var_14) = internal_35(storage_5[address(param_0)]);
                        if (tx.origin - address(var_11) != 0) {
                            require(!var_14);
                            goto label_0x42f9;
                        } else {
                            if (0 - var_14 != 0) {
                                goto label_0x46df;
                            } else {
                                internal_41(param_0, var_11, var_12, var_13 + param_2, 0);
                                return;
                            }
                        }
                    } else {
                        goto label_0x42f9;
                    }
                }
            } else {
                var_15 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                if (var_15 == block.timestamp) {
                    (var_16, var_17, var_18, var_19) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                    if (tx.origin - address(var_16) != 0) {
                        require(1 == var_19);
                        goto label_0x42f9;
                    } else {
                        if (1 - var_19 != 0) {
                            var_20 = internal_11(param_2, var_18);
                        } else {
                        }
                        goto label_0x42f9;
                    }
                } else {
                    goto label_0x42f9;
                }
            }
        } else {
            var_21 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
            if (var_21 == block.timestamp) {
                (var_22, var_23, var_24, var_25) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                if (tx.origin - address(var_22) != 0) {
                    require(!var_25);
                    goto label_0x42f9;
                } else {
                    if (0 - var_25 != 0) {
                        require(var_24 >= param_2);
                        var_26 = internal_11(param_2, var_24);
                        goto label_0x42f9;
                    } else {
                        internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_22, var_23, var_24 + param_2, 0);
                        return;
                    }
                }
            } else {
                goto label_0x42f9;
            }
        }
    } else {
        return;
    }
}

// internal function at 0x4602
function internal_49(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    return (mload(in2));
}

// internal function at 0x2604
function internal_48() internal {
    if (uint32(storage_2 >> 112) == block.timestamp) {
        var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
        require(var_0 != 0);
        var_1 = internal_49(mload(64) + returndatasize(), mload(64));
        require(uint112(var_1) >= uint112(storage_2));
        return;
    } else {
        return;
    }
}

// internal function at 0x26da
function internal_50(uint256 param_0) internal {
    goto phi_ae7_1; // unresolved dynamic jump
}

// internal function at 0x3a16
function internal_51(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    return ((~0 + 2 ** param_2 << param_2 & param_0) >> param_1);
}

// internal function at 0x46f2
function internal_52(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_1 <= param_0 + param_1, Panic(17));
    return (param_0 + param_1);
}

// internal function at 0x116b
function internal_47(uint256 param_0) internal returns (uint256) {
    if (address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
        var_0 = internal_13(param_0);
        if (0 - var_0 != 0) {
            var_1 = internal_51(storage_1[address(param_0)], 128, 32);
            if (var_1 > 0) {
            }
            if (phi_2712_9 != 0) {
                var_2 = internal_20(storage_1[address(param_0)]);
                if (false) {
                    internal_5();
                }
            }
            var_3 = internal_52(phi_274a_8, uint64(storage_1[address(param_0)]));
        } else {
            internal_50(storage_1[address(param_0)]);
        }
        return (phi_11ec_3);
    } else {
        internal_48();
        goto phi_ae7_1; // unresolved dynamic jump
    }
}

// internal function at 0x4210
function internal_54(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return ((uint32(param_1) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & param_0));
}

// internal function at 0x2a20
function internal_55(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return ((uint64(param_1) + (param_1 & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & param_1));
}

// internal function at 0x2a43
function internal_53(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    (var_0, var_1, var_2) = internal_18(param_2);
    if (var_2 <= 10) {
        if (var_2 <= 20) {
            if (var_2 <= 30) {
                if (var_2 <= 40) {
                    if (var_2 <= 50) {
                        if (var_2 <= 60) {
                            label_0x2be6:
                            require(var_1 < 4294967295);
                            var_3 = keccak256(abi.encode(var_1, 1 + param_1));
                            storage[var_3] = address(param_3) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_3];
                            storage[var_3].m1 = uint64(param_3);
                            var_4 = internal_54(param_2, var_1 + 1);
                            var_5 = internal_55(var_4, uint64(param_3));
                            return (var_5);
                        } else {
                            require(uint64(param_3) > 1000000000000);
                            goto label_0x2be6;
                        }
                    } else {
                        require(uint64(param_3) > 10000000000);
                        label_0x2a9d:
                        goto label_0x2be6;
                    }
                } else {
                    require(uint64(param_3) > 100000000);
                    goto label_0x2a9d;
                }
            } else {
                require(uint64(param_3) > 1000000);
                goto label_0x2a9d;
            }
        } else {
            require(uint64(param_3) > 10000);
            goto label_0x2a9d;
        }
    } else {
        require(uint64(param_3) > 100);
        goto label_0x2a9d;
    }
}

// internal function at 0x421e
function internal_57(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (((param_1 & 9223372036854775807) - uint64(param_1) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & param_1));
}

// internal function at 0x2c8f
function internal_56(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
    }
    require(phi_2cd9_1 != 0);
    (var_1, var_2, var_3) = internal_18(storage_1[address(param_0)]);
    require(var_1 < var_2);
    var_4 = internal_16(storage_1[address(param_0)]);
    if (var_4 >= uint64(in4)) {
        var_5 = internal_57(storage_1[address(param_0)], uint64(in4));
        while (true) {
            if (phi_2dd1_7 >= phi_2dd1_6) {
                label_0x315c:
                require(!phi_315c_8);
                if (phi_3190_7 != phi_3190_5) {
                    var_6 = internal_39(phi_3198_4, phi_3198_7);
                }
                storage[phi_31a4_3] = phi_31a4_4;
                if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_7 = internal_15(phi_31dc_1, 7612, phi_31dc_0, block.timestamp);
                }
                return (phi_31ec_0);
            } else {
                var_8 = keccak256(abi.encode(phi_2dda_7, phi_2dda_3 + 1));
                if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != address(storage[var_8])) {
                    var_9 = internal_13(mload(phi_2e3d_9));
                }
                require(phi_2e4e_10 != 0);
                if (mload(32 + phi_2e4e_9) <= phi_2e83_8) {
                    if (mload(32 + phi_2e4e_9) - phi_2f88_8 != 0) {
                        if (address(mload(phi_2e4e_9)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            }
                            if (!phi_30fd_10) {
                                internal_12(mload(phi_30fd_9), mload(32 + phi_30fd_9));
                            } else {
                                var_10 = internal_20(phi_3103_8, 12122, phi_3103_0);
                            }
                        }
                        var_11 = keccak256(abi.encode(phi_3128_7, 1 + phi_3128_3));
                        storage[var_11] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_11];
                        storage[var_11].m1 = 0;
                        continue;
                    } else {
                        if (address(mload(phi_2e4e_9)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            }
                            if (!phi_301e_10) {
                                internal_12(mload(phi_301e_9), phi_3037_8);
                            } else {
                                var_12 = internal_20(phi_3024_8, 12122, phi_3024_0);
                            }
                        }
                        var_13 = keccak256(abi.encode(phi_3043_7, 1 + phi_3043_3));
                        storage[var_13] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_13];
                        storage[var_13].m1 = 0;
                        goto label_0x315c;
                    }
                } else {
                    var_14 = keccak256(abi.encode(phi_2e90_7, 1 + phi_2e90_3));
                    storage[var_14] = address(mload(phi_2e4e_9)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_14];
                    storage[var_14].m1 = mload(32 + phi_2e4e_9) - phi_2e90_8;
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 == address(mload(phi_2e4e_9))) {
                        label_0x2f7e:
                        goto label_0x315c;
                    } else {
                        if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                        }
                        if (!phi_2f48_10) {
                            internal_12(mload(phi_2f48_9), phi_2f72_8);
                            goto label_0x2f7e;
                        } else {
                            var_15 = internal_20(phi_2f4e_0);
                            var_16 = internal_11(phi_2f5a_11, var_15);
                            label_0xed3:
                            goto phi_ed3_10; // unresolved dynamic jump
                        }
                    }
                }
            }
        }
        revert();
    } else {
        internal_23(0x8c379a000000000000000000000000000000000000000000000000000000000, 4 + mload(64) + 32 + 32, mload(64) + 32);
        goto label_0xed3;
    }
}

// internal function at 0x4771
function internal_59() internal {
    revert(Panic(65));
}

// internal function at 0x47eb
function internal_60() internal {
    revert(Panic(50));
}

// internal function at 0x31fb
function internal_58(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
    }
    require(phi_3243_0 != 0);
    if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_1 = internal_13(param_1);
    }
    require(phi_32c0_0 != 0);
    (var_2, var_3, var_4) = internal_18(storage_1[address(param_0)]);
    require(var_2 < var_3);
    var_5 = internal_16(storage_1[address(param_0)]);
    if (var_5 >= uint64(in3)) {
        storage_1[address(param_0)] = storage_1[address(param_0)] - uint64(in3);
        if (var_3 - var_2 > 18446744073709551615) {
            internal_59();
        }
        if (var_3 - var_2 != 0) {
            label_0x33ec:
            if (phi_33ec_10 - 1 != 0) {
                goto label_0x33ec;
            }
        }
        while (true) {
            if (phi_3417_3 >= var_3) {
                label_0x3790:
                while (phi_37ad_11 < phi_37ad_7) {
                    if (phi_37b6_11 >= mload(mload(64))) {
                        internal_60();
                    }
                    if (phi_37cc_11 >= mload(mload(64))) {
                        internal_60();
                    }
                    var_6 = internal_53(__mapslot(address(param_2), 1), phi_37ea_14, phi_37ea_15, mload(32 + mload(32 + 32 * phi_37ea_17 + mload(64))));
                }
                storage_1[address(param_2)] = phi_3805_10;
                return;
            } else {
                var_7 = keccak256(abi.encode(phi_3420_3, 1 + __mapslot(address(param_0), 1)));
                if (address(storage[var_7]) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_8 = internal_13(mload(phi_3498_9));
                }
                require(phi_34a9_11 != 0);
                if (mload(32 + phi_34de_9) <= phi_34de_5) {
                    if (mload(32 + phi_35ce_9) - phi_35ce_5 != 0) {
                        if (phi_36a8_7 != 0) {
                            var_9 = internal_11(1, phi_36b0_7);
                            if (phi_36c7_13 >= mload(mload(64))) {
                                internal_60();
                            }
                        }
                        if (!phi_36ef_11) {
                            if (phi_372b_7 >= mload(mload(64))) {
                                internal_60();
                            }
                        } else {
                            if (phi_36f5_7 >= mload(mload(64))) {
                                internal_60();
                            }
                        }
                        var_10 = keccak256(abi.encode(phi_3759_3, 1 + __mapslot(address(param_0), 1)));
                        storage[var_10] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_10];
                        storage[var_10].m1 = 0;
                        continue;
                    } else {
                        if (phi_35da_7 != 0) {
                            var_11 = internal_11(1, phi_35e1_7);
                            if (phi_35f8_13 >= mload(mload(64))) {
                                internal_60();
                            }
                        }
                        if (!phi_3620_11) {
                            if (phi_364e_7 >= mload(mload(64))) {
                                internal_60();
                            }
                        } else {
                            if (phi_3626_7 >= mload(mload(64))) {
                                internal_60();
                            }
                        }
                        var_12 = keccak256(abi.encode(phi_3678_3, 1 + __mapslot(address(param_0), 1)));
                        storage[var_12] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_12];
                        storage[var_12].m1 = 0;
                        goto label_0x3790;
                    }
                } else {
                    var_13 = keccak256(abi.encode(phi_34eb_3, 1 + __mapslot(address(param_0), 1)));
                    storage[var_13] = address(mload(phi_34eb_9)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_13];
                    storage[var_13].m1 = mload(32 + phi_34eb_9) - phi_34eb_5;
                    if (phi_34eb_7 != 0) {
                        var_14 = internal_11(1, phi_3530_7);
                        if (phi_3547_13 >= mload(mload(64))) {
                            internal_60();
                        }
                    }
                    if (!phi_356f_11) {
                        if (phi_359d_7 >= mload(mload(64))) {
                            internal_60();
                        }
                    } else {
                        if (phi_3575_7 >= mload(mload(64))) {
                            internal_60();
                        }
                    }
                    goto label_0x3790;
                }
            }
        }
        revert();
    } else {
        internal_23(0x8c379a000000000000000000000000000000000000000000000000000000000, 4 + mload(64) + 32 + 32, mload(64) + 32);
        revert();
    }
}

// internal function at 0x3815
function internal_61(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (address(param_0) - address(param_1) != 0) {
        var_0 = internal_13(param_0);
        if (var_0 > 0) {
            var_1 = internal_13(param_1);
        }
        if (!phi_3858_1) {
            var_2 = internal_13(param_0);
            if (var_2 == 0) {
                var_3 = internal_13(param_1);
            }
            if (phi_3881_1 != 0) {
            }
            if (phi_38bf_1 != 0) {
            }
            if (!phi_38fd_1) {
            } else {
            }
        } else {
        }
    } else {
    }
    return (phi_ae7_0);
}

// internal function at 0x14cd
function internal_62(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    return;
}

// internal function at 0x20ae
function internal_65(uint256 param_0) internal returns (uint256) {
    return (param_0 >> 128 & 9223372036854775807);
}

// internal function at 0x20d6
function internal_66(uint256 param_0) internal returns (uint256) {
    return (param_0 >> 224);
}

// internal function at 0x43d5
function internal_67(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (((param_1 & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & param_0));
}

// internal function at 0x4382
function internal_64(uint256 param_0, uint256 param_1) internal returns (uint256) {
    var_0 = internal_65(param_0);
    var_1 = internal_66(param_0);
    if (var_1 != 0) {
    }
    if (phi_43ab_3 != 0) {
        var_2 = internal_67(param_0, var_0 + var_0 * (param_1 - var_1) / 1577880000);
    }
    return (phi_3ab3_0);
}

// internal function at 0x427c
function internal_63(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    var_0 = internal_64(param_0, param_1);
    var_1 = internal_65(var_0);
    var_2 = internal_11(in3, var_1);
    return (((var_2 & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & var_0));
}

// internal function at 0x20c4
function internal_69(uint256 param_0) internal returns (uint256) {
    return (uint32(param_0 >> 192));
}

// internal function at 0x3a5d
function internal_68(uint256 param_0, uint256 param_1) internal returns (uint256) {
    var_0 = internal_20(param_0);
    var_1 = internal_69(param_0);
    if (var_1 != 0) {
    }
    if (phi_3a86_3 != 0) {
        var_2 = internal_21(param_0, var_0 + var_0 * (param_1 - var_1) / 1051920000);
        var_3 = internal_54(var_2, in2);
    }
    return (phi_3ab3_0);
}

// internal function at 0xed3
function internal_71(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    return (param_3);
}

// internal function at 0x42a8
function internal_70(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    var_0 = internal_64(param_0, param_1);
    var_1 = internal_65(var_0);
    var_2 = internal_71(var_0, in3 + var_1, 0, ((in3 + var_1 & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & var_0));
    return (var_2);
}

// internal function at 0x2849
function internal_72(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6, uint256 param_7, uint256 param_8, uint256 param_9, uint256 param_10, uint256 param_11) internal returns (uint256) {
    return (((param_9 & 9223372036854775807) << param_8) + ((~0 ^ 9223372036854775807 << param_10) & param_7));
}

// internal function at 0x1a3b
function internal_29(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(address(param_0) != 0);
    require(address(param_1) != 0);
    if (0 - uint64(in3) != 0) {
        if (address(param_1) - address(param_2) != 0) {
            internal_30(param_1, param_2, uint64(in3));
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                }
            }
            if (!phi_1c67_1) {
                label_0x1d49:
                if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(param_1);
                    if (var_0 <= 0) {
                        if (address(param_2) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_2);
                            if (var_1 <= 0) {
                                internal_58(param_1, param_2, uint64(in3));
                            } else {
                                var_2 = internal_56(param_1, param_2, storage_1[address(param_2)], uint64(in3));
                                storage_1[address(param_2)] = var_2;
                            }
                        } else {
                            var_3 = internal_56(param_1, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(in3));
                        }
                        label_0x1ff4:
                        var_4 = internal_61(param_1, param_2);
                        if (phi_2000_2 > 0) {
                            if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_5 = internal_13(param_1);
                                if (phi_3970_7 <= 0) {
                                    var_6 = internal_63(storage_3, block.timestamp, uint64(in3));
                                } else {
                                    var_7 = internal_68(storage_3, block.timestamp);
                                    var_8 = internal_20(phi_425c_11);
                                    var_9 = internal_11(uint64(in3), phi_426b_13);
                                    var_10 = internal_72(phi_292f_7, block.timestamp, uint64(in3), 0, 4588, phi_292f_12, phi_292f_13, 0, 3795, phi_292f_12, 64, phi_292f_13);
                                    label_0x395e:
                                }
                            } else {
                                var_11 = internal_16(storage_3);
                                var_12 = internal_11(uint64(in3), phi_394d_8);
                                var_13 = internal_6(storage_3, phi_3957_7);
                                goto label_0x395e;
                            }
                            if (address(param_2) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_14 = internal_13(param_2);
                                if (phi_39ef_7 <= 0) {
                                    var_15 = internal_70(phi_398f_5, block.timestamp, uint64(in3));
                                } else {
                                    var_16 = internal_68(phi_398f_5, block.timestamp);
                                    var_17 = internal_20(phi_2871_11);
                                    var_18 = internal_21(phi_287e_7, uint64(in3) + phi_287e_12);
                                    label_0x39dd:
                                }
                            } else {
                                var_19 = internal_16(phi_398f_5);
                                var_20 = internal_6(phi_398f_5, uint64(in3) + phi_39d5_8);
                                goto label_0x39dd;
                            }
                            storage_3 = phi_3a0e_5;
                        }
                        emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
                        return;
                    } else {
                        var_21 = internal_15(storage_1[address(param_1)], block.timestamp);
                        var_22 = internal_16(var_21);
                        if (var_22 >= uint64(in3)) {
                            var_23 = internal_16(var_21);
                            var_24 = internal_6(var_21, var_23 - uint64(in3));
                            var_25 = internal_13(param_2);
                            if (var_25 <= 0) {
                                if (address(param_2) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                    label_0x1f42:
                                    storage_1[address(param_1)] = phi_1f42_2;
                                    goto label_0x1ff4;
                                } else {
                                    var_26 = internal_20(var_24);
                                    var_27 = internal_52(uint64(in3), var_26);
                                    var_28 = internal_21(var_24, var_27);
                                    (var_29, var_30, var_31) = internal_18(storage_1[address(param_2)]);
                                    if (var_31 <= 10) {
                                        if (var_31 <= 20) {
                                            if (var_31 <= 30) {
                                                if (var_31 <= 40) {
                                                    if (var_31 <= 50) {
                                                        if (var_31 <= 60) {
                                                            label_0x2be6:
                                                            require(var_30 < 4294967295);
                                                            var_32 = keccak256(abi.encode(var_30, 1 + __mapslot(address(param_2), 1)));
                                                            storage[var_32] = address(param_1) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_32];
                                                            storage[var_32].m1 = uint64(uint64(in3));
                                                            var_33 = internal_54(storage_1[address(param_2)], var_30 + 1);
                                                            var_34 = internal_55(var_33, uint64(uint64(in3)));
                                                            label_0x1ed2:
                                                            storage_1[address(param_2)] = phi_1ed2_4;
                                                            goto label_0x1f42;
                                                        } else {
                                                            require(uint64(uint64(in3)) > 1000000000000);
                                                            goto label_0x2be6;
                                                        }
                                                    } else {
                                                        require(uint64(uint64(in3)) > 10000000000);
                                                        label_0x2a9d:
                                                        goto label_0x2be6;
                                                    }
                                                } else {
                                                    require(uint64(uint64(in3)) > 100000000);
                                                    goto label_0x2a9d;
                                                }
                                            } else {
                                                require(uint64(uint64(in3)) > 1000000);
                                                goto label_0x2a9d;
                                            }
                                        } else {
                                            require(uint64(uint64(in3)) > 10000);
                                            goto label_0x2a9d;
                                        }
                                    } else {
                                        require(uint64(uint64(in3)) > 100);
                                        goto label_0x2a9d;
                                    }
                                }
                            } else {
                                var_35 = internal_15(uint64(in3), 7612, storage_1[address(param_2)], block.timestamp);
                                goto label_0x1ed2;
                            }
                        } else {
                            label_0x44b4:
                            internal_23(0x8c379a000000000000000000000000000000000000000000000000000000000, 4 + mload(64) + 32 + 32, mload(64) + 32);
                            goto phi_44a0_7; // unresolved dynamic jump
                        }
                    }
                } else {
                    var_36 = internal_13(param_2);
                    if (var_36 <= 0) {
                        var_37 = internal_53(__mapslot(address(param_2), 1), storage_1[address(param_2)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(in3));
                        storage_1[address(param_2)] = var_37;
                    } else {
                        var_38 = internal_15(storage_1[address(param_2)], block.timestamp);
                        var_39 = internal_55(var_38, uint64(in3));
                        storage_1[address(param_2)] = var_39;
                    }
                    goto label_0x1ff4;
                }
            } else {
                var_40 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_40 != 0);
                var_41 = internal_49(mload(64) + returndatasize(), mload(64));
                require(var_41 > 0x4e1003b28d9280000);
                goto label_0x1d49;
            }
        } else {
            var_42 = internal_47(param_1);
            if (var_42 >= uint64(in3)) {
                if (address(this) != address(param_1)) {
                }
                if (!phi_295c_5) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_1) != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_2) != 0) {
                            var_43 = internal_31(param_1);
                            if (var_43 <= 0) {
                                var_44 = internal_31(param_2);
                                if (var_44 <= 0) {
                                    emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
                                    return;
                                } else {
                                    var_45 = internal_34(storage_5[address(param_2)]);
                                    if (var_45 == block.timestamp) {
                                        (var_46, var_47, var_48, var_49) = internal_35(storage_5[address(param_2)]);
                                        if (tx.origin - address(var_46) != 0) {
                                            require(1 == var_49);
                                            label_0x42f9:
                                            var_50 = internal_39(address(phi_42f9_15), phi_42f9_16);
                                            var_51 = internal_40(phi_430d_20, phi_430d_17);
                                            var_52 = internal_42(phi_4319_20, phi_4319_18);
                                            storage_5[address(phi_4325_14)] = phi_4325_20;
                                            goto phi_42f9_13; // unresolved dynamic jump
                                        } else {
                                            if (1 - var_49 != 0) {
                                                label_0x46df:
                                                require(phi_46df_19 - uint64(in3) <= phi_46df_19, Panic(17));
                                                goto phi_ae7_17; // unresolved dynamic jump
                                            } else {
                                                goto label_0x42f9;
                                            }
                                        }
                                    } else {
                                        goto label_0x42f9;
                                    }
                                }
                            } else {
                                var_53 = internal_34(storage_5[address(param_1)]);
                                if (var_53 == block.timestamp) {
                                    (var_54, var_55, var_56, var_57) = internal_35(storage_5[address(param_1)]);
                                    if (tx.origin - address(var_54) != 0) {
                                        require(!var_57);
                                        goto label_0x42f9;
                                    } else {
                                        if (0 - var_57 != 0) {
                                            goto label_0x46df;
                                        } else {
                                            internal_41(param_1, var_54, var_55, var_56 + uint64(in3), 0);
                                            emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
                                            return;
                                        }
                                    }
                                } else {
                                    goto label_0x42f9;
                                }
                            }
                        } else {
                            var_58 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (var_58 == block.timestamp) {
                                (var_59, var_60, var_61, var_62) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                                if (tx.origin - address(var_59) != 0) {
                                    require(1 == var_62);
                                    goto label_0x42f9;
                                } else {
                                    if (1 - var_62 != 0) {
                                        var_63 = internal_11(uint64(in3), var_61);
                                    } else {
                                    }
                                    goto label_0x42f9;
                                }
                            } else {
                                goto label_0x42f9;
                            }
                        }
                    } else {
                        var_64 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                        if (var_64 == block.timestamp) {
                            (var_65, var_66, var_67, var_68) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (tx.origin - address(var_65) != 0) {
                                require(!var_68);
                                goto label_0x42f9;
                            } else {
                                if (0 - var_68 != 0) {
                                    require(var_67 >= uint64(in3));
                                    var_69 = internal_11(uint64(in3), var_67);
                                    goto label_0x42f9;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_65, var_66, var_67 + uint64(in3), 0);
                                    internal_62(param_1, param_2, uint64(in3));
                                    emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
                                    return;
                                }
                            }
                        } else {
                            goto label_0x42f9;
                        }
                    }
                } else {
                    emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
                    return;
                }
            } else {
                goto label_0x44b4;
            }
        }
    } else {
        internal_30(param_1, param_2, uint64(in3));
        emit Transfer(indexed: address(param_1), indexed: address(param_2), uint64(in3));
        return;
    }
}

// internal function at 0x2011
function internal_73(uint256 param_0, uint256 param_1) internal {
    var_0 = internal_13(param_0);
    require(var_0 > 0);
    var_1 = internal_15(storage_1[address(param_0)], block.timestamp);
    var_2 = internal_20(var_1);
    storage_1[address(param_0)] = ((uint64(in2) + var_2 & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & var_1);
    return;
}

// internal function at 0x4521
function internal_74(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(calldataload(param_1) == address(calldataload(param_1)));
    return (calldataload(param_1));
}

// internal function at 0x4787
function internal_76(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    internal_23(mload(param_3), param_4 + 128 + 32, param_3 + 32);
    return (32 + (~31 & 31 + mload(param_3)) + param_4 + 128);
}

// internal function at 0x20f4
function internal_75(uint256 param_0) internal {
    if (0 - msg.value != 0) {
        var_0 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_0 != 0);
        (var_1, var_2, var_3) = internal_3(mload(64) + returndatasize(), mload(64));
        if (!(uint112(var_2) * 10000 + 9975 * msg.value)) {
            internal_5();
        }
        require(9975 * msg.value * uint112(var_1) / (uint112(var_2) * 10000 + 9975 * msg.value) >= param_0);
        require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
        var_4 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call{value: msg.value}.deposit();
        require(var_4 != 0);
        var_5 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), msg.value);
        require(var_5 != 0);
        var_6 = internal_7(mload(64) + (returndatasize() + 31 & ~31) + returndatasize(), mload(64) + (returndatasize() + 31 & ~31));
        var_7 = internal_76(9975 * msg.value * uint112(var_1) / (uint112(var_2) * 10000 + 9975 * msg.value), 0, tx.origin, mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31), mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 36);
        require(extcodesize(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)) != 0);
        var_8 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call(mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32, var_7 - (mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32));
        require(var_8 != 0);
        var_9 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_9 != 0);
        (var_10, var_11, var_12) = internal_3(mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32 + returndatasize(), mload(64) + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32);
        if (false) {
            internal_5();
        }
        if (uint112(var_10) - uint112(uint112(var_11) / 1000000) != 0) {
            var_13 = internal_6(storage_3, uint112(uint112(var_11) / 1000000));
            storage_3 = var_13;
            require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
            var_14 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
            require(var_14 != 0);
            return;
        } else {
            return;
        }
    } else {
        return;
    }
}

// internal function at 0x453e
function internal_77(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    internal_25(calldataload(param_1));
    internal_25(calldataload(param_1 + 32));
    return (calldataload(param_1), calldataload(param_1 + 32), calldataload(64 + in2));
}

// internal function at 0x14d2
function internal_79(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (storage_4[address(param_0)][address(param_1)]);
}

// internal function at 0x236e
function internal_78(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_0 = internal_79(param_0, param_1);
    if (var_0 == ~0) {
        return;
    } else {
        require(var_0 >= param_2);
        require(address(param_0) != 0);
        require(address(param_1) != 0);
        storage_4[address(param_0)][address(param_1)] = var_0 - param_2;
        emit Approval(indexed: address(param_0), indexed: address(param_1), var_0 - param_2);
        return;
    }
}

// internal function at 0x1496
function internal_81(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(msg.sender != 0);
    require(address(param_0) != 0);
    if (0 - uint64(param_1) != 0) {
        if (msg.sender - address(param_0) != 0) {
            internal_30(msg.sender, param_0, uint64(param_1));
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                }
            }
            if (!phi_1c67_5) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(msg.sender);
                    if (var_0 <= 0) {
                        if (address(param_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_0);
                            if (var_1 <= 0) {
                                internal_58(msg.sender, param_0, uint64(param_1));
                            } else {
                                var_2 = internal_56(msg.sender, param_0, storage_1[address(param_0)], uint64(param_1));
                                storage_1[address(param_0)] = var_2;
                            }
                        } else {
                            var_3 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(param_1));
                        }
                        label_0x1ff4:
                        var_4 = internal_61(msg.sender, param_0);
                        if (phi_2000_6 > 0) {
                            if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_5 = internal_13(msg.sender);
                                if (phi_3970_11 <= 0) {
                                    var_6 = internal_63(storage_3, block.timestamp, uint64(param_1));
                                } else {
                                    var_7 = internal_68(storage_3, block.timestamp);
                                    var_8 = internal_20(phi_425c_15);
                                    var_9 = internal_11(uint64(param_1), phi_426b_17);
                                    var_10 = internal_72(phi_292f_11, block.timestamp, uint64(param_1), 0, 4588, phi_292f_16, phi_292f_17, 0, 3795, phi_292f_16, 64, phi_292f_17);
                                    label_0x395e:
                                }
                            } else {
                                var_11 = internal_16(storage_3);
                                var_12 = internal_11(uint64(param_1), phi_394d_12);
                                var_13 = internal_6(storage_3, phi_3957_11);
                                goto label_0x395e;
                            }
                            if (address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                                var_14 = internal_13(param_0);
                                if (phi_39ef_11 <= 0) {
                                    var_15 = internal_70(phi_398f_9, block.timestamp, uint64(param_1));
                                } else {
                                    var_16 = internal_68(phi_398f_9, block.timestamp);
                                    var_17 = internal_20(phi_2871_15);
                                    var_18 = internal_21(phi_287e_11, uint64(param_1) + phi_287e_16);
                                    label_0x39dd:
                                }
                            } else {
                                var_19 = internal_16(phi_398f_9);
                                var_20 = internal_6(phi_398f_9, uint64(param_1) + phi_39d5_12);
                                goto label_0x39dd;
                            }
                            storage_3 = phi_3a0e_9;
                        }
                        label_0x1b1f:
                        emit Transfer(indexed: msg.sender, indexed: address(param_0), uint64(param_1));
                        label_0xae7:
                        goto phi_ae7_21; // unresolved dynamic jump
                    } else {
                        var_21 = internal_15(storage_1[msg.sender], block.timestamp);
                        var_22 = internal_16(var_21);
                        if (var_22 >= uint64(param_1)) {
                            var_23 = internal_16(var_21);
                            var_24 = internal_6(var_21, var_23 - uint64(param_1));
                            var_25 = internal_13(param_0);
                            if (var_25 <= 0) {
                                if (address(param_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                    label_0x1f42:
                                    storage_1[msg.sender] = phi_1f42_6;
                                    goto label_0x1ff4;
                                } else {
                                    var_26 = internal_20(var_24);
                                    var_27 = internal_52(uint64(param_1), var_26);
                                    var_28 = internal_21(var_24, var_27);
                                    (var_29, var_30, var_31) = internal_18(storage_1[address(param_0)]);
                                    if (var_31 <= 10) {
                                        if (var_31 <= 20) {
                                            if (var_31 <= 30) {
                                                if (var_31 <= 40) {
                                                    if (var_31 <= 50) {
                                                        if (var_31 <= 60) {
                                                            label_0x2be6:
                                                            require(var_30 < 4294967295);
                                                            var_32 = keccak256(abi.encode(var_30, 1 + __mapslot(address(param_0), 1)));
                                                            storage[var_32] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_32];
                                                            storage[var_32].m1 = uint64(uint64(param_1));
                                                            var_33 = internal_54(storage_1[address(param_0)], var_30 + 1);
                                                            var_34 = internal_55(var_33, uint64(uint64(param_1)));
                                                            label_0x1ed2:
                                                            storage_1[address(param_0)] = phi_1ed2_8;
                                                            goto label_0x1f42;
                                                        } else {
                                                            require(uint64(uint64(param_1)) > 1000000000000);
                                                            goto label_0x2be6;
                                                        }
                                                    } else {
                                                        require(uint64(uint64(param_1)) > 10000000000);
                                                        label_0x2a9d:
                                                        goto label_0x2be6;
                                                    }
                                                } else {
                                                    require(uint64(uint64(param_1)) > 100000000);
                                                    goto label_0x2a9d;
                                                }
                                            } else {
                                                require(uint64(uint64(param_1)) > 1000000);
                                                goto label_0x2a9d;
                                            }
                                        } else {
                                            require(uint64(uint64(param_1)) > 10000);
                                            goto label_0x2a9d;
                                        }
                                    } else {
                                        require(uint64(uint64(param_1)) > 100);
                                        goto label_0x2a9d;
                                    }
                                }
                            } else {
                                var_35 = internal_15(uint64(param_1), 7612, storage_1[address(param_0)], block.timestamp);
                                goto label_0x1ed2;
                            }
                        } else {
                            label_0x44b4:
                            internal_23(0x8c379a000000000000000000000000000000000000000000000000000000000, 4 + mload(64) + 32 + 32, mload(64) + 32);
                            goto phi_44a0_11; // unresolved dynamic jump
                        }
                    }
                } else {
                    var_36 = internal_13(param_0);
                    if (var_36 <= 0) {
                        var_37 = internal_53(__mapslot(address(param_0), 1), storage_1[address(param_0)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(param_1));
                        storage_1[address(param_0)] = var_37;
                    } else {
                        var_38 = internal_15(storage_1[address(param_0)], block.timestamp);
                        var_39 = internal_55(var_38, uint64(param_1));
                        storage_1[address(param_0)] = var_39;
                    }
                    goto label_0x1ff4;
                }
            } else {
                var_40 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_40 != 0);
                var_41 = internal_49(mload(64) + returndatasize(), mload(64));
                require(var_41 > 0x4e1003b28d9280000);
                goto label_0x1d49;
            }
        } else {
            var_42 = internal_47(msg.sender);
            if (var_42 >= uint64(param_1)) {
                if (address(this) != msg.sender) {
                }
                if (!phi_295c_9) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_0) != 0) {
                            var_43 = internal_31(msg.sender);
                            if (var_43 <= 0) {
                                var_44 = internal_31(param_0);
                                if (var_44 <= 0) {
                                    label_0x14cd:
                                    goto label_0x1b1f;
                                } else {
                                    var_45 = internal_34(storage_5[address(param_0)]);
                                    if (var_45 == block.timestamp) {
                                        (var_46, var_47, var_48, var_49) = internal_35(storage_5[address(param_0)]);
                                        if (tx.origin - address(var_46) != 0) {
                                            require(1 == var_49);
                                            label_0x42f9:
                                            var_50 = internal_39(address(phi_42f9_19), phi_42f9_20);
                                            var_51 = internal_40(phi_430d_24, phi_430d_21);
                                            var_52 = internal_42(phi_4319_24, phi_4319_22);
                                            storage_5[address(phi_4325_18)] = phi_4325_24;
                                            goto phi_42f9_17; // unresolved dynamic jump
                                        } else {
                                            if (1 - var_49 != 0) {
                                                label_0x46df:
                                                require(phi_46df_23 - uint64(param_1) <= phi_46df_23, Panic(17));
                                                goto label_0xae7;
                                            } else {
                                                goto label_0x42f9;
                                            }
                                        }
                                    } else {
                                        goto label_0x42f9;
                                    }
                                }
                            } else {
                                var_53 = internal_34(storage_5[msg.sender]);
                                if (var_53 == block.timestamp) {
                                    (var_54, var_55, var_56, var_57) = internal_35(storage_5[msg.sender]);
                                    if (tx.origin - address(var_54) != 0) {
                                        require(!var_57);
                                        goto label_0x42f9;
                                    } else {
                                        if (0 - var_57 != 0) {
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_54, var_55, var_56 + uint64(param_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    goto label_0x42f9;
                                }
                            }
                        } else {
                            var_58 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (var_58 == block.timestamp) {
                                (var_59, var_60, var_61, var_62) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                                if (tx.origin - address(var_59) != 0) {
                                    require(1 == var_62);
                                    goto label_0x42f9;
                                } else {
                                    if (1 - var_62 != 0) {
                                        var_63 = internal_11(uint64(param_1), var_61);
                                    } else {
                                    }
                                    goto label_0x42f9;
                                }
                            } else {
                                goto label_0x42f9;
                            }
                        }
                    } else {
                        var_64 = internal_34(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                        if (var_64 == block.timestamp) {
                            (var_65, var_66, var_67, var_68) = internal_35(storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]);
                            if (tx.origin - address(var_65) != 0) {
                                require(!var_68);
                                goto label_0x42f9;
                            } else {
                                if (0 - var_68 != 0) {
                                    require(var_67 >= uint64(param_1));
                                    var_69 = internal_11(uint64(param_1), var_67);
                                    goto label_0x42f9;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_65, var_66, var_67 + uint64(param_1), 0);
                                    internal_62(msg.sender, param_0, uint64(param_1));
                                    goto label_0x1b1f;
                                }
                            }
                        } else {
                            goto label_0x42f9;
                        }
                    }
                } else {
                    goto label_0x1b1f;
                }
            } else {
                goto label_0x44b4;
            }
        }
    } else {
        internal_30(msg.sender, param_0, uint64(param_1));
        goto label_0x1b1f;
    }
}

// internal function at 0x2462
function internal_80(uint256 param_0, uint256 param_1) internal {
    if (0 - param_0 != 0) {
        var_0 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_0 != 0);
        (var_1, var_2, var_3) = internal_3(mload(64) + returndatasize(), mload(64));
        if (!(9975 * param_0 + uint112(var_1) * 10000)) {
            internal_5();
        }
        require(uint112(var_2) * param_0 * 9975 / (9975 * param_0 + uint112(var_1) * 10000) >= param_1);
        var_4 = internal_81(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, param_0);
        var_5 = internal_76(0, uint112(var_2) * param_0 * 9975 / (9975 * param_0 + uint112(var_1) * 10000), msg.sender, mload(64) + (returndatasize() + 31 & ~31), mload(64) + (returndatasize() + 31 & ~31) + 36);
        require(extcodesize(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)) != 0);
        var_6 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call(mload(64) + (returndatasize() + 31 & ~31) + 32, var_5 - (mload(64) + (returndatasize() + 31 & ~31) + 32));
        require(var_6 != 0);
        (var_7, var_8) = internal_2();
        return;
    } else {
        return;
    }
}

// internal function at 0x2865
function internal_83(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    var_0 = internal_68(param_0, param_1);
    var_1 = internal_20(var_0);
    var_2 = internal_21(var_0, in3 + var_1);
    return (var_2);
}

// internal function at 0x1673
function internal_82(uint256 param_0, uint256 param_1) internal {
    require(address(param_0) != 0);
    require(address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0);
    var_0 = internal_13(param_0);
    require(var_0 > 0);
    if (0 - uint64(in2) != 0) {
        var_1 = internal_83(storage_3, block.timestamp, uint64(in2));
        storage_3 = var_1;
        var_2 = internal_15(storage_1[address(param_1)], block.timestamp);
        storage_1[address(param_1)] = uint64(in2) + var_2;
        emit Transfer(indexed: 0, indexed: address(param_1), uint64(in2));
        return;
    } else {
        emit Transfer(indexed: 0, indexed: address(param_1), 0);
        return;
    }
}

// internal function at 0x3a28
function internal_85(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    var_0 = internal_43(param_2, 2);
    require(param_3 < var_0);
    return ((param_0 << in5) + ((~0 + var_0 << param_1 ^ ~0) & in6));
}

// internal function at 0x2767
function internal_84() internal {
    if (uint8(storage_0 / 256) == 0) {
    }
    if (phi_2783_1 == 0) {
        if (extcodesize(address(this)) == 0) {
        }
    }
    require(!phi_279e_1);
    storage_0 = 1 | ~255 & storage_0;
    if (uint8(storage_0 / 256) == 0) {
        storage_0 = 256 | ~65280 & storage_0;
    }
    if (tx.origin == msg.sender) {
    }
    require(phi_2800_1 != 0);
    var_0 = internal_51(storage_2, 255, 1);
    require(!var_0);
    var_1 = internal_85(storage_2, 255, 1, 1);
    storage_2 = var_1;
    if (uint8(storage_0 / 256) != 0) {
        return;
    } else {
        storage_0 = ~65280 & storage_0;
        return;
    }
}

// internal function at 0x457f
function internal_86(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    internal_25(calldataload(param_1));
    internal_25(calldataload(param_1 + 32));
    return (calldataload(param_1), calldataload(param_1 + 32));
}

