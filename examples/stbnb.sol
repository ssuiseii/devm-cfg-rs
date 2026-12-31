// decompiled by cfg-decompiler (CFG structuring pilot)

// constants:
bytes32 constant const_16b33788 = 0x16b33788edba7f1ceb7811fdcdee8a2b2de7e57f32a0c1116cfe0597e356c26c;
bytes32 constant const_9b5b890a = 0x9b5b890a0f02029d8dd4178241ee58dc32dca7430928bfe0a9948e1ed64ae887;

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
    (var_0, var_1) = (calldataload((4)), calldataload((477) + 32));
    require(var_1 >= block.timestamp);
    require(tx.origin == msg.sender);
    (var_2, var_3) = internal_2();
    require(var_0 <= storage_6[msg.sender]);
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transfer(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_0);
    require(var_4 != 0);
    var_5 = mload((free_mem));
    if (!var_5) {
        internal_8();
    }
    var_6 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call.burn(msg.sender);
    require(var_6 != 0);
    (var_7, var_8) = internal_9(free_mem + (returndatasize() + 31 & ~31) + returndatasize(), free_mem + (returndatasize() + 31 & ~31));
    var_9 = (var_8) / (var_7);
    require(var_7 == var_9);
    var_10 = (storage_6[msg.sender]) - (var_0);
    storage_6[msg.sender] = var_10;
    log(topics: [const_9b5b890a, msg.sender], data: [var_0]); // event not recovered
    internal_12(msg.sender, 2 * var_7);
    return;
}

function name() view // selector 0x06fdde03 {
    var_0 = internal_22(free_mem, 64 + free_mem);
    return mem[64 + free_mem..64 + free_mem + var_0 - (64 + free_mem)]; // return data not recovered
}

function approve(address arg_0, uint256 arg_1) // selector 0x095ea7b3 {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (615)));
    var_2 = internal_26(var_0, var_1);
    return var_2 != 0;
}

function func_174c8ae8(uint256 arg_0) payable // selector 0x174c8ae8 {
    var_0 = calldataload((477));
    require(var_0 >= block.timestamp, Error(string));
    require(tx.origin == msg.sender, Error(string));
    (var_1, var_2) = internal_2();
    var_3 = (0) / (msg.value);
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_4 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
    require(var_4 != 0);
    var_5 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), var_3 * 1e6);
    require(var_5 != 0);
    var_6 = mload((free_mem));
    if (!var_6) {
        internal_8();
    }
    internal_29(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_3);
    var_7 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.mint(address(this));
    require(var_7 != 0);
    var_8 = mload((0));
    storage_6[msg.sender] = var_8 + storage_6[msg.sender];
    log(topics: [const_16b33788, msg.sender], data: [var_8]); // event not recovered
    internal_73(msg.sender, 2 * var_3);
    return;
}

function func_177cf9d8(address arg_0) view // selector 0x177cf9d8 {
    var_0 = calldataload((4));
    return storage_6[address(var_0)];
}

function totalSupply() view // selector 0x18160ddd {
    var_0 = (storage_3) >> 64 & 9223372036854775807;
    var_1 = (storage_3) >> 128 & 9223372036854775807;
    var_2 = uint32((storage_3) >> 192);
    var_3 = (storage_3) >> 224;
    var_5 = var_2 > 0;
    if (var_2 > 0) {
        var_5 = block.timestamp > var_2;
    }
    if (var_5 != 0) {
        if (false) {
            internal_5();
        }
    }
    var_6 = var_3 > 0;
    if (var_3 > 0) {
        var_6 = block.timestamp > var_3;
    }
    if (var_6 != 0) {
        if (false) {
            internal_5();
        }
    }
    var_4 = (storage_3) & 9223372036854775807;
    return mem[free_mem..free_mem + 32]; // return data not recovered
}

function func_1dc437b1(uint256 arg_0) payable // selector 0x1dc437b1 {
    var_0 = calldataload((477));
    internal_75(var_0);
    return;
}

function transferFrom(address arg_0, address arg_1, uint256 arg_2) // selector 0x23b872dd {
    (var_0, var_1, var_2) = internal_77(msg.data.length, 4);
    internal_78(var_0, msg.sender, var_2);
    internal_29(var_0, var_1, var_2);
    return 1;
}

function func_2c8d1547(address arg_0) view // selector 0x2c8d1547 {
    var_0 = calldataload((4));
    return storage_1[var_0];
}

function withdraw(uint256 arg_0) payable // selector 0x2e1a7d4d {
    var_0 = calldataload((477));
    var_1 = internal_47(msg.sender);
    require(var_1 >= var_0);
    internal_80(var_0, 0);
    return;
}

function func_3072cf60() view // selector 0x3072cf60 {
    return uint8(storage_0) != 0;
}

function decimals() view // selector 0x313ce567 {
    return 12;
}

function func_39509351(address arg_0, uint256 arg_1) // selector 0x39509351 {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (615)));
    var_2 = storage_4[address((msg.sender))][address((var_0))];
    var_3 = (var_1) + (var_2);
    require(msg.sender != 0, Error(string));
    require(address(var_0) != 0, Error(string));
    storage_4[msg.sender][address(var_0)] = var_3;
    emit Approval(indexed: msg.sender, indexed: address(var_0), var_3);
    return 1;
}

function func_3af5c4bc(address arg_0) view // selector 0x3af5c4bc {
    var_0 = calldataload((4));
    var_1 = internal_13(var_0);
    if (0 - var_1 != 0) {
        var_2 = (storage_1[address(var_0)]) >> 64 & 9223372036854775807;
        var_3 = var_2;
    } else {
        var_3 = 0;
    }
    return var_3;
}

function func_441a3e70(uint256 arg_0, uint256 arg_1) payable // selector 0x441a3e70 {
    (var_0, var_1) = (calldataload((4)), calldataload((477) + 32));
    var_2 = internal_47(msg.sender);
    require(var_2 >= var_0);
    internal_80(var_0, var_1);
    return;
}

function func_54838293(uint256 arg_0, uint256 arg_1) // selector 0x54838293 {
    (var_0, var_1) = (calldataload((4)), calldataload((477) + 32));
    require(var_1 >= block.timestamp, Error(string));
    require(tx.origin == msg.sender, Error(string));
    (var_2, var_3) = internal_2();
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transferFrom(msg.sender, address(this), var_0);
    require(var_4 != 0);
    var_5 = mload((free_mem));
    storage_6[msg.sender] = var_0 + storage_6[msg.sender];
    log(topics: [const_16b33788, msg.sender], data: [var_0]); // event not recovered
    var_6 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_6 != 0);
    var_7 = mload((msg.sender));
    if (!var_7) {
        internal_5();
    }
    internal_73(msg.sender, uint112(2 * var_2) * var_0 / var_7);
    return;
}

function func_5d51abe8() // selector 0x5d51abe8 {
    var_0 = !uint8(storage_0 / 256);
    if (uint8(storage_0 / 256) == 0) {
        var_0 = !uint8(storage_0);
    }
    var_1 = !var_0;
    if (var_0 == 0) {
        if (extcodesize(address(this)) == 0) {
        }
        var_1 = !phi_1115_3;
    }
    if (!(!var_1)) revert error_0x0dc149f0();
    storage_0 = 1 | ~255 & storage_0;
    if (uint8(storage_0 / 256) == 0) {
        storage_0 = 256 | ~65280 & storage_0;
    }
    if (uint8(storage_0 / 256) != 0) {
    } else {
        storage_0 = ~65280 & storage_0;
    }
    return;
    // unresolved phi origins: phi_1115_3
}

function balanceOf(address arg_0) view // selector 0x70a08231 {
    var_0 = calldataload((4));
    if (address(var_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
        var_1 = internal_13(var_0);
        if (0 - var_1 != 0) {
            var_2 = (~0 + 2 ** (32) << (32) & (storage_1[address(var_0)])) >> (128);
            var_5 = var_2 > 0;
            if (var_2 > 0) {
                var_5 = block.timestamp > var_2;
            }
            var_6 = 0;
            if (var_5 != 0) {
                var_3 = (storage_1[address(var_0)]) >> 64 & 9223372036854775807;
                if (false) {
                    internal_5();
                }
                var_6 = (block.timestamp - var_2) * uint64(storage_1[address(var_0)]) / 1051920000 + var_3 * (block.timestamp - var_2) / 1577880000;
            }
            var_4 = (var_6) + (uint64(storage_1[address(var_0)]));
        } else {
            internal_50(storage_1[address(var_0)]);
        }
        return mem[free_mem..free_mem + 32]; // return data not recovered
    } else {
        internal_48();
        var_7 = 2791;
        var_7 = storage_3_0;
        goto var_7; // unresolved dynamic jump
    }
    // unstructured: no CFG block at 0x70a08231
    // unstructured: unresolved dynamic jump at block 0xae7 to var_7
}

function func_8129fc1c() // selector 0x8129fc1c {
    internal_82(msg.sender, 12e13);
    internal_84();
    return;
}

function func_8bb12432() view // selector 0x8bb12432 {
    var_0 = internal_22(free_mem, 1536 + free_mem);
    return mem[1536 + free_mem..1536 + free_mem + var_0 - (1536 + free_mem)]; // return data not recovered
}

function func_8bdcb645(uint256 arg_0, uint256 arg_1) // selector 0x8bdcb645 {
    (var_0, var_1) = (calldataload((4)), calldataload((477) + 32));
    require(var_1 >= block.timestamp, Error(string));
    require(tx.origin == msg.sender, Error(string));
    (var_2, var_3) = internal_2();
    var_4 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.transfer(msg.sender, var_0);
    require(var_4 != 0);
    var_5 = mload((free_mem));
    var_6 = (storage_6[msg.sender]) - (var_0);
    storage_6[msg.sender] = var_6;
    log(topics: [const_9b5b890a, msg.sender], data: [var_0]); // event not recovered
    var_7 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_7 != 0);
    var_8 = mload((0));
    if (!var_8) {
        internal_5();
    }
    var_9 = internal_13(msg.sender);
    require(var_9 > 0, Error(string));
    var_10 = internal_15(storage_1[msg.sender], block.timestamp, 0);
    var_11 = (var_10) >> 64 & 9223372036854775807;
    require(var_11 >= uint64(uint112(2 * var_2) * var_0 / var_8), Error(string));
    var_12 = (var_10) >> 64 & 9223372036854775807;
    var_13 = (((var_12 - uint64(uint112(2 * var_2) * var_0 / var_8)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (var_10));
    storage_1[msg.sender] = var_13;
    return;
}

function func_92fc46f3(address arg_0, uint256 arg_1) view // selector 0x92fc46f3 {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (1245)));
    var_2 = keccak256(abi.encode(var_1, 1 + storage_1[address(var_0)]));
    return (address(storage[var_2]), storage[var_2].m1); // slot not recovered
}

function symbol() view // selector 0x95d89b41 {
    var_0 = internal_22(free_mem, 64 + free_mem);
    return mem[64 + free_mem..64 + free_mem + var_0 - (64 + free_mem)]; // return data not recovered
}

function func_a457c2d7(address arg_0, uint256 arg_1) // selector 0xa457c2d7 {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (615)));
    var_2 = storage_4[address((msg.sender))][address((var_0))];
    require(var_2 >= var_1, "ERC20: approve to the zero address");
    require(msg.sender != 0, "ERC20: approve to the zero address");
    require(address(var_0) != 0, "ERC20: approve to the zero address");
    storage_4[msg.sender][address(var_0)] = var_2 - var_1;
    emit Approval(indexed: msg.sender, indexed: address(var_0), var_2 - var_1);
    return 1;
}

function transfer(address arg_0, uint256 arg_1) // selector 0xa9059cbb {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (615)));
    require(msg.sender != 0);
    require(address(var_0) != 0);
    if (0 - uint64(var_1) != 0) {
        if (msg.sender - address(var_0) != 0) {
            internal_30(msg.sender, var_0, uint64(var_1));
            var_104 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_104 = msg.sender == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_104 = address(var_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_104) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_2 = internal_13(msg.sender);
                    if (var_2 <= 0) {
                        if (address(var_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_3 = internal_13(var_0);
                            if (var_3 <= 0) {
                                internal_58(msg.sender, var_0, uint64(var_1));
                            } else {
                                var_4 = internal_56(msg.sender, var_0, storage_1[address(var_0)], uint64(var_1), storage_1[address(var_0)]);
                                storage_1[address(var_0)] = var_4;
                            }
                        } else {
                            var_5 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(var_1), storage_1[address(var_0)]);
                        }
                    } else {
                        var_6 = internal_15(storage_1[msg.sender], block.timestamp, 0);
                        var_7 = ((var_6)) & 9223372036854775807;
                        if (var_7 >= uint64(var_1)) {
                            var_8 = (((phi_1e3a_11))) & 9223372036854775807;
                            var_9 = (((var_8) - uint64(var_1)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & ((phi_1e7f_10)));
                            var_10 = internal_13(var_0);
                            if (var_10 <= 0) {
                                var_106 = phi_1ed9_10;
                                if (address(var_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    var_11 = (((((var_9))))) >> 64 & 9223372036854775807;
                                    var_12 = (uint64(var_1)) + ((var_11));
                                    var_13 = ((((var_12)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (((phi_1f13_10))));
                                    require(uint32((storage_1[address(var_0)]) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(var_0)]) >> 160) <= uint32((storage_1[address(var_0)]) >> 192), Error(string));
                                    (var_14, var_15, var_16) = (uint32((storage_1[address(var_0)]) >> 160), uint32((storage_1[address(var_0)]) >> 192), uint32((storage_1[address(var_0)]) >> 192) - uint32((storage_1[address(var_0)]) >> 160));
                                    if (var_16 <= 10) {
                                        if (phi_2a5a_22 <= 20) {
                                            if (phi_2aa2_19 <= 30) {
                                                if (phi_2ae1_19 <= 40) {
                                                    if (phi_2b21_19 <= 50) {
                                                        var_108 = phi_2ba4_18;
                                                        if (phi_2b62_19 <= 60) {
                                                        } else {
                                                            var_108 = phi_2bae_18;
                                                            require(uint64(uint64(var_1)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(var_1)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_108 < 4294967295) {
                                                        var_17 = keccak256(abi.encode(var_108, 1 + storage_1[address(var_0)]));
                                                        storage[var_17] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_17]; // slot not recovered
                                                        storage[var_17].m1 = uint64(uint64(var_1)); // slot not recovered
                                                        var_18 = (uint32(((var_108) + 1)) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & (storage_1[address(var_0)]));
                                                        var_19 = (uint64((uint64(uint64(var_1)))) + ((uint64(uint64(var_1))) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(uint64(var_1))));
                                                        var_105 = phi_2c83_21;
                                                        label_0x1ed2:
                                                        storage_1[address(var_0)] = var_105;
                                                        var_106 = phi_1ed2_10;
                                                    } else {
                                                        revert();
                                                    }
                                                } else {
                                                    require(uint64(uint64(var_1)) > 1e8);
                                                }
                                            } else {
                                                require(uint64(uint64(var_1)) > 1e6);
                                            }
                                        } else {
                                            require(uint64(uint64(var_1)) > 10000);
                                        }
                                    } else {
                                        require(uint64(uint64(var_1)) > 100);
                                    }
                                    var_108 = phi_2a9d_18;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_20 = internal_15(uint64(var_1), 7612, storage_1[address(var_0)], block.timestamp);
                                var_105 = var_20;
                                goto label_0x1ed2;
                            }
                            storage_1[msg.sender] = var_106;
                        } else {
                            var_116 = phi_1e67_11;
                            var_117 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_21 = internal_61(msg.sender, var_0);
                if (var_21 > 0) {
                    if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_22 = internal_13(msg.sender);
                        if (var_22 <= 0) {
                            var_23 = internal_63(storage_3, block.timestamp, uint64(var_1), storage_3, uint64(var_1));
                            var_109 = phi_398c_14;
                        } else {
                            var_24 = internal_68(storage_3, block.timestamp, 0);
                            var_25 = ((var_24)) >> 64 & 9223372036854775807;
                            var_26 = ((var_25)) - (uint64(var_1));
                            var_27 = ((((((phi_425c_19)))) & 9223372036854775807) << (3795)) + ((~0 ^ 9223372036854775807 << (64)) & (0));
                            label_0x395e:
                            var_109 = phi_395e_14;
                        }
                    } else {
                        var_28 = (storage_3) & 9223372036854775807;
                        var_29 = ((var_28)) - (uint64(var_1));
                        var_30 = (((var_29)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
                        goto label_0x395e;
                    }
                    if (address(var_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_31 = internal_13(var_0);
                        if (var_31 <= 0) {
                            var_32 = internal_70(var_109, block.timestamp, uint64(var_1), var_109, uint64(var_1));
                            var_110 = phi_3a0b_14;
                        } else {
                            var_33 = internal_68(var_109, block.timestamp, 0);
                            var_34 = ((var_33)) >> 64 & 9223372036854775807;
                            var_35 = (((uint64(var_1) + (var_34)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & ((phi_2871_19)));
                            label_0x39dd:
                            var_110 = phi_39dd_14;
                        }
                    } else {
                        var_36 = (var_109) & 9223372036854775807;
                        var_37 = ((uint64(var_1) + (var_36)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (var_109));
                        goto label_0x39dd;
                    }
                    storage_3 = var_110;
                }
            } else {
                var_38 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_38 != 0);
                var_39 = mload((9e19));
                require(var_39 > 9e19);
                goto label_0x1d49;
            }
            var_40 = internal_13(var_0);
            if (var_40 <= 0) {
                var_41 = internal_53(storage_1[address(var_0)], storage_1[address(var_0)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(var_1));
                storage_1[address(var_0)] = var_41;
            } else {
                var_42 = internal_15(storage_1[address(var_0)], block.timestamp, uint64(var_1));
                var_43 = (uint64((uint64(var_1))) + ((uint64(var_1)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(var_1)));
                storage_1[address(var_0)] = var_43;
            }
            goto label_0x1ff4;
        } else {
            var_44 = internal_47(msg.sender);
            if (var_44 >= uint64(var_1)) {
                var_107 = address(this) == msg.sender;
                if (address(this) != msg.sender) {
                    var_107 = address(this) == address(var_0);
                }
                if (!var_107) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(var_0) != 0) {
                            var_45 = internal_31(msg.sender);
                            if (var_45 <= 0) {
                                var_46 = internal_31(var_0);
                                if (var_46 <= 0) {
                                    label_0x14cd:
                                } else {
                                    var_47 = uint32((storage_5[address(var_0)]) >> 160);
                                    if (var_47 == block.timestamp) {
                                        var_48 = ~0 + 2 ** 160 & ((storage_5[address(var_0)]));
                                        var_49 = uint32(((storage_5[address(var_0)])) >> 160);
                                        var_50 = ((storage_5[address(var_0)])) >> 192 & 9223372036854775807;
                                        var_51 = (~0 + 2 ** 1 << 255 & ((storage_5[address(var_0)]))) >> 255;
                                        (var_52, var_53, var_54, var_55) = (var_56, var_57, var_58, var_59);
                                        if (tx.origin - address(var_52) != 0) {
                                            require(1 == var_55);
                                            var_111 = 9723;
                                            var_112 = tx.origin;
                                            var_113 = var_53;
                                            var_114 = uint64(var_1);
                                            var_115 = 1;
                                        } else {
                                            if (1 - var_55 != 0) {
                                                var_118 = var_54;
                                                label_0x46df:
                                                var_119 = phi_46df_25;
                                                require(var_118 - uint64(var_1) <= var_118, Panic(17));
                                            } else {
                                                var_111 = 16617;
                                                var_112 = var_52;
                                                var_113 = var_53;
                                                var_114 = var_54 + uint64(var_1);
                                                var_115 = 1;
                                            }
                                        }
                                    } else {
                                        var_111 = uint64(var_1);
                                        // var_112 has no stack value on this path
                                        var_112 = unknown;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                        // var_114 has no stack value on this path
                                        var_114 = unknown;
                                        // var_115 has no stack value on this path
                                        var_115 = unknown;
                                    }
                                }
                                label_0xae7:
                                goto var_119; // unresolved dynamic jump
                            } else {
                                var_60 = uint32((storage_5[msg.sender]) >> 160);
                                if (var_60 == block.timestamp) {
                                    var_61 = ~0 + 2 ** 160 & ((storage_5[msg.sender]));
                                    var_62 = uint32(((storage_5[msg.sender])) >> 160);
                                    var_63 = ((storage_5[msg.sender])) >> 192 & 9223372036854775807;
                                    var_64 = (~0 + 2 ** 1 << 255 & ((storage_5[msg.sender]))) >> 255;
                                    (var_65, var_66, var_67, var_68) = (var_69, var_70, var_71, var_72);
                                    if (tx.origin - address(var_65) != 0) {
                                        require(!var_68);
                                        var_111 = 9723;
                                        var_112 = tx.origin;
                                        var_113 = var_66;
                                        var_114 = uint64(var_1);
                                        var_115 = 0;
                                    } else {
                                        if (0 - var_68 != 0) {
                                            var_118 = var_67;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_65, var_66, var_67 + uint64(var_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    var_111 = uint64(var_1);
                                    // var_112 has no stack value on this path
                                    var_112 = unknown;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                    // var_114 has no stack value on this path
                                    var_114 = unknown;
                                    // var_115 has no stack value on this path
                                    var_115 = unknown;
                                }
                            }
                        } else {
                            var_73 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_73 == block.timestamp) {
                                var_74 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_75 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_76 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_77 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_78, var_79, var_80, var_81) = (var_82, var_83, var_84, var_85);
                                if (tx.origin - address(var_78) != 0) {
                                    require(1 == var_81);
                                    var_111 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_112 = var_79;
                                    var_113 = uint64(var_1);
                                    var_114 = 1;
                                    // var_115 has no stack value on this path
                                    var_115 = unknown;
                                } else {
                                    if (1 - var_81 != 0) {
                                        var_86 = (var_80) - (uint64(var_1));
                                        var_111 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_112 = var_79;
                                        var_113 = var_86;
                                        var_114 = 0;
                                        // var_115 has no stack value on this path
                                        var_115 = unknown;
                                    } else {
                                        var_111 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_112 = var_79;
                                        var_113 = var_80 + uint64(var_1);
                                        var_114 = 1;
                                        // var_115 has no stack value on this path
                                        var_115 = unknown;
                                    }
                                }
                            } else {
                                var_111 = 1;
                                // var_112 has no stack value on this path
                                var_112 = unknown;
                                // var_113 has no stack value on this path
                                var_113 = unknown;
                                // var_114 has no stack value on this path
                                var_114 = unknown;
                                // var_115 has no stack value on this path
                                var_115 = unknown;
                            }
                        }
                    } else {
                        var_87 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_87 == block.timestamp) {
                            var_88 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_89 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_90 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_91 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_92, var_93, var_94, var_95) = (var_96, var_97, var_98, var_99);
                            if (tx.origin - address(var_92) != 0) {
                                require(!var_95);
                                var_111 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_112 = var_93;
                                var_113 = uint64(var_1);
                                var_114 = 0;
                                // var_115 has no stack value on this path
                                var_115 = unknown;
                            } else {
                                if (0 - var_95 != 0) {
                                    require(var_94 >= uint64(var_1));
                                    var_100 = (var_94) - (uint64(var_1));
                                    var_111 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_112 = var_93;
                                    var_113 = var_100;
                                    var_114 = 1;
                                    // var_115 has no stack value on this path
                                    var_115 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_92, var_93, var_94 + uint64(var_1), 0);
                                }
                            }
                        } else {
                            var_111 = 0;
                            // var_112 has no stack value on this path
                            var_112 = unknown;
                            // var_113 has no stack value on this path
                            var_113 = unknown;
                            // var_114 has no stack value on this path
                            var_114 = unknown;
                            // var_115 has no stack value on this path
                            var_115 = unknown;
                        }
                    }
                    var_101 = (uint32((var_113)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_112)));
                    var_102 = ((((var_114)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_101)));
                    var_103 = internal_42(var_102, var_115);
                    storage_5[address(phi_4325_22)] = var_103;
                    goto var_111; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_116 has no stack value on this path
                var_116 = unknown;
                // var_117 has no stack value on this path
                var_117 = unknown;
            }
        }
        internal_23(mload(var_116), var_117 + 32 + 32, var_116 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(msg.sender, var_0, uint64(var_1));
    }
    emit Transfer(indexed: msg.sender, indexed: address(var_0));
    // var_119 has no stack value on this path
    var_119 = unknown;
    goto label_0xae7;
    // unresolved phi origins: phi_1e3a_11, phi_1e67_11, phi_1e7f_10, phi_1ed2_10
    // unresolved phi origins: phi_1ed9_10, phi_1f13_10, phi_2871_19, phi_2a5a_22
    // unresolved phi origins: phi_2a9d_18, phi_2aa2_19, phi_2ae1_19, phi_2b21_19
    // unresolved phi origins: phi_2b62_19, phi_2ba4_18, phi_2bae_18, phi_2c83_21
    // unresolved phi origins: phi_395e_14, phi_398c_14, phi_39dd_14, phi_3a0b_14
    // unresolved phi origins: phi_425c_19, phi_4325_22, phi_46df_25
    // unstructured: unresolved dynamic jump at block 0x44a0 to phi_44a0_15
    // unstructured: unresolved dynamic jump at block 0x44a0 to phi_44a0_15
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_20
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_20
    // unstructured: unresolved dynamic jump at block 0x4325 to var_111
    // unstructured: unresolved dynamic jump at block 0xae7 to var_119
    // unstructured: unresolved dynamic jump at block 0x4325 to var_111
    // unstructured: unresolved dynamic jump at block 0xae7 to var_119
    // unstructured: unresolved dynamic jump at block 0xae7 to var_119
    // unstructured: unresolved dynamic jump at block 0xae7 to var_119
    // unstructured: unresolved dynamic jump at block 0xae7 to var_119
    // unstructured: block 0x23e not structured
    // unstructured: block 0x267 not structured
    // unstructured: block 0xed3 not structured
    // unstructured: block 0xef9 not structured
}

function func_b1ba3cb6(uint256 arg_0, uint256 arg_1) payable // selector 0xb1ba3cb6 {
    (var_0, var_1) = (calldataload((4)), calldataload((477) + 32));
    require(var_1 >= block.timestamp, Error(string));
    internal_75(var_0);
    return;
}

function deposit() payable // selector 0xd0e30db0 {
    if (0 - msg.value != 0) {
        require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
        var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
        require(var_0 != 0);
        var_1 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), msg.value);
        require(var_1 != 0);
        var_2 = mload((free_mem));
        var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1));
        require(var_3 != 0);
        var_4 = mload((1e6));
        if (false) {
            internal_5();
        }
        var_5 = ((var_4 / 1e6) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
        storage_3 = var_5;
        require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
        var_6 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
        require(var_6 != 0);
        if (false) {
            internal_5();
        }
        internal_82(msg.sender, msg.value / 1e6);
        emit Deposit(indexed: msg.sender, msg.value);
    } else {
    }
    return;
}

function allowance(address arg_0, address arg_1) view // selector 0xdd62ed3e {
    (var_0, var_1) = (calldataload((4)), calldataload((4) + 32));
    return storage_4[address(var_0)][address(var_1)];
}

function func_f7ff7d40() view // selector 0xf7ff7d40 {
    require(0 < 4, Panic(33));
    return 0;
}

function sync() // selector 0xfff6cae9 {
    (var_0, var_1) = internal_2();
    return (uint112(var_0), uint112(var_1));
}

// internal function at 0x461b
function internal_5() internal {
    revert(Panic(18));
}

// internal function at 0x14fd
function internal_2() internal returns (uint256, uint256) {
    var_0 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
    require(var_0 != 0);
    require((unknown + returndatasize()) - (unknown) >= 96);
    var_1 = mload(((free_mem)));
    var_2 = mload(((free_mem) + 32));
    require(mload((unknown) + 64) == uint32(mload((unknown) + 64)));
    (var_3, var_4, var_5) = (var_6, var_7, mload((free_mem) + 64));
    if (false) {
        internal_5();
    }
    if (uint112(var_3) - uint112(uint112(var_4) / 1e6) != 0) {
        var_8 = ((uint112(uint112(var_4) / 1e6)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
        storage_3 = var_8;
        require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
        var_9 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
        require(var_9 != 0);
        return (uint112(var_4) / 1e6, var_4);
    } else {
        return (uint112(var_4) / 1e6, var_4);
    }
}

// internal function at 0x466d
function internal_8() internal {
    revert(Panic(1));
}

// internal function at 0x4683
function internal_9(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    return (mload(param_1), mload(unknown + 32));
}

// internal function at 0x47b4
function internal_14(uint256 param_0) internal returns (uint256) {
    var_0 = mload(param_0 + 32) & ~0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    if (mload(param_0) < 3) {
        var_0 = mload(param_0 + 32) & ~0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff << (3 - mload(param_0) << 3) & ~0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    }
    return (var_0);
}

// internal function at 0x23e2
function internal_13(uint256 param_0) internal returns (uint256) {
    if (0 - extcodesize(param_0) != 0) {
        if (23 - extcodesize(param_0) != 0) {
            return (0);
        } else {
            var_0 = internal_14(free_mem);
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

// internal function at 0x2895
function internal_15(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    var_0 = (param_2) & 9223372036854775807;
    var_1 = uint32((param_2) >> 128);
    require(uint32((param_2) >> 192) < 4294967295, Error(string));
    require(uint32((param_2) >> 160) <= uint32((param_2) >> 192), Error(string));
    (var_2, var_3, var_4) = (uint32((param_2) >> 160), uint32((param_2) >> 192), uint32((param_2) >> 192) - uint32((param_2) >> 160));
    var_9 = 0;
    var_10 = var_0;
    if (var_3 <= 0) {
        var_8 = var_1 != 0;
        if (var_1 != 0) {
            var_8 = param_3 > var_1;
        }
        var_9 = 0;
        var_10 = var_0;
        if (var_8 != 0) {
            var_5 = (param_2) >> 64 & 9223372036854775807;
            if (false) {
                internal_5();
            }
            var_6 = ((var_5 * (param_3 - var_1) / 1577880000 + var_0 + (param_3 - var_1) * var_0 / 1051920000) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (param_2));
            var_9 = var_6;
            var_10 = param_1;
        }
    }
    var_7 = (uint32((var_10)) << 128) + ((~0 ^ 0xffffffff00000000000000000000000000000000) & (var_9));
    return (var_7);
}

// internal function at 0x1849
function internal_12(uint256 param_0, uint256 param_1) internal {
    var_0 = internal_13(param_0);
    require(var_0 > 0, Error(string));
    var_1 = internal_15(storage_1[address(param_0)], block.timestamp, 0);
    var_2 = (var_1) >> 64 & 9223372036854775807;
    require(var_2 >= uint64(unknown), Error(string));
    var_3 = (var_1) >> 64 & 9223372036854775807;
    var_4 = (((var_3 - uint64(unknown)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (var_1));
    storage_1[address(param_0)] = var_4;
    return;
}

// internal function at 0x4464
function internal_23(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_0 = 0;
    while (var_0 < param_0) {
        var_0 = 32 + phi_4470_0;
    }
    return;
    // unresolved phi origins: phi_4470_0
}

// internal function at 0x44b4
function internal_22(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_23(mload(param_0), param_1 + 32 + 32, param_0 + 32);
    return (32 + (~31 & 31 + mload(param_0)) + param_1 + 32);
}

// internal function at 0x1916
function internal_27(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(address(param_0) != 0, Error(string));
    require(address(param_1) != 0, Error(string));
    storage_4[address(param_0)][address(param_1)] = param_2;
    emit Approval(indexed: address(param_0), indexed: address(param_1), param_2);
    return;
}

// internal function at 0xad6
function internal_26(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_27(msg.sender, param_0, param_1);
    return (1);
}

// internal function at 0x48f1
function internal_32(uint256 param_0, uint256 param_1) internal returns (uint256) {
    internal_23(mload(param_0), param_1, param_0 + 32);
    return (mload(param_0) + unknown);
}

// internal function at 0x3e93
function internal_31(uint256 param_0) internal returns (uint256) {
    var_0 = internal_13(param_0);
    if (var_0 <= 0) {
        var_1 = internal_32(free_mem, free_mem + 36);
        var_2 = address(param_0).staticcall(free_mem + 36, var_1 - (free_mem + 36));
        if (returndatasize() == 0) {
            var_7 = 96;
        } else {
            var_7 = free_mem + 36;
        }
        var_8 = !var_2;
        if (var_2 != 0) {
            var_8 = 32 != mload(var_7);
        }
        if (!var_8) {
            var_3 = mload((32 + var_7));
            if (address(var_3) - address(address(this)) != 0) {
                var_4 = internal_32(free_mem, free_mem + 36);
                var_5 = address(param_0).staticcall(free_mem + 36, var_4 - (free_mem + 36));
                if (returndatasize() == 0) {
                    var_9 = 96;
                } else {
                    var_9 = free_mem + 36;
                }
                var_10 = !var_5;
                if (var_5 != 0) {
                    var_10 = 32 != mload(var_9);
                }
                if (!var_10) {
                    var_6 = mload((32 + var_9));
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

// internal function at 0x46a7
function internal_44() internal {
    revert(Panic(17));
}

// internal function at 0x4801
function internal_45(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256, uint256) {
    var_0 = 1;
    var_1 = 1;
    // var_2 has no stack value on this path
    var_2 = unknown;
    while (var_0 > 1) {
        var_3 = phi_480f_0;
        if (var_2 > ~0 / var_2) {
            internal_44();
            var_3 = phi_481b_0;
        }
        if (var_3 & 1 != 0) {
        }
        var_0 = phi_482f_0 >> 1;
        var_1 = phi_482f_2;
        var_2 = phi_482f_3 * phi_482f_3;
    }
    return (var_1, var_2);
    // unresolved phi origins: phi_480f_0, phi_481b_0, phi_482f_0, phi_482f_2
    // unresolved phi origins: phi_482f_3
}

// internal function at 0x48e5
function internal_43(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (param_0 != 0) {
        if (param_1 != 0) {
            if (param_1 == 1) {
                var_2 = phi_ae7_4;
            } else {
                if (param_1 == 2) {
                    if (param_0 > 255) {
                        internal_44();
                    }
                    var_2 = phi_ae7_4;
                    return (var_2);
                } else {
                    if (!((param_1 < 11) & (param_0 < 78) | (param_1 < 307) & (param_0 < 32))) {
                        (var_0, var_1) = internal_45(param_0, param_1, 0);
                        if (var_0 > ~0 / var_1) {
                            internal_44();
                        }
                        var_2 = var_1 * var_0;
                    } else {
                        var_2 = phi_ae7_4;
                        return (var_2);
                    }
                }
            }
        } else {
            var_2 = phi_ae7_4;
            return (var_2);
        }
    } else {
        var_2 = phi_ae7_4;
        return (var_2);
    }
    return (var_2);
    // unresolved phi origins: phi_ae7_4
}

// internal function at 0x43f1
function internal_42(uint256 param_0, uint256 param_1) internal returns (uint256) {
    var_0 = internal_43(1, 2);
    require(param_1 < var_0);
    return ((param_1 << 255) + ((~0 + var_0 << 255 ^ ~0) & param_0));
}

// internal function at 0x42f9
function internal_41(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal {
    var_0 = (uint32((param_2)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(param_1)));
    var_1 = (((param_3) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & (var_0));
    var_2 = internal_42(var_1, param_4);
    storage_5[address(unknown)] = var_2;
    return;
}

// internal function at 0x293d
function internal_30(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_59 = address(this) == address(param_0);
    if (address(this) != address(param_0)) {
        var_59 = address(this) == address(param_1);
    }
    if (!var_59) {
        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_0) != 0) {
            if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_1) != 0) {
                var_0 = internal_31(param_0);
                if (var_0 <= 0) {
                    var_1 = internal_31(param_1);
                    if (var_1 <= 0) {
                        return;
                    } else {
                        var_2 = uint32((storage_5[address(param_1)]) >> 160);
                        if (var_2 == block.timestamp) {
                            var_3 = ~0 + 2 ** 160 & ((storage_5[address(param_1)]));
                            var_4 = uint32(((storage_5[address(param_1)])) >> 160);
                            var_5 = ((storage_5[address(param_1)])) >> 192 & 9223372036854775807;
                            var_6 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_1)]))) >> 255;
                            (var_7, var_8, var_9, var_10) = (var_11, var_12, var_13, var_14);
                            if (tx.origin - address(var_7) != 0) {
                                require(1 == var_10);
                                var_60 = tx.origin;
                                var_61 = var_8;
                                var_62 = param_2;
                                var_63 = 1;
                                var_64 = 9723;
                            } else {
                                if (1 - var_10 != 0) {
                                    var_65 = 15913;
                                    var_66 = var_9;
                                    label_0x46df:
                                    require(var_66 - param_2 <= var_66, Panic(17));
                                    goto var_65; // unresolved dynamic jump
                                } else {
                                    var_60 = var_7;
                                    var_61 = var_8;
                                    var_62 = var_9 + param_2;
                                    var_63 = 1;
                                    var_64 = 16617;
                                }
                            }
                        } else {
                            // var_60 has no stack value on this path
                            var_60 = unknown;
                            // var_61 has no stack value on this path
                            var_61 = unknown;
                            // var_62 has no stack value on this path
                            var_62 = unknown;
                            // var_63 has no stack value on this path
                            var_63 = unknown;
                            var_64 = param_2;
                        }
                    }
                } else {
                    var_15 = uint32((storage_5[address(param_0)]) >> 160);
                    if (var_15 == block.timestamp) {
                        var_16 = ~0 + 2 ** 160 & ((storage_5[address(param_0)]));
                        var_17 = uint32(((storage_5[address(param_0)])) >> 160);
                        var_18 = ((storage_5[address(param_0)])) >> 192 & 9223372036854775807;
                        var_19 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_0)]))) >> 255;
                        (var_20, var_21, var_22, var_23) = (var_24, var_25, var_26, var_27);
                        if (tx.origin - address(var_20) != 0) {
                            require(!var_23);
                            var_60 = tx.origin;
                            var_61 = var_21;
                            var_62 = param_2;
                            var_63 = 0;
                            var_64 = 9723;
                        } else {
                            if (0 - var_23 != 0) {
                                var_65 = 15539;
                                var_66 = var_22;
                                goto label_0x46df;
                            } else {
                                internal_41(param_0, var_20, var_21, var_22 + param_2, 0);
                                return;
                            }
                        }
                    } else {
                        // var_60 has no stack value on this path
                        var_60 = unknown;
                        // var_61 has no stack value on this path
                        var_61 = unknown;
                        // var_62 has no stack value on this path
                        var_62 = unknown;
                        // var_63 has no stack value on this path
                        var_63 = unknown;
                        var_64 = param_2;
                    }
                }
            } else {
                var_28 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                if (var_28 == block.timestamp) {
                    var_29 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                    var_30 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                    var_31 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                    var_32 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                    (var_33, var_34, var_35, var_36) = (var_37, var_38, var_39, var_40);
                    if (tx.origin - address(var_33) != 0) {
                        require(1 == var_36);
                        var_60 = var_34;
                        var_61 = param_2;
                        var_62 = 1;
                        // var_63 has no stack value on this path
                        var_63 = unknown;
                        var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                    } else {
                        if (1 - var_36 != 0) {
                            var_41 = (var_35) - ((var_35));
                            var_60 = var_34;
                            var_61 = var_41;
                            var_62 = 0;
                            // var_63 has no stack value on this path
                            var_63 = unknown;
                            var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                        } else {
                            var_60 = var_34;
                            var_61 = var_35 + param_2;
                            var_62 = 1;
                            // var_63 has no stack value on this path
                            var_63 = unknown;
                            var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                        }
                    }
                } else {
                    // var_60 has no stack value on this path
                    var_60 = unknown;
                    // var_61 has no stack value on this path
                    var_61 = unknown;
                    // var_62 has no stack value on this path
                    var_62 = unknown;
                    // var_63 has no stack value on this path
                    var_63 = unknown;
                    var_64 = 1;
                }
            }
        } else {
            var_42 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
            if (var_42 == block.timestamp) {
                var_43 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                var_44 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                var_45 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                var_46 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                (var_47, var_48, var_49, var_50) = (var_51, var_52, var_53, var_54);
                if (tx.origin - address(var_47) != 0) {
                    require(!var_50);
                    var_60 = var_48;
                    var_61 = param_2;
                    var_62 = 0;
                    // var_63 has no stack value on this path
                    var_63 = unknown;
                    var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                } else {
                    if (0 - var_50 != 0) {
                        require(var_49 >= param_2);
                        var_55 = (var_49) - ((var_49));
                        var_60 = var_48;
                        var_61 = var_55;
                        var_62 = 1;
                        // var_63 has no stack value on this path
                        var_63 = unknown;
                        var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                    } else {
                        internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_47, var_48, var_49 + param_2, 0);
                        return;
                    }
                }
            } else {
                // var_60 has no stack value on this path
                var_60 = unknown;
                // var_61 has no stack value on this path
                var_61 = unknown;
                // var_62 has no stack value on this path
                var_62 = unknown;
                // var_63 has no stack value on this path
                var_63 = unknown;
                var_64 = 0;
            }
        }
        var_56 = (uint32((var_61)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_60)));
        var_57 = ((((var_62)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_56)));
        var_58 = internal_42(var_57, var_63);
        storage_5[address(phi_4325_9)] = var_58;
        goto var_64; // unresolved dynamic jump
    } else {
        return;
    }
    // unresolved phi origins: phi_4325_9
}

// internal function at 0x2604
function internal_48() internal {
    if (uint32(storage_2 >> 112) == block.timestamp) {
        var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
        require(var_0 != 0);
        var_1 = mload((uint112(storage_2)));
        require(uint112(var_1) >= uint112(storage_2));
        return;
    } else {
        return;
    }
}

// internal function at 0x26da
function internal_50(uint256 param_0) internal {
    var_0 = 2791;
    var_0 = param_0 & 9223372036854775807;
    goto var_0; // unresolved dynamic jump
}

// internal function at 0x116b
function internal_47(uint256 param_0) internal returns (uint256) {
    if (address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
        var_0 = internal_13(param_0);
        if (0 - var_0 != 0) {
            var_1 = (~0 + 2 ** (32) << (32) & (storage_1[address((32))])) >> (128);
            var_5 = var_1 > 0;
            if (var_1 > 0) {
                var_5 = block.timestamp > var_1;
            }
            var_6 = 0;
            if (var_5 != 0) {
                var_2 = (storage_1[address(param_0)]) >> 64 & 9223372036854775807;
                if (false) {
                    internal_5();
                }
                var_6 = (block.timestamp - var_1) * uint64(storage_1[address(param_0)]) / 1051920000 + var_2 * (block.timestamp - var_1) / 1577880000;
            }
            var_3 = (var_6) + (uint64(storage_1[address(param_0)]));
            var_4 = uint64(phi_2754_9);
        } else {
            internal_50(storage_1[address(param_0)]);
            // var_4 has no stack value on this path
            var_4 = unknown;
        }
        return (var_4);
    } else {
        internal_48();
        var_7 = 2791;
        var_7 = storage_3_0;
        goto var_7; // unresolved dynamic jump
    }
    // unresolved phi origins: phi_2754_9
}

// internal function at 0x2a43
function internal_53(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    require(uint32((param_2) >> 192) < 4294967295, Error(string));
    require(uint32((param_2) >> 160) <= uint32((param_2) >> 192), Error(string));
    (var_0, var_1, var_2) = (uint32((param_2) >> 160), uint32((param_2) >> 192), uint32((param_2) >> 192) - uint32((param_2) >> 160));
    if (var_2 <= 10) {
        if (var_2 <= 20) {
            if (var_2 <= 30) {
                if (var_2 <= 40) {
                    if (var_2 <= 50) {
                        if (var_2 <= 60) {
                        } else {
                            require(uint64(param_3) > 1e12);
                        }
                        revert();
                    } else {
                        require(uint64(param_3) > 1e10);
                    }
                    label_0x2be6:
                    if (var_1 < 4294967295) {
                        var_3 = keccak256(abi.encode(var_1, 1 + param_1));
                        storage[var_3] = address(param_3) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_3]; // slot not recovered
                        storage[var_3].m1 = uint64(param_3); // slot not recovered
                        var_4 = (uint32((var_1 + 1)) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & (param_2));
                        var_5 = (uint64((uint64(param_3))) + ((uint64(param_3)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(param_3)));
                        return (var_5);
                    } else {
                        revert();
                    }
                } else {
                    require(uint64(param_3) > 1e8);
                }
            } else {
                require(uint64(param_3) > 1e6);
            }
        } else {
            require(uint64(param_3) > 10000);
        }
    } else {
        require(uint64(param_3) > 100);
    }
    goto label_0x2be6;
}

// internal function at 0x2c8f
function internal_56(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    var_17 = address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
        var_17 = !var_0;
    }
    require(var_17 != 0, "ctp");
    require(uint32((storage_1[address(param_0)]) >> 192) < 4294967295, Error(string));
    require(uint32((storage_1[address(param_0)]) >> 160) <= uint32((storage_1[address(param_0)]) >> 192), Error(string));
    (var_1, var_2, var_3) = (uint32((storage_1[address(param_0)]) >> 160), uint32((storage_1[address(param_0)]) >> 192), uint32((storage_1[address(param_0)]) >> 192) - uint32((storage_1[address(param_0)]) >> 160));
    require(var_1 < var_2, "ctp");
    var_4 = (storage_1[address(param_0)]) & 9223372036854775807;
    if (var_4 >= uint64(unknown)) {
        var_5 = (((uint64(unknown)) & 9223372036854775807) - uint64((uint64(unknown))) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(unknown)));
        var_18 = var_5;
        var_19 = var_1;
        var_20 = uint64(unknown);
        while (true) {
            var_41 = phi_2dd1_4;
            var_42 = phi_2dd1_5;
            var_43 = var_20;
            var_44 = phi_2dd1_8;
            if (var_20 >= var_19) {
                label_0x315c:
                require(!var_44, "ctp");
                var_45 = phi_3190_0;
                var_46 = phi_3190_1;
                var_47 = phi_3190_3;
                var_48 = phi_3190_4;
                if (var_43 != var_42) {
                    var_6 = (uint32(((phi_3190_7))) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (((var_41))));
                    var_45 = phi_31a1_0;
                    var_46 = phi_31a1_1;
                    var_47 = phi_31a1_3;
                    var_48 = phi_31a1_9;
                }
                storage[var_47] = var_48; // slot not recovered
                var_49 = var_45;
                if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_7 = internal_15(var_46, 7612, var_45, block.timestamp);
                    var_49 = phi_31e9_9;
                }
                return (var_49);
            } else {
                var_8 = keccak256(abi.encode(var_20, var_18 + 1));
                var_21 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 == address(storage[var_8]); // slot not recovered
                var_22 = phi_2dda_3;
                var_23 = phi_2dda_7;
                var_24 = phi_2dda_8;
                var_25 = 64 + 96 + free_mem;
                if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != address(storage[var_8])) { // slot not recovered
                    var_9 = internal_13(mload(64 + 96 + free_mem));
                    var_21 = phi_2e4c_11 > phi_2e4c_10;
                    var_22 = phi_2e4c_3;
                    var_23 = phi_2e4c_7;
                    var_24 = phi_2e4c_8;
                    var_25 = phi_2e4c_9;
                }
                require(var_21 != 0, "ctp");
                if (mload(32 + var_25) <= var_24) {
                    if (mload(32 + var_25) - phi_2e83_8 != 0) {
                        var_39 = phi_3072_3;
                        var_40 = phi_3072_7;
                        if (address(mload(var_25)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            var_36 = phi_30b0_0;
                            var_37 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                            var_38 = var_25;
                            if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                var_36 = phi_30ec_0;
                                var_37 = address(mload(phi_30ec_9)) == address(param_3);
                                var_38 = phi_30ec_9;
                            }
                            if (!var_37) {
                                internal_12(mload(var_38), mload(32 + var_38));
                                var_39 = phi_3116_3;
                                var_40 = phi_3116_7;
                            } else {
                                var_10 = ((var_36)) >> 64 & 9223372036854775807;
                                var_39 = phi_310f_3;
                                var_40 = phi_310f_7;
                            }
                        }
                        var_11 = keccak256(abi.encode(var_40, 1 + var_39));
                        storage[var_11] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_11]; // slot not recovered
                        storage[var_11].m1 = 0; // slot not recovered
                        var_18 = var_39;
                        var_19 = phi_3128_6;
                        var_20 = var_40 + 1;
                        continue;
                    } else {
                        var_34 = phi_2f94_3;
                        var_35 = phi_2f94_7;
                        if (address(mload(var_25)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                        }
                        label_0x3043:
                        var_12 = keccak256(abi.encode(var_35, 1 + var_34));
                        storage[var_12] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_12]; // slot not recovered
                        storage[var_12].m1 = 0; // slot not recovered
                        var_41 = phi_3043_4;
                        var_42 = phi_3043_5;
                        var_43 = var_35 + 1;
                        var_44 = 0;
                        goto label_0x315c;
                    }
                    var_30 = phi_2fd1_0;
                    var_31 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                    var_32 = phi_2fd1_8;
                    var_33 = var_25;
                    if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                        var_30 = phi_300d_0;
                        var_31 = address(mload(phi_300d_9)) == address(param_3);
                        var_32 = phi_300d_8;
                        var_33 = phi_300d_9;
                    }
                    if (!var_31) {
                        internal_12(mload(var_33), var_32);
                        var_34 = phi_3037_3;
                        var_35 = phi_3037_7;
                    } else {
                        var_13 = ((var_30)) >> 64 & 9223372036854775807;
                        var_34 = phi_3030_3;
                        var_35 = phi_3030_7;
                    }
                    goto label_0x3043;
                } else {
                    var_14 = keccak256(abi.encode(var_23, 1 + var_22));
                    storage[var_14] = address(mload(var_25)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_14]; // slot not recovered
                    storage[var_14].m1 = mload(32 + var_25) - phi_2e83_8; // slot not recovered
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 == address(mload(var_25))) {
                        label_0x2f7e:
                        var_41 = phi_2f7e_4;
                        var_42 = phi_2f7e_5;
                        var_43 = phi_2f7e_7;
                        var_44 = 0;
                        goto label_0x315c;
                    } else {
                    }
                }
                var_26 = phi_2efb_0;
                var_27 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                var_28 = phi_2efb_8;
                var_29 = var_25;
                if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_26 = phi_2f37_0;
                    var_27 = address(mload(phi_2f37_9)) == address(param_3);
                    var_28 = phi_2f37_8;
                    var_29 = phi_2f37_9;
                }
                if (!var_27) {
                    internal_12(mload(var_29), var_28);
                    goto label_0x2f7e;
                } else {
                    var_15 = ((var_26)) >> 64 & 9223372036854775807;
                    var_16 = ((var_15)) - (((var_28)));
                    var_50 = phi_2f64_10;
                }
            }
            revert("ctp");
        }
        revert("ctp");
    } else {
        internal_23(38, 4 + 96 + free_mem + 32 + 32, free_mem + 32);
        var_50 = 32 + (~31 & 69) + 4 + 96 + free_mem + 32;
    }
    goto var_50; // unresolved dynamic jump
    // unresolved phi origins: phi_2dd1_4, phi_2dd1_5, phi_2dd1_8, phi_2dda_3
    // unresolved phi origins: phi_2dda_7, phi_2dda_8, phi_2e4c_10, phi_2e4c_11
    // unresolved phi origins: phi_2e4c_3, phi_2e4c_7, phi_2e4c_8, phi_2e4c_9
    // unresolved phi origins: phi_2e83_8, phi_2efb_0, phi_2efb_8, phi_2f37_0
    // unresolved phi origins: phi_2f37_8, phi_2f37_9, phi_2f64_10, phi_2f7e_4
    // unresolved phi origins: phi_2f7e_5, phi_2f7e_7, phi_2f94_3, phi_2f94_7
    // unresolved phi origins: phi_2fd1_0, phi_2fd1_8, phi_300d_0, phi_300d_8
    // unresolved phi origins: phi_300d_9, phi_3030_3, phi_3030_7, phi_3037_3
    // unresolved phi origins: phi_3037_7, phi_3043_4, phi_3043_5, phi_3072_3
    // unresolved phi origins: phi_3072_7, phi_30b0_0, phi_30ec_0, phi_30ec_9
    // unresolved phi origins: phi_310f_3, phi_310f_7, phi_3116_3, phi_3116_7
    // unresolved phi origins: phi_3128_6, phi_3190_0, phi_3190_1, phi_3190_3
    // unresolved phi origins: phi_3190_4, phi_3190_7, phi_31a1_0, phi_31a1_1
    // unresolved phi origins: phi_31a1_3, phi_31a1_9, phi_31e9_9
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
    var_15 = address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
        var_15 = !var_0;
    }
    require(var_15 != 0);
    var_16 = address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_1 = internal_13(param_1);
        var_16 = !var_1;
    }
    require(var_16 != 0);
    require(uint32((storage_1[address(param_0)]) >> 192) < 4294967295, Error(string));
    require(uint32((storage_1[address(param_0)]) >> 160) <= uint32((storage_1[address(param_0)]) >> 192), Error(string));
    (var_2, var_3, var_4) = (uint32((storage_1[address(param_0)]) >> 160), uint32((storage_1[address(param_0)]) >> 192), uint32((storage_1[address(param_0)]) >> 192) - uint32((storage_1[address(param_0)]) >> 160));
    require(var_2 < var_3);
    var_5 = (storage_1[address(param_0)]) & 9223372036854775807;
    if (var_5 >= uint64(unknown)) {
        storage_1[address(param_0)] = storage_1[address(param_0)] - uint64(unknown);
        if (var_3 - var_2 > 18446744073709551615) {
            internal_59();
        }
        if (var_3 - var_2 != 0) {
            var_17 = var_3 - var_2;
            label_0x33ec:
            var_39 = var_17 - 1;
            var_17 = var_39;
            if (var_17 - 1 != 0) {
                goto label_0x33ec;
            }
        }
        var_18 = var_2;
        while (true) {
            if (var_18 >= var_3) {
                label_0x3790:
                var_32 = storage_1[address(param_2)];
                var_33 = 0;
                var_34 = phi_3790_7;
            } else {
                var_6 = keccak256(abi.encode(var_18, 1 + storage_1[address(param_0)]));
                var_19 = address(storage[var_6]) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1; // slot not recovered
                var_20 = phi_3420_3;
                var_21 = phi_3420_5;
                var_22 = phi_3420_7;
                var_23 = 64 + 64 + 96 + free_mem + 32 + 32 * (var_3 - var_2);
                if (address(storage[var_6]) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) { // slot not recovered
                    var_7 = internal_13(mload(64 + 64 + 96 + free_mem + 32 + 32 * (var_3 - var_2)));
                    var_19 = phi_34a7_12 > 0;
                    var_20 = phi_34a7_3;
                    var_21 = phi_34a7_5;
                    var_22 = phi_34a7_7;
                    var_23 = phi_34a7_9;
                }
                require(var_19 != 0);
                if (mload(32 + var_23) <= var_21) {
                    if (mload(32 + phi_34de_9) - phi_34de_5 != 0) {
                        var_29 = !phi_36a8_7;
                        var_30 = phi_36a8_7;
                        if (phi_34de_7 != 0) {
                            var_8 = ((phi_36a8_7)) - (1);
                            if (var_8 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_29 = address(mload(mload(32 + 32 * phi_36d7_13 + 96 + free_mem))) != phi_36d7_11;
                            var_30 = phi_36d7_7;
                        }
                        if (!var_29) {
                            if (var_30 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_31 = phi_3742_3;
                        } else {
                            if (var_30 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_31 = phi_3715_3;
                        }
                        var_9 = keccak256(abi.encode(var_31, 1 + storage_1[address(param_0)]));
                        storage[var_9] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_9]; // slot not recovered
                        storage[var_9].m1 = 0; // slot not recovered
                        var_18 = var_31 + 1;
                        continue;
                    } else {
                        var_26 = !phi_35da_7;
                        var_27 = phi_35da_7;
                        if (phi_34de_7 != 0) {
                        }
                        label_0x3620:
                        if (!var_26) {
                            if (var_27 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_28 = phi_3661_3;
                        } else {
                            if (var_27 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_28 = phi_3638_3;
                        }
                        var_10 = keccak256(abi.encode(var_28, 1 + storage_1[address(param_0)]));
                        storage[var_10] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_10]; // slot not recovered
                        storage[var_10].m1 = 0; // slot not recovered
                        goto label_0x3790;
                    }
                    var_11 = ((phi_35da_7)) - (1);
                    if (var_11 >= var_3 - var_2) {
                        internal_60();
                    }
                    var_26 = address(mload(mload(32 + 32 * phi_3608_13 + 96 + free_mem))) != phi_3608_11;
                    var_27 = phi_3608_7;
                    goto label_0x3620;
                } else {
                    var_12 = keccak256(abi.encode(var_20, 1 + storage_1[address(param_0)]));
                    storage[var_12] = address(mload(phi_34de_9)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_12]; // slot not recovered
                    storage[var_12].m1 = mload(32 + phi_34de_9) - phi_34de_5; // slot not recovered
                    var_24 = !phi_34eb_7;
                    var_25 = phi_34eb_7;
                    if (var_22 != 0) {
                    }
                    label_0x356f:
                    if (!var_24) {
                        if (var_25 >= var_3 - var_2) {
                            internal_60();
                        }
                    } else {
                        if (var_25 >= var_3 - var_2) {
                            internal_60();
                        }
                    }
                    goto label_0x3790;
                }
                var_13 = ((phi_34eb_7)) - (1);
                if (var_13 >= var_3 - var_2) {
                    internal_60();
                }
                var_24 = address(mload(mload(32 + 32 * phi_3557_13 + 96 + free_mem))) != phi_3557_11;
                var_25 = phi_3557_7;
                goto label_0x356f;
            }
            while (var_33 < var_34) {
                var_35 = phi_37b6_11;
                if (var_33 >= var_3 - var_2) {
                    internal_60();
                    var_35 = phi_37c5_11;
                }
                var_36 = phi_37cc_14;
                var_37 = mload(mload(32 + 32 * phi_37cc_16 + 96 + free_mem));
                var_38 = var_35;
                if (var_35 >= var_3 - var_2) {
                    internal_60();
                    var_36 = phi_37e3_14;
                    var_37 = phi_37e3_15;
                    var_38 = phi_37e3_17;
                }
                var_14 = internal_53(storage_1[address(param_2)], var_36, var_37, mload(32 + mload(32 + 32 * var_38 + 96 + free_mem)));
                var_32 = phi_37fb_12;
                var_33 = 1 + phi_37fb_11;
                var_34 = phi_37fb_7;
            }
            storage_1[address(param_2)] = var_32;
            return;
        }
        revert();
    } else {
        internal_23(38, 4 + 96 + free_mem + 32 + 32, free_mem + 32);
        revert();
    }
    // unresolved phi origins: phi_3420_3, phi_3420_5, phi_3420_7, phi_34a7_12
    // unresolved phi origins: phi_34a7_3, phi_34a7_5, phi_34a7_7, phi_34a7_9
    // unresolved phi origins: phi_34de_5, phi_34de_7, phi_34de_9, phi_34eb_7
    // unresolved phi origins: phi_3557_11, phi_3557_13, phi_3557_7, phi_35da_7
    // unresolved phi origins: phi_3608_11, phi_3608_13, phi_3608_7, phi_3638_3
    // unresolved phi origins: phi_3661_3, phi_36a8_7, phi_36d7_11, phi_36d7_13
    // unresolved phi origins: phi_36d7_7, phi_3715_3, phi_3742_3, phi_3790_7
    // unresolved phi origins: phi_37b6_11, phi_37c5_11, phi_37cc_14, phi_37cc_16
    // unresolved phi origins: phi_37e3_14, phi_37e3_15, phi_37e3_17, phi_37fb_11
    // unresolved phi origins: phi_37fb_12, phi_37fb_7
}

// internal function at 0x3815
function internal_61(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (address(param_0) - address(param_1) != 0) {
        var_0 = internal_13(param_0);
        var_4 = var_0 > 0;
        if (var_0 > 0) {
            var_1 = internal_13(param_1);
            var_4 = var_1 > 0;
        }
        if (!var_4) {
            var_2 = internal_13(param_0);
            var_5 = !var_2;
            if (var_2 == 0) {
                var_3 = internal_13(param_1);
                var_5 = !var_3;
            }
            var_6 = var_5;
            if (var_5 != 0) {
                var_6 = address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
            }
            var_7 = var_6;
            if (var_6 != 0) {
                var_7 = address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
            }
            if (!var_7) {
                var_8 = 1;
            } else {
                var_8 = 0;
            }
        } else {
            var_8 = 0;
        }
    } else {
        var_8 = 0;
    }
    return (var_8);
}

// internal function at 0x4382
function internal_64(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    var_0 = (param_0) >> 128 & 9223372036854775807;
    var_1 = (param_0) >> 224;
    var_4 = var_1 != 0;
    if (var_1 != 0) {
        var_4 = param_1 > var_1;
    }
    var_3 = 0;
    if (var_4 != 0) {
        var_2 = (((var_0 + var_0 * (param_1 - var_1) / 1577880000) & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & (param_0));
        var_3 = (uint32(unknown) << 224) + ((~0 ^ 0xffffffff00000000000000000000000000000000000000000000000000000000) & var_2);
    }
    return (var_3);
}

// internal function at 0x427c
function internal_63(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    var_0 = internal_64(param_0, param_1, 0);
    var_1 = (var_0) >> 128 & 9223372036854775807;
    var_2 = (var_1) - (unknown);
    return (((var_2 & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & var_0));
}

// internal function at 0x3a5d
function internal_68(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    var_0 = (param_0) >> 64 & 9223372036854775807;
    var_1 = uint32((param_0) >> 192);
    var_4 = var_1 != 0;
    if (var_1 != 0) {
        var_4 = param_1 > var_1;
    }
    var_5 = 0;
    if (var_4 != 0) {
        var_2 = (((var_0 + var_0 * (param_1 - var_1) / 1051920000) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (param_0));
        var_3 = (uint32((unknown)) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & (var_2));
        var_5 = var_3;
    }
    return (var_5);
}

// internal function at 0x42a8
function internal_70(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    var_0 = internal_64(param_0, param_1, 0);
    var_1 = (var_0) >> 128 & 9223372036854775807;
    var_2 = (((unknown + var_1 & 9223372036854775807) << 128) + ((~0 ^ 0x7fffffffffffffff00000000000000000000000000000000) & var_0));
    return (var_2);
}

// internal function at 0x1a3b
function internal_29(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(address(param_0) != 0);
    require(address(param_1) != 0);
    if (0 - uint64(unknown) != 0) {
        if (address(param_1) - address(param_2) != 0) {
            internal_30(param_1, param_2, uint64(unknown));
            var_102 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_102 = address(param_1) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_102 = address(param_2) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_102) {
                label_0x1d49:
                if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(param_1);
                    if (var_0 <= 0) {
                        if (address(param_2) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_2);
                            if (var_1 <= 0) {
                                internal_58(param_1, param_2, uint64(unknown));
                            } else {
                                var_2 = internal_56(param_1, param_2, storage_1[address(param_2)], uint64(unknown), storage_1[address(param_2)]);
                                storage_1[address(param_2)] = var_2;
                            }
                        } else {
                            var_3 = internal_56(param_1, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(unknown), storage_1[address(param_2)]);
                        }
                    } else {
                        var_4 = internal_15(storage_1[address(param_1)], block.timestamp, 0);
                        var_5 = ((var_4)) & 9223372036854775807;
                        if (var_5 >= uint64(unknown)) {
                            var_6 = (((phi_1e3a_3))) & 9223372036854775807;
                            var_7 = (((var_6) - uint64(unknown)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & ((phi_1e7f_2)));
                            var_8 = internal_13(param_2);
                            if (var_8 <= 0) {
                                var_104 = phi_1ed9_2;
                                if (address(param_2) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    var_9 = (((((var_7))))) >> 64 & 9223372036854775807;
                                    var_10 = (uint64(unknown)) + ((var_9));
                                    var_11 = ((((var_10)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (((phi_1f13_2))));
                                    require(uint32((storage_1[address(param_2)]) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(param_2)]) >> 160) <= uint32((storage_1[address(param_2)]) >> 192), Error(string));
                                    (var_12, var_13, var_14) = (uint32((storage_1[address(param_2)]) >> 160), uint32((storage_1[address(param_2)]) >> 192), uint32((storage_1[address(param_2)]) >> 192) - uint32((storage_1[address(param_2)]) >> 160));
                                    if (var_14 <= 10) {
                                        if (phi_2a5a_14 <= 20) {
                                            if (phi_2aa2_11 <= 30) {
                                                if (phi_2ae1_11 <= 40) {
                                                    if (phi_2b21_11 <= 50) {
                                                        var_106 = phi_2ba4_10;
                                                        if (phi_2b62_11 <= 60) {
                                                        } else {
                                                            var_106 = phi_2bae_10;
                                                            require(uint64(uint64(unknown)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(unknown)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_106 < 4294967295) {
                                                        var_15 = keccak256(abi.encode(var_106, 1 + storage_1[address(param_2)]));
                                                        storage[var_15] = address(param_1) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_15]; // slot not recovered
                                                        storage[var_15].m1 = uint64(uint64(unknown)); // slot not recovered
                                                        var_16 = (uint32(((var_106) + 1)) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & (storage_1[address(((var_106) + 1))]));
                                                        var_17 = (uint64((uint64(uint64(unknown)))) + ((uint64(uint64(unknown))) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(uint64(unknown))));
                                                        var_103 = phi_2c83_13;
                                                        label_0x1ed2:
                                                        storage_1[address(param_2)] = var_103;
                                                        var_104 = phi_1ed2_2;
                                                    } else {
                                                        revert();
                                                    }
                                                } else {
                                                    require(uint64(uint64(unknown)) > 1e8);
                                                }
                                            } else {
                                                require(uint64(uint64(unknown)) > 1e6);
                                            }
                                        } else {
                                            require(uint64(uint64(unknown)) > 10000);
                                        }
                                    } else {
                                        require(uint64(uint64(unknown)) > 100);
                                    }
                                    var_106 = phi_2a9d_10;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_18 = internal_15(uint64(unknown), 7612, storage_1[address(param_2)], block.timestamp);
                                var_103 = var_18;
                                goto label_0x1ed2;
                            }
                            storage_1[address(param_1)] = var_104;
                        } else {
                            var_114 = phi_1e67_3;
                            var_115 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_19 = internal_61(param_1, param_2);
                if (var_19 > 0) {
                    if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_20 = internal_13(param_1);
                        if (var_20 <= 0) {
                            var_21 = internal_63(storage_3, block.timestamp, uint64(unknown), storage_3, uint64(unknown));
                            var_107 = phi_398c_6;
                        } else {
                            var_22 = internal_68(storage_3, block.timestamp, 0);
                            var_23 = ((var_22)) >> 64 & 9223372036854775807;
                            var_24 = ((var_23)) - (uint64(unknown));
                            var_25 = ((((((phi_425c_11)))) & 9223372036854775807) << (3795)) + ((~0 ^ 9223372036854775807 << (64)) & (0));
                            label_0x395e:
                            var_107 = phi_395e_6;
                        }
                    } else {
                        var_26 = (storage_3) & 9223372036854775807;
                        var_27 = ((var_26)) - (uint64(unknown));
                        var_28 = (((var_27)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
                        goto label_0x395e;
                    }
                    if (address(param_2) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_29 = internal_13(param_2);
                        if (var_29 <= 0) {
                            var_30 = internal_70(var_107, block.timestamp, uint64(unknown), var_107, uint64(unknown));
                            var_108 = phi_3a0b_6;
                        } else {
                            var_31 = internal_68(var_107, block.timestamp, 0);
                            var_32 = ((var_31)) >> 64 & 9223372036854775807;
                            var_33 = (((uint64(unknown) + (var_32)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & ((phi_2871_11)));
                            label_0x39dd:
                            var_108 = phi_39dd_6;
                        }
                    } else {
                        var_34 = (var_107) & 9223372036854775807;
                        var_35 = ((uint64(unknown) + (var_34)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (var_107));
                        goto label_0x39dd;
                    }
                    storage_3 = var_108;
                }
            } else {
                var_36 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_36 != 0);
                var_37 = mload((9e19));
                require(var_37 > 9e19);
                goto label_0x1d49;
            }
            var_38 = internal_13(param_2);
            if (var_38 <= 0) {
                var_39 = internal_53(storage_1[address(param_2)], storage_1[address(param_2)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(unknown));
                storage_1[address(param_2)] = var_39;
            } else {
                var_40 = internal_15(storage_1[address(param_2)], block.timestamp, uint64(unknown));
                var_41 = (uint64((uint64(unknown))) + ((uint64(unknown)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(unknown)));
                storage_1[address(param_2)] = var_41;
            }
            goto label_0x1ff4;
        } else {
            var_42 = internal_47(param_1);
            if (var_42 >= uint64(unknown)) {
                var_105 = address(this) == address(param_1);
                if (address(this) != address(param_1)) {
                    var_105 = address(this) == address(param_2);
                }
                if (!var_105) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_1) != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_2) != 0) {
                            var_43 = internal_31(param_1);
                            if (var_43 <= 0) {
                                var_44 = internal_31(param_2);
                                if (var_44 <= 0) {
                                } else {
                                    var_45 = uint32((storage_5[address(param_2)]) >> 160);
                                    if (var_45 == block.timestamp) {
                                        var_46 = ~0 + 2 ** 160 & ((storage_5[address(param_2)]));
                                        var_47 = uint32(((storage_5[address(param_2)])) >> 160);
                                        var_48 = ((storage_5[address(param_2)])) >> 192 & 9223372036854775807;
                                        var_49 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_2)]))) >> 255;
                                        (var_50, var_51, var_52, var_53) = (var_54, var_55, var_56, var_57);
                                        if (tx.origin - address(var_50) != 0) {
                                            require(1 == var_53);
                                            var_109 = 9723;
                                            var_110 = tx.origin;
                                            var_111 = var_51;
                                            var_112 = uint64(unknown);
                                            var_113 = 1;
                                        } else {
                                            if (1 - var_53 != 0) {
                                                var_116 = 15913;
                                                var_117 = var_52;
                                                label_0x46df:
                                                require(var_117 - uint64(unknown) <= var_117, Panic(17));
                                                goto var_116; // unresolved dynamic jump
                                            } else {
                                                var_109 = 16617;
                                                var_110 = var_50;
                                                var_111 = var_51;
                                                var_112 = var_52 + uint64(unknown);
                                                var_113 = 1;
                                            }
                                        }
                                    } else {
                                        var_109 = uint64(unknown);
                                        // var_110 has no stack value on this path
                                        var_110 = unknown;
                                        // var_111 has no stack value on this path
                                        var_111 = unknown;
                                        // var_112 has no stack value on this path
                                        var_112 = unknown;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    }
                                }
                            } else {
                                var_58 = uint32((storage_5[address(param_1)]) >> 160);
                                if (var_58 == block.timestamp) {
                                    var_59 = ~0 + 2 ** 160 & ((storage_5[address(param_1)]));
                                    var_60 = uint32(((storage_5[address(param_1)])) >> 160);
                                    var_61 = ((storage_5[address(param_1)])) >> 192 & 9223372036854775807;
                                    var_62 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_1)]))) >> 255;
                                    (var_63, var_64, var_65, var_66) = (var_67, var_68, var_69, var_70);
                                    if (tx.origin - address(var_63) != 0) {
                                        require(!var_66);
                                        var_109 = 9723;
                                        var_110 = tx.origin;
                                        var_111 = var_64;
                                        var_112 = uint64(unknown);
                                        var_113 = 0;
                                    } else {
                                        if (0 - var_66 != 0) {
                                            var_116 = 15539;
                                            var_117 = var_65;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(param_1, var_63, var_64, var_65 + uint64(unknown), 0);
                                            emit Transfer(indexed: address(param_1), indexed: address(param_2));
                                            return;
                                        }
                                    }
                                } else {
                                    var_109 = uint64(unknown);
                                    // var_110 has no stack value on this path
                                    var_110 = unknown;
                                    // var_111 has no stack value on this path
                                    var_111 = unknown;
                                    // var_112 has no stack value on this path
                                    var_112 = unknown;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                }
                            }
                        } else {
                            var_71 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_71 == block.timestamp) {
                                var_72 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_73 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_74 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_75 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_76, var_77, var_78, var_79) = (var_80, var_81, var_82, var_83);
                                if (tx.origin - address(var_76) != 0) {
                                    require(1 == var_79);
                                    var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_110 = var_77;
                                    var_111 = uint64(unknown);
                                    var_112 = 1;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                } else {
                                    if (1 - var_79 != 0) {
                                        var_84 = (var_78) - (uint64(unknown));
                                        var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_110 = var_77;
                                        var_111 = var_84;
                                        var_112 = 0;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    } else {
                                        var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_110 = var_77;
                                        var_111 = var_78 + uint64(unknown);
                                        var_112 = 1;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    }
                                }
                            } else {
                                var_109 = 1;
                                // var_110 has no stack value on this path
                                var_110 = unknown;
                                // var_111 has no stack value on this path
                                var_111 = unknown;
                                // var_112 has no stack value on this path
                                var_112 = unknown;
                                // var_113 has no stack value on this path
                                var_113 = unknown;
                            }
                        }
                    } else {
                        var_85 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_85 == block.timestamp) {
                            var_86 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_87 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_88 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_89 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_90, var_91, var_92, var_93) = (var_94, var_95, var_96, var_97);
                            if (tx.origin - address(var_90) != 0) {
                                require(!var_93);
                                var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_110 = var_91;
                                var_111 = uint64(unknown);
                                var_112 = 0;
                                // var_113 has no stack value on this path
                                var_113 = unknown;
                            } else {
                                if (0 - var_93 != 0) {
                                    require(var_92 >= uint64(unknown));
                                    var_98 = (var_92) - (uint64(unknown));
                                    var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_110 = var_91;
                                    var_111 = var_98;
                                    var_112 = 1;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_90, var_91, var_92 + uint64(unknown), 0);
                                }
                            }
                        } else {
                            var_109 = 0;
                            // var_110 has no stack value on this path
                            var_110 = unknown;
                            // var_111 has no stack value on this path
                            var_111 = unknown;
                            // var_112 has no stack value on this path
                            var_112 = unknown;
                            // var_113 has no stack value on this path
                            var_113 = unknown;
                        }
                    }
                    var_99 = (uint32((var_111)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_110)));
                    var_100 = ((((var_112)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_99)));
                    var_101 = internal_42(var_100, var_113);
                    storage_5[address(phi_4325_14)] = var_101;
                    goto var_109; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_114 has no stack value on this path
                var_114 = unknown;
                // var_115 has no stack value on this path
                var_115 = unknown;
            }
        }
        internal_23(mload(var_114), var_115 + 32 + 32, var_114 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(param_1, param_2, uint64(unknown));
    }
    emit Transfer(indexed: address(param_1), indexed: address(param_2));
    return;
    // unresolved phi origins: phi_1e3a_3, phi_1e67_3, phi_1e7f_2, phi_1ed2_2
    // unresolved phi origins: phi_1ed9_2, phi_1f13_2, phi_2871_11, phi_2a5a_14
    // unresolved phi origins: phi_2a9d_10, phi_2aa2_11, phi_2ae1_11, phi_2b21_11
    // unresolved phi origins: phi_2b62_11, phi_2ba4_10, phi_2bae_10, phi_2c83_13
    // unresolved phi origins: phi_395e_6, phi_398c_6, phi_39dd_6, phi_3a0b_6
    // unresolved phi origins: phi_425c_11, phi_4325_14
}

// internal function at 0x2011
function internal_73(uint256 param_0, uint256 param_1) internal {
    var_0 = internal_13(param_0);
    require(var_0 > 0);
    var_1 = internal_15(storage_1[address(param_0)], block.timestamp, 0);
    var_2 = (var_1) >> 64 & 9223372036854775807;
    storage_1[address(param_0)] = ((uint64(unknown) + var_2 & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & var_1);
    return;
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
        require((unknown + returndatasize()) - (unknown) >= 96);
        var_1 = mload(((free_mem)));
        var_2 = mload(((free_mem) + 32));
        require(mload((unknown) + 64) == uint32(mload((unknown) + 64)));
        (var_3, var_4, var_5) = (var_6, var_7, mload((free_mem) + 64));
        if (!(uint112(var_4) * 10000 + 9975 * msg.value)) {
            internal_5();
        }
        require(9975 * msg.value * uint112(var_3) / (uint112(var_4) * 10000 + 9975 * msg.value) >= param_0);
        require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
        var_8 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
        require(var_8 != 0);
        var_9 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1), msg.value);
        require(var_9 != 0);
        var_10 = mload((free_mem + (returndatasize() + 31 & ~31)));
        var_11 = internal_76(9975 * msg.value * uint112(var_3) / (uint112(var_4) * 10000 + 9975 * msg.value), 0, tx.origin, free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31), free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 36);
        require(extcodesize(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)) != 0);
        var_12 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call.swap(...); // args not recovered
        require(var_12 != 0);
        var_13 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_13 != 0);
        require((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32 + returndatasize()) - (unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) >= 96);
        var_14 = mload(((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32)));
        var_15 = mload(((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 32));
        require(mload((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64) == uint32(mload((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64)));
        (var_16, var_17, var_18) = (var_19, var_20, mload((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64));
        if (false) {
            internal_5();
        }
        if (uint112(var_16) - uint112(uint112(var_17) / 1e6) != 0) {
            var_21 = ((uint112(uint112(var_17) / 1e6)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
            storage_3 = var_21;
            require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
            var_22 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
            require(var_22 != 0);
        } else {
        }
        return;
    } else {
        return;
    }
}

// internal function at 0x453e
function internal_77(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    require(calldataload(param_1)) == address((calldataload(param_1)));
    require(calldataload(param_1 + 32)) == address((calldataload(param_1 + 32)));
    return (calldataload(param_1), calldataload(param_1 + 32), calldataload(64 + unknown));
}

// internal function at 0x236e
function internal_78(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_0 = storage_4[address((param_0))][address((param_1))];
    if (var_0 == ~0) {
        return;
    } else {
        require(var_0 >= param_2, Error(string));
        require(address(param_0) != 0, Error(string));
        require(address(param_1) != 0, Error(string));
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
            var_102 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_102 = msg.sender == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_102 = address(param_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_102) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(msg.sender);
                    if (var_0 <= 0) {
                        if (address(param_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_0);
                            if (var_1 <= 0) {
                                internal_58(msg.sender, param_0, uint64(param_1));
                            } else {
                                var_2 = internal_56(msg.sender, param_0, storage_1[address(param_0)], uint64(param_1), storage_1[address(param_0)]);
                                storage_1[address(param_0)] = var_2;
                            }
                        } else {
                            var_3 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(param_1), storage_1[address(param_0)]);
                        }
                    } else {
                        var_4 = internal_15(storage_1[msg.sender], block.timestamp, 0);
                        var_5 = ((var_4)) & 9223372036854775807;
                        if (var_5 >= uint64(param_1)) {
                            var_6 = (((phi_1e3a_7))) & 9223372036854775807;
                            var_7 = (((var_6) - uint64(param_1)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & ((phi_1e7f_6)));
                            var_8 = internal_13(param_0);
                            if (var_8 <= 0) {
                                var_104 = phi_1ed9_6;
                                if (address(param_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    var_9 = (((((var_7))))) >> 64 & 9223372036854775807;
                                    var_10 = (uint64(((var_9)))) + ((var_9));
                                    var_11 = ((((var_10)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (((phi_1f13_6))));
                                    require(uint32((storage_1[address(param_0)]) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(param_0)]) >> 160) <= uint32((storage_1[address(param_0)]) >> 192), Error(string));
                                    (var_12, var_13, var_14) = (uint32((storage_1[address(param_0)]) >> 160), uint32((storage_1[address(param_0)]) >> 192), uint32((storage_1[address(param_0)]) >> 192) - uint32((storage_1[address(param_0)]) >> 160));
                                    if (var_14 <= 10) {
                                        if (phi_2a5a_18 <= 20) {
                                            if (phi_2aa2_15 <= 30) {
                                                if (phi_2ae1_15 <= 40) {
                                                    if (phi_2b21_15 <= 50) {
                                                        var_106 = phi_2ba4_14;
                                                        if (phi_2b62_15 <= 60) {
                                                        } else {
                                                            var_106 = phi_2bae_14;
                                                            require(uint64(uint64(param_1)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(param_1)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_106 < 4294967295) {
                                                        var_15 = keccak256(abi.encode(var_106, 1 + storage_1[address(param_0)]));
                                                        storage[var_15] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_15]; // slot not recovered
                                                        storage[var_15].m1 = uint64(uint64(param_1)); // slot not recovered
                                                        var_16 = (uint32(((var_106) + 1)) << 192) + ((~0 ^ 0xffffffff000000000000000000000000000000000000000000000000) & (storage_1[address(param_0)]));
                                                        var_17 = (uint64((uint64(uint64(param_1)))) + ((uint64(uint64(param_1))) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(uint64(param_1))));
                                                        var_103 = phi_2c83_17;
                                                        label_0x1ed2:
                                                        storage_1[address(param_0)] = var_103;
                                                        var_104 = phi_1ed2_6;
                                                    } else {
                                                        revert();
                                                    }
                                                } else {
                                                    require(uint64(uint64(param_1)) > 1e8);
                                                }
                                            } else {
                                                require(uint64(uint64(param_1)) > 1e6);
                                            }
                                        } else {
                                            require(uint64(uint64(param_1)) > 10000);
                                        }
                                    } else {
                                        require(uint64(uint64(param_1)) > 100);
                                    }
                                    var_106 = phi_2a9d_14;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_18 = internal_15(uint64(param_1), 7612, storage_1[address(param_0)], block.timestamp);
                                var_103 = var_18;
                                goto label_0x1ed2;
                            }
                            storage_1[msg.sender] = var_104;
                        } else {
                            var_114 = phi_1e67_7;
                            var_115 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_19 = internal_61(msg.sender, param_0);
                if (var_19 > 0) {
                    if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_20 = internal_13(msg.sender);
                        if (var_20 <= 0) {
                            var_21 = internal_63(storage_3, block.timestamp, uint64(param_1), storage_3, uint64(param_1));
                            var_107 = phi_398c_10;
                        } else {
                            var_22 = internal_68(storage_3, block.timestamp, 0);
                            var_23 = ((var_22)) >> 64 & 9223372036854775807;
                            var_24 = ((var_23)) - (uint64(((var_23))));
                            var_25 = ((((((phi_425c_15)))) & 9223372036854775807) << (3795)) + ((~0 ^ 9223372036854775807 << (64)) & (0));
                            label_0x395e:
                            var_107 = phi_395e_10;
                        }
                    } else {
                        var_26 = (storage_3) & 9223372036854775807;
                        var_27 = ((var_26)) - (uint64(((var_26))));
                        var_28 = (((var_27)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
                        goto label_0x395e;
                    }
                    if (address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_29 = internal_13(param_0);
                        if (var_29 <= 0) {
                            var_30 = internal_70(var_107, block.timestamp, uint64(param_1), var_107, uint64(param_1));
                            var_108 = phi_3a0b_10;
                        } else {
                            var_31 = internal_68(var_107, block.timestamp, 0);
                            var_32 = ((var_31)) >> 64 & 9223372036854775807;
                            var_33 = (((uint64(param_1) + (var_32)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & ((phi_2871_15)));
                            label_0x39dd:
                            var_108 = phi_39dd_10;
                        }
                    } else {
                        var_34 = (var_107) & 9223372036854775807;
                        var_35 = ((uint64(param_1) + (var_34)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (var_107));
                        goto label_0x39dd;
                    }
                    storage_3 = var_108;
                }
            } else {
                var_36 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_36 != 0);
                var_37 = mload((9e19));
                require(var_37 > 9e19);
                goto label_0x1d49;
            }
            var_38 = internal_13(param_0);
            if (var_38 <= 0) {
                var_39 = internal_53(storage_1[address(param_0)], storage_1[address(param_0)], 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(param_1));
                storage_1[address(param_0)] = var_39;
            } else {
                var_40 = internal_15(storage_1[address(param_0)], block.timestamp, uint64(param_1));
                var_41 = (uint64((uint64(param_1))) + ((uint64(param_1)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(param_1)));
                storage_1[address(param_0)] = var_41;
            }
            goto label_0x1ff4;
        } else {
            var_42 = internal_47(msg.sender);
            if (var_42 >= uint64(param_1)) {
                var_105 = address(this) == msg.sender;
                if (address(this) != msg.sender) {
                    var_105 = address(this) == address(param_0);
                }
                if (!var_105) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_0) != 0) {
                            var_43 = internal_31(msg.sender);
                            if (var_43 <= 0) {
                                var_44 = internal_31(param_0);
                                if (var_44 <= 0) {
                                    label_0x14cd:
                                } else {
                                    var_45 = uint32((storage_5[address(param_0)]) >> 160);
                                    if (var_45 == block.timestamp) {
                                        var_46 = ~0 + 2 ** 160 & ((storage_5[address(param_0)]));
                                        var_47 = uint32(((storage_5[address(param_0)])) >> 160);
                                        var_48 = ((storage_5[address(param_0)])) >> 192 & 9223372036854775807;
                                        var_49 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_0)]))) >> 255;
                                        (var_50, var_51, var_52, var_53) = (var_54, var_55, var_56, var_57);
                                        if (tx.origin - address(var_50) != 0) {
                                            require(1 == var_53);
                                            var_109 = 9723;
                                            var_110 = tx.origin;
                                            var_111 = var_51;
                                            var_112 = uint64(param_1);
                                            var_113 = 1;
                                        } else {
                                            if (1 - var_53 != 0) {
                                                var_116 = var_52;
                                                label_0x46df:
                                                var_117 = phi_46df_21;
                                                require(var_116 - uint64(param_1) <= var_116, Panic(17));
                                            } else {
                                                var_109 = 16617;
                                                var_110 = var_50;
                                                var_111 = var_51;
                                                var_112 = var_52 + uint64(param_1);
                                                var_113 = 1;
                                            }
                                        }
                                    } else {
                                        var_109 = uint64(param_1);
                                        // var_110 has no stack value on this path
                                        var_110 = unknown;
                                        // var_111 has no stack value on this path
                                        var_111 = unknown;
                                        // var_112 has no stack value on this path
                                        var_112 = unknown;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    }
                                }
                                label_0xae7:
                                goto var_117; // unresolved dynamic jump
                            } else {
                                var_58 = uint32((storage_5[msg.sender]) >> 160);
                                if (var_58 == block.timestamp) {
                                    var_59 = ~0 + 2 ** 160 & ((storage_5[msg.sender]));
                                    var_60 = uint32(((storage_5[msg.sender])) >> 160);
                                    var_61 = ((storage_5[msg.sender])) >> 192 & 9223372036854775807;
                                    var_62 = (~0 + 2 ** 1 << 255 & ((storage_5[msg.sender]))) >> 255;
                                    (var_63, var_64, var_65, var_66) = (var_67, var_68, var_69, var_70);
                                    if (tx.origin - address(var_63) != 0) {
                                        require(!var_66);
                                        var_109 = 9723;
                                        var_110 = tx.origin;
                                        var_111 = var_64;
                                        var_112 = uint64(param_1);
                                        var_113 = 0;
                                    } else {
                                        if (0 - var_66 != 0) {
                                            var_116 = var_65;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_63, var_64, var_65 + uint64(param_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    var_109 = uint64(param_1);
                                    // var_110 has no stack value on this path
                                    var_110 = unknown;
                                    // var_111 has no stack value on this path
                                    var_111 = unknown;
                                    // var_112 has no stack value on this path
                                    var_112 = unknown;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                }
                            }
                        } else {
                            var_71 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_71 == block.timestamp) {
                                var_72 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_73 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_74 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_75 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_76, var_77, var_78, var_79) = (var_80, var_81, var_82, var_83);
                                if (tx.origin - address(var_76) != 0) {
                                    require(1 == var_79);
                                    var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_110 = var_77;
                                    var_111 = uint64(param_1);
                                    var_112 = 1;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                } else {
                                    if (1 - var_79 != 0) {
                                        var_84 = (var_78) - (uint64((var_78)));
                                        var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_110 = var_77;
                                        var_111 = var_84;
                                        var_112 = 0;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    } else {
                                        var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_110 = var_77;
                                        var_111 = var_78 + uint64(param_1);
                                        var_112 = 1;
                                        // var_113 has no stack value on this path
                                        var_113 = unknown;
                                    }
                                }
                            } else {
                                var_109 = 1;
                                // var_110 has no stack value on this path
                                var_110 = unknown;
                                // var_111 has no stack value on this path
                                var_111 = unknown;
                                // var_112 has no stack value on this path
                                var_112 = unknown;
                                // var_113 has no stack value on this path
                                var_113 = unknown;
                            }
                        }
                    } else {
                        var_85 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_85 == block.timestamp) {
                            var_86 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_87 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_88 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_89 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_90, var_91, var_92, var_93) = (var_94, var_95, var_96, var_97);
                            if (tx.origin - address(var_90) != 0) {
                                require(!var_93);
                                var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_110 = var_91;
                                var_111 = uint64(param_1);
                                var_112 = 0;
                                // var_113 has no stack value on this path
                                var_113 = unknown;
                            } else {
                                if (0 - var_93 != 0) {
                                    require(var_92 >= uint64(param_1));
                                    var_98 = (var_92) - (uint64((var_92)));
                                    var_109 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_110 = var_91;
                                    var_111 = var_98;
                                    var_112 = 1;
                                    // var_113 has no stack value on this path
                                    var_113 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_90, var_91, var_92 + uint64(param_1), 0);
                                }
                            }
                        } else {
                            var_109 = 0;
                            // var_110 has no stack value on this path
                            var_110 = unknown;
                            // var_111 has no stack value on this path
                            var_111 = unknown;
                            // var_112 has no stack value on this path
                            var_112 = unknown;
                            // var_113 has no stack value on this path
                            var_113 = unknown;
                        }
                    }
                    var_99 = (uint32((var_111)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_110)));
                    var_100 = ((((var_112)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_99)));
                    var_101 = internal_42(var_100, var_113);
                    storage_5[address(phi_4325_18)] = var_101;
                    goto var_109; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_114 has no stack value on this path
                var_114 = unknown;
                // var_115 has no stack value on this path
                var_115 = unknown;
            }
        }
        internal_23(mload(var_114), var_115 + 32 + 32, var_114 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(msg.sender, param_0, uint64(param_1));
    }
    emit Transfer(indexed: msg.sender, indexed: address(param_0));
    // var_117 has no stack value on this path
    var_117 = unknown;
    goto label_0xae7;
    // unresolved phi origins: phi_1e3a_7, phi_1e67_7, phi_1e7f_6, phi_1ed2_6
    // unresolved phi origins: phi_1ed9_6, phi_1f13_6, phi_2871_15, phi_2a5a_18
    // unresolved phi origins: phi_2a9d_14, phi_2aa2_15, phi_2ae1_15, phi_2b21_15
    // unresolved phi origins: phi_2b62_15, phi_2ba4_14, phi_2bae_14, phi_2c83_17
    // unresolved phi origins: phi_395e_10, phi_398c_10, phi_39dd_10, phi_3a0b_10
    // unresolved phi origins: phi_425c_15, phi_4325_18, phi_46df_21
}

// internal function at 0x2462
function internal_80(uint256 param_0, uint256 param_1) internal {
    if (0 - param_0 != 0) {
        var_0 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_0 != 0);
        require((unknown + returndatasize()) - (unknown) >= 96);
        var_1 = mload(((free_mem)));
        var_2 = mload(((free_mem) + 32));
        require(mload((unknown) + 64) == uint32(mload((unknown) + 64)));
        (var_3, var_4, var_5) = (var_6, var_7, mload((free_mem) + 64));
        if (!(9975 * param_0 + uint112(var_3) * 10000)) {
            internal_5();
        }
        require(uint112(var_4) * param_0 * 9975 / (9975 * param_0 + uint112(var_3) * 10000) >= param_1);
        var_8 = internal_81(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, param_0);
        var_9 = internal_76(0, uint112(var_4) * param_0 * 9975 / (9975 * param_0 + uint112(var_3) * 10000), msg.sender, free_mem + (returndatasize() + 31 & ~31), free_mem + (returndatasize() + 31 & ~31) + 36);
        require(extcodesize(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)) != 0);
        var_10 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call.swap(...); // args not recovered
        require(var_10 != 0);
        (var_11, var_12) = internal_2();
        return;
    } else {
        return;
    }
}

// internal function at 0x2865
function internal_83(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    var_0 = internal_68(param_0, param_1, 0);
    var_1 = (var_0) >> 64 & 9223372036854775807;
    var_2 = (((unknown + var_1) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (var_0));
    return (var_2);
}

// internal function at 0x1673
function internal_82(uint256 param_0, uint256 param_1) internal {
    require(address(param_0) != 0, "_m2");
    require(address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0, "_m2");
    var_0 = internal_13(param_0);
    require(var_0 > 0, "_m2");
    if (0 - uint64(unknown) != 0) {
        var_1 = internal_83(storage_3, block.timestamp, uint64(unknown), uint64(unknown), unknown);
        storage_3 = var_1;
        var_2 = internal_15(storage_1[address(param_1)], block.timestamp, storage_1[address(param_1)]);
        storage_1[address(param_1)] = uint64(unknown) + var_2;
        emit Transfer(indexed: 0, indexed: address(param_1), uint64(unknown));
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
    return ((param_0 << unknown) + ((~0 + var_0 << param_1 ^ ~0) & unknown));
}

// internal function at 0x2767
function internal_84() internal {
    var_2 = !uint8(storage_0 / 256);
    if (uint8(storage_0 / 256) == 0) {
        var_2 = !uint8(storage_0);
    }
    var_3 = !var_2;
    if (var_2 == 0) {
        if (extcodesize(address(this)) == 0) {
        }
        var_3 = !phi_279c_1;
    }
    if (!(!var_3)) revert error_0x0dc149f0();
    storage_0 = 1 | ~255 & storage_0;
    if (uint8(storage_0 / 256) == 0) {
        storage_0 = 256 | ~65280 & storage_0;
    }
    var_4 = tx.origin == msg.sender;
    if (tx.origin == msg.sender) {
        var_4 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 == msg.sender;
    }
    require(var_4 != 0);
    var_0 = (~0 + 2 ** (1) << (1) & (storage_2)) >> (255);
    require(!var_0);
    var_1 = internal_85(storage_2, 255, 1, 1);
    storage_2 = var_1;
    if (uint8(storage_0 / 256) != 0) {
        return;
    } else {
        storage_0 = ~65280 & storage_0;
        return;
    }
    // unresolved phi origins: phi_279c_1
}

