// decompiled by cfg-decompiler (CFG structuring pilot)

// constants:
bytes32 constant const_16b33788 = 0x16b33788edba7f1ceb7811fdcdee8a2b2de7e57f32a0c1116cfe0597e356c26c;
bytes32 constant const_9b5b890a = 0x9b5b890a0f02029d8dd4178241ee58dc32dca7430928bfe0a9948e1ed64ae887;

// storage:
bool storage_0; // slot 0, offset 0
bool storage_0_1; // slot 0, offset 1
struct struct_1 {
    uint256 m0;
    address m1;
}
mapping(address => mapping(uint256 => struct_1)) storage_1; // slot 1, offset 0
uint112 storage_2; // slot 2, offset 0
uint32 storage_2_14; // slot 2, offset 14
uint256 storage_3; // slot 3, offset 0
uint32 storage_3_24; // slot 3, offset 24
mapping(address => mapping(address => uint256)) storage_4; // slot 4, offset 0
mapping(address => address) storage_5; // slot 5, offset 0
mapping(address => uint256) storage_6; // slot 6, offset 0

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
    var_0 = uint32((storage_3) >> 192);
    var_1 = (storage_3) >> 224;
    var_2 = var_0 > 0;
    if (var_0 > 0) {
        var_2 = block.timestamp > var_0;
    }
    if (var_2 != 0) {
        if (false) {
            internal_5();
        }
    }
    var_3 = var_1 > 0;
    if (var_1 > 0) {
        var_3 = block.timestamp > var_1;
    }
    if (var_3 != 0) {
        if (false) {
            internal_5();
        }
    }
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
    return storage_1[var_0].m0;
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
        var_2 = (storage_1[address(var_0)].m0) >> 64 & 9223372036854775807;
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
    storage_6[msg.sender] = var_0 + storage_6[msg.sender];
    log(topics: [const_16b33788, msg.sender], data: [var_0]); // event not recovered
    var_5 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_5 != 0);
    var_6 = mload((msg.sender));
    if (!var_6) {
        internal_5();
    }
    internal_73(msg.sender, uint112(2 * var_2) * var_0 / var_6);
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
            var_2 = (~0 + 2 ** (32) << (32) & (storage_1[address(var_0)].m0)) >> (128);
            var_4 = var_2 > 0;
            if (var_2 > 0) {
                var_4 = block.timestamp > var_2;
            }
            if (var_4 != 0) {
                var_3 = (storage_1[address(var_0)].m0) >> 64 & 9223372036854775807;
                if (false) {
                    internal_5();
                }
            }
        } else {
            internal_50(storage_1[address(var_0)].m0);
        }
        return mem[free_mem..free_mem + 32]; // return data not recovered
    } else {
        internal_48();
        var_5 = 2791;
        var_5 = storage_3_0;
        goto var_5; // unresolved dynamic jump
    }
    // unstructured: no CFG block at 0x70a08231
    // unstructured: unresolved dynamic jump at block 0xae7 to var_5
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
    var_5 = (storage_6[msg.sender]) - (var_0);
    storage_6[msg.sender] = var_5;
    log(topics: [const_9b5b890a, msg.sender], data: [var_0]); // event not recovered
    var_6 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.totalSupply();
    require(var_6 != 0);
    var_7 = mload((0));
    if (!var_7) {
        internal_5();
    }
    var_8 = internal_13(msg.sender);
    require(var_8 > 0, Error(string));
    var_9 = internal_15(storage_1[msg.sender].m0, block.timestamp, 0);
    var_10 = (var_9) >> 64 & 9223372036854775807;
    require(var_10 >= uint64(uint112(2 * var_2) * var_0 / var_7), Error(string));
    var_11 = (var_9) >> 64 & 9223372036854775807;
    var_12 = (((var_11 - uint64(uint112(2 * var_2) * var_0 / var_7)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (var_9));
    storage_1[msg.sender].m0 = var_12;
    return;
}

function func_92fc46f3(address arg_0, uint256 arg_1) view // selector 0x92fc46f3 {
    (var_0, var_1) = (calldataload((4)), calldataload(32 + (1245)));
    return (address(storage_1[address(var_0)].m1[var_1]), storage_1[address(var_0)].m1[var_1].m1);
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
            var_86 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_86 = msg.sender == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_86 = address(var_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_86) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_2 = internal_13(msg.sender);
                    if (var_2 <= 0) {
                        if (address(var_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_3 = internal_13(var_0);
                            if (var_3 <= 0) {
                                internal_58(msg.sender, var_0, uint64(var_1));
                            } else {
                                var_4 = internal_56(msg.sender, var_0, storage_1[address(var_0)].m0, uint64(var_1), keccak256(abi.encode(address(var_0), 1)));
                                storage_1[address(var_0)].m0 = var_4;
                            }
                        } else {
                            var_5 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(var_1), keccak256(abi.encode(address(var_0), 1)));
                        }
                    } else {
                        var_6 = internal_15(storage_1[msg.sender].m0, block.timestamp, 0);
                        var_7 = ((var_6)) & 9223372036854775807;
                        if (var_7 >= uint64(var_1)) {
                            var_8 = internal_13(var_0);
                            if (var_8 <= 0) {
                                var_88 = phi_1ed9_10;
                                if (address(var_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    require(uint32((storage_1[address(var_0)].m0) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(var_0)].m0) >> 160) <= uint32((storage_1[address(var_0)].m0) >> 192), Error(string));
                                    (var_9, var_10, var_11) = (uint32((storage_1[address(var_0)].m0) >> 160), uint32((storage_1[address(var_0)].m0) >> 192), uint32((storage_1[address(var_0)].m0) >> 192) - uint32((storage_1[address(var_0)].m0) >> 160));
                                    if (var_11 <= 10) {
                                        if (phi_2a5a_22 <= 20) {
                                            if (phi_2aa2_19 <= 30) {
                                                if (phi_2ae1_19 <= 40) {
                                                    if (phi_2b21_19 <= 50) {
                                                        var_90 = phi_2ba4_18;
                                                        if (phi_2b62_19 <= 60) {
                                                        } else {
                                                            var_90 = phi_2bae_18;
                                                            require(uint64(uint64(var_1)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(var_1)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_90 < 4294967295) {
                                                        storage_1[address(var_0)].m1[var_90] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(var_0)].m1[var_90];
                                                        storage_1[address(var_0)].m1[var_90].m1 = uint64(uint64(var_1));
                                                        var_87 = phi_2c83_21;
                                                        label_0x1ed2:
                                                        storage_1[address(var_0)].m0 = var_87;
                                                        var_88 = phi_1ed2_10;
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
                                    var_90 = phi_2a9d_18;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_12 = internal_15(uint64(var_1), 7612, storage_1[address(var_0)].m0, block.timestamp);
                                var_87 = var_12;
                                goto label_0x1ed2;
                            }
                            storage_1[msg.sender].m0 = var_88;
                        } else {
                            var_99 = phi_1e67_11;
                            var_100 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_13 = internal_61(msg.sender, var_0);
                if (var_13 > 0) {
                    if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_14 = internal_13(msg.sender);
                        if (var_14 <= 0) {
                            var_15 = internal_63(storage_3, block.timestamp, uint64(var_1), storage_3, uint64(var_1));
                            var_91 = phi_398c_14;
                        } else {
                            var_16 = internal_68(storage_3, block.timestamp, 0);
                            label_0x395e:
                            var_91 = phi_395e_14;
                        }
                    } else {
                        goto label_0x395e;
                    }
                    if (address(var_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_17 = internal_13(var_0);
                        if (var_17 <= 0) {
                            var_18 = internal_70(var_91, block.timestamp, uint64(var_1), var_91, uint64(var_1));
                            var_92 = phi_3a0b_14;
                        } else {
                            var_19 = internal_68(var_91, block.timestamp, 0);
                            label_0x39dd:
                            var_92 = phi_39dd_14;
                        }
                    } else {
                        goto label_0x39dd;
                    }
                    storage_3 = var_92;
                }
            } else {
                var_20 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_20 != 0);
                var_21 = mload((9e19));
                require(var_21 > 9e19);
                goto label_0x1d49;
            }
            var_22 = internal_13(var_0);
            if (var_22 <= 0) {
                var_23 = internal_53(keccak256(abi.encode(address(var_0), 1)), storage_1[address(var_0)].m0, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(var_1));
                storage_1[address(var_0)].m0 = var_23;
            } else {
                var_24 = internal_15(storage_1[address(var_0)].m0, block.timestamp, uint64(var_1));
                var_25 = (uint64((uint64(var_1))) + ((uint64(var_1)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(var_1)));
                storage_1[address(var_0)].m0 = var_25;
            }
            goto label_0x1ff4;
        } else {
            var_26 = internal_47(msg.sender);
            if (var_26 >= uint64(var_1)) {
                var_89 = address(this) == msg.sender;
                if (address(this) != msg.sender) {
                    var_89 = address(this) == address(var_0);
                }
                if (!var_89) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(var_0) != 0) {
                            var_27 = internal_31(msg.sender);
                            if (var_27 <= 0) {
                                var_28 = internal_31(var_0);
                                if (var_28 <= 0) {
                                    label_0x14cd:
                                } else {
                                    var_29 = uint32((storage_5[address(var_0)]) >> 160);
                                    if (var_29 == block.timestamp) {
                                        var_30 = ~0 + 2 ** 160 & ((storage_5[address(var_0)]));
                                        var_31 = uint32(((storage_5[address(var_0)])) >> 160);
                                        var_32 = ((storage_5[address(var_0)])) >> 192 & 9223372036854775807;
                                        var_33 = (~0 + 2 ** 1 << 255 & ((storage_5[address(var_0)]))) >> 255;
                                        (var_34, var_35, var_36, var_37) = (var_38, var_39, var_40, var_41);
                                        if (tx.origin - address(var_34) != 0) {
                                            require(1 == var_37);
                                            var_93 = 9723;
                                            var_94 = var_0;
                                            var_95 = tx.origin;
                                            var_96 = var_35;
                                            var_97 = uint64(var_1);
                                            var_98 = 1;
                                        } else {
                                            if (1 - var_37 != 0) {
                                                var_101 = var_36;
                                                label_0x46df:
                                                var_102 = phi_46df_25;
                                                require(var_101 - uint64(var_1) <= var_101, Panic(17));
                                            } else {
                                                var_93 = 16617;
                                                var_94 = var_0;
                                                var_95 = var_34;
                                                var_96 = var_35;
                                                var_97 = var_36 + uint64(var_1);
                                                var_98 = 1;
                                            }
                                        }
                                    } else {
                                        var_93 = uint64(var_1);
                                        var_94 = 1;
                                        // var_95 has no stack value on this path
                                        var_95 = unknown;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                        // var_97 has no stack value on this path
                                        var_97 = unknown;
                                        // var_98 has no stack value on this path
                                        var_98 = unknown;
                                    }
                                }
                                label_0xae7:
                                goto var_102; // unresolved dynamic jump
                            } else {
                                var_42 = uint32((storage_5[msg.sender]) >> 160);
                                if (var_42 == block.timestamp) {
                                    var_43 = ~0 + 2 ** 160 & ((storage_5[msg.sender]));
                                    var_44 = uint32(((storage_5[msg.sender])) >> 160);
                                    var_45 = ((storage_5[msg.sender])) >> 192 & 9223372036854775807;
                                    var_46 = (~0 + 2 ** 1 << 255 & ((storage_5[msg.sender]))) >> 255;
                                    (var_47, var_48, var_49, var_50) = (var_51, var_52, var_53, var_54);
                                    if (tx.origin - address(var_47) != 0) {
                                        require(!var_50);
                                        var_93 = 9723;
                                        var_94 = msg.sender;
                                        var_95 = tx.origin;
                                        var_96 = var_48;
                                        var_97 = uint64(var_1);
                                        var_98 = 0;
                                    } else {
                                        if (0 - var_50 != 0) {
                                            var_101 = var_49;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_47, var_48, var_49 + uint64(var_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    var_93 = uint64(var_1);
                                    var_94 = 0;
                                    // var_95 has no stack value on this path
                                    var_95 = unknown;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                    // var_97 has no stack value on this path
                                    var_97 = unknown;
                                    // var_98 has no stack value on this path
                                    var_98 = unknown;
                                }
                            }
                        } else {
                            var_55 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_55 == block.timestamp) {
                                var_56 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_57 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_58 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_59 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_60, var_61, var_62, var_63) = (var_64, var_65, var_66, var_67);
                                if (tx.origin - address(var_60) != 0) {
                                    require(1 == var_63);
                                    var_93 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_94 = tx.origin;
                                    var_95 = var_61;
                                    var_96 = uint64(var_1);
                                    var_97 = 1;
                                    // var_98 has no stack value on this path
                                    var_98 = unknown;
                                } else {
                                    if (1 - var_63 != 0) {
                                        var_68 = (var_62) - (uint64(var_1));
                                        var_93 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_94 = var_60;
                                        var_95 = var_61;
                                        var_96 = var_68;
                                        var_97 = 0;
                                        // var_98 has no stack value on this path
                                        var_98 = unknown;
                                    } else {
                                        var_93 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_94 = var_60;
                                        var_95 = var_61;
                                        var_96 = var_62 + uint64(var_1);
                                        var_97 = 1;
                                        // var_98 has no stack value on this path
                                        var_98 = unknown;
                                    }
                                }
                            } else {
                                var_93 = 1;
                                // var_94 has no stack value on this path
                                var_94 = unknown;
                                // var_95 has no stack value on this path
                                var_95 = unknown;
                                // var_96 has no stack value on this path
                                var_96 = unknown;
                                // var_97 has no stack value on this path
                                var_97 = unknown;
                                // var_98 has no stack value on this path
                                var_98 = unknown;
                            }
                        }
                    } else {
                        var_69 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_69 == block.timestamp) {
                            var_70 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_71 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_72 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_73 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_74, var_75, var_76, var_77) = (var_78, var_79, var_80, var_81);
                            if (tx.origin - address(var_74) != 0) {
                                require(!var_77);
                                var_93 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_94 = tx.origin;
                                var_95 = var_75;
                                var_96 = uint64(var_1);
                                var_97 = 0;
                                // var_98 has no stack value on this path
                                var_98 = unknown;
                            } else {
                                if (0 - var_77 != 0) {
                                    require(var_76 >= uint64(var_1));
                                    var_82 = (var_76) - (uint64(var_1));
                                    var_93 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_94 = var_74;
                                    var_95 = var_75;
                                    var_96 = var_82;
                                    var_97 = 1;
                                    // var_98 has no stack value on this path
                                    var_98 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_74, var_75, var_76 + uint64(var_1), 0);
                                }
                            }
                        } else {
                            var_93 = 0;
                            // var_94 has no stack value on this path
                            var_94 = unknown;
                            // var_95 has no stack value on this path
                            var_95 = unknown;
                            // var_96 has no stack value on this path
                            var_96 = unknown;
                            // var_97 has no stack value on this path
                            var_97 = unknown;
                            // var_98 has no stack value on this path
                            var_98 = unknown;
                        }
                    }
                    var_83 = (uint32((var_96)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_95)));
                    var_84 = ((((var_97)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_83)));
                    var_85 = internal_42(var_84, var_98);
                    storage_5[address(var_94)] = var_85;
                    goto var_93; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_99 has no stack value on this path
                var_99 = unknown;
                // var_100 has no stack value on this path
                var_100 = unknown;
            }
        }
        internal_23(mload(var_99), var_100 + 32 + 32, var_99 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(msg.sender, var_0, uint64(var_1));
    }
    emit Transfer(indexed: msg.sender, indexed: address(var_0));
    // var_102 has no stack value on this path
    var_102 = unknown;
    goto label_0xae7;
    // unresolved phi origins: phi_1e67_11, phi_1ed2_10, phi_1ed9_10, phi_2a5a_22
    // unresolved phi origins: phi_2a9d_18, phi_2aa2_19, phi_2ae1_19, phi_2b21_19
    // unresolved phi origins: phi_2b62_19, phi_2ba4_18, phi_2bae_18, phi_2c83_21
    // unresolved phi origins: phi_395e_14, phi_398c_14, phi_39dd_14, phi_3a0b_14
    // unresolved phi origins: phi_46df_25
    // unstructured: unresolved dynamic jump at block 0x44a0 to phi_44a0_15
    // unstructured: unresolved dynamic jump at block 0x44a0 to phi_44a0_15
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_20
    // unstructured: unresolved dynamic jump at block 0x4325 to phi_4325_20
    // unstructured: unresolved dynamic jump at block 0x4325 to var_93
    // unstructured: unresolved dynamic jump at block 0xae7 to var_102
    // unstructured: unresolved dynamic jump at block 0x4325 to var_93
    // unstructured: unresolved dynamic jump at block 0xae7 to var_102
    // unstructured: unresolved dynamic jump at block 0xae7 to var_102
    // unstructured: unresolved dynamic jump at block 0xae7 to var_102
    // unstructured: unresolved dynamic jump at block 0xae7 to var_102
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
        var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1));
        require(var_2 != 0);
        var_3 = mload((1e6));
        if (false) {
            internal_5();
        }
        var_4 = ((var_3 / 1e6) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
        storage_3 = var_4;
        require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
        var_5 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
        require(var_5 != 0);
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
    var_1 = internal_15(storage_1[address(param_0)].m0, block.timestamp, 0);
    var_2 = (var_1) >> 64 & 9223372036854775807;
    require(var_2 >= uint64(unknown), Error(string));
    var_3 = (var_1) >> 64 & 9223372036854775807;
    var_4 = (((var_3 - uint64(unknown)) & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & (var_1));
    storage_1[address(param_0)].m0 = var_4;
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
                                var_65 = param_1;
                            } else {
                                if (1 - var_10 != 0) {
                                    var_66 = 15913;
                                    var_67 = var_9;
                                    label_0x46df:
                                    require(var_67 - param_2 <= var_67, Panic(17));
                                    goto var_66; // unresolved dynamic jump
                                } else {
                                    var_60 = var_7;
                                    var_61 = var_8;
                                    var_62 = var_9 + param_2;
                                    var_63 = 1;
                                    var_64 = 16617;
                                    var_65 = param_1;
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
                            var_65 = 1;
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
                            var_65 = param_0;
                        } else {
                            if (0 - var_23 != 0) {
                                var_66 = 15539;
                                var_67 = var_22;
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
                        var_65 = 0;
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
                        var_65 = tx.origin;
                    } else {
                        if (1 - var_36 != 0) {
                            var_41 = (var_35) - ((var_35));
                            var_60 = var_34;
                            var_61 = var_41;
                            var_62 = 0;
                            // var_63 has no stack value on this path
                            var_63 = unknown;
                            var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                            var_65 = var_33;
                        } else {
                            var_60 = var_34;
                            var_61 = var_35 + param_2;
                            var_62 = 1;
                            // var_63 has no stack value on this path
                            var_63 = unknown;
                            var_64 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                            var_65 = var_33;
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
                    // var_65 has no stack value on this path
                    var_65 = unknown;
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
                    var_65 = tx.origin;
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
                        var_65 = var_47;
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
                // var_65 has no stack value on this path
                var_65 = unknown;
            }
        }
        var_56 = (uint32((var_61)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_60)));
        var_57 = ((((var_62)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_56)));
        var_58 = internal_42(var_57, var_63);
        storage_5[address(var_65)] = var_58;
        goto var_64; // unresolved dynamic jump
    } else {
        return;
    }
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
            var_1 = (~0 + 2 ** (32) << (32) & (storage_1[address((32))].m0)) >> (128);
            var_4 = var_1 > 0;
            if (var_1 > 0) {
                var_4 = block.timestamp > var_1;
            }
            if (var_4 != 0) {
                var_2 = (storage_1[address(param_0)].m0) >> 64 & 9223372036854775807;
                if (false) {
                    internal_5();
                }
            }
            var_3 = uint64(phi_2754_9);
        } else {
            internal_50(storage_1[address(param_0)].m0);
            // var_3 has no stack value on this path
            var_3 = unknown;
        }
        return (var_3);
    } else {
        internal_48();
        var_5 = 2791;
        var_5 = storage_3_0;
        goto var_5; // unresolved dynamic jump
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
                        var_4 = (uint64((uint64(param_3))) + ((uint64(param_3)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(param_3)));
                        return (var_4);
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
    var_12 = address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
        var_12 = !var_0;
    }
    require(var_12 != 0, "ctp");
    require(uint32((storage_1[address(param_0)].m0) >> 192) < 4294967295, Error(string));
    require(uint32((storage_1[address(param_0)].m0) >> 160) <= uint32((storage_1[address(param_0)].m0) >> 192), Error(string));
    (var_1, var_2, var_3) = (uint32((storage_1[address(param_0)].m0) >> 160), uint32((storage_1[address(param_0)].m0) >> 192), uint32((storage_1[address(param_0)].m0) >> 192) - uint32((storage_1[address(param_0)].m0) >> 160));
    require(var_1 < var_2, "ctp");
    var_4 = (storage_1[address(param_0)].m0) & 9223372036854775807;
    if (var_4 >= uint64(unknown)) {
        var_5 = (((uint64(unknown)) & 9223372036854775807) - uint64((uint64(unknown))) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(unknown)));
        var_13 = var_5;
        var_14 = var_1;
        var_15 = uint64(unknown);
        while (true) {
            var_33 = phi_2dd1_5;
            var_34 = var_15;
            var_35 = phi_2dd1_8;
            if (var_15 >= var_14) {
                label_0x315c:
                require(!var_35, "ctp");
                var_36 = phi_3190_0;
                var_37 = phi_3190_1;
                var_38 = phi_3190_3;
                var_39 = phi_3190_4;
                if (var_34 != var_33) {
                    var_36 = phi_31a1_0;
                    var_37 = phi_31a1_1;
                    var_38 = phi_31a1_3;
                    var_39 = phi_31a1_9;
                }
                storage[var_38] = var_39; // slot not recovered
                var_40 = var_36;
                if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_6 = internal_15(var_37, 7612, var_36, block.timestamp);
                    var_40 = phi_31e9_9;
                }
                return (var_40);
            } else {
                var_7 = keccak256(abi.encode(var_15, var_13 + 1));
                var_16 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 == address(storage[var_7]); // slot not recovered
                var_17 = phi_2dda_3;
                var_18 = phi_2dda_7;
                var_19 = phi_2dda_8;
                var_20 = 64 + 96 + free_mem;
                if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != address(storage[var_7])) { // slot not recovered
                    var_8 = internal_13(mload(64 + 96 + free_mem));
                    var_16 = phi_2e4c_11 > phi_2e4c_10;
                    var_17 = phi_2e4c_3;
                    var_18 = phi_2e4c_7;
                    var_19 = phi_2e4c_8;
                    var_20 = phi_2e4c_9;
                }
                require(var_16 != 0, "ctp");
                if (mload(32 + var_20) <= var_19) {
                    if (mload(32 + var_20) - phi_2e83_8 != 0) {
                        var_31 = phi_3072_3;
                        var_32 = phi_3072_7;
                        if (address(mload(var_20)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                            var_29 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                            var_30 = var_20;
                            if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                var_29 = address(mload(phi_30ec_9)) == address(param_3);
                                var_30 = phi_30ec_9;
                            }
                            if (!var_29) {
                                internal_12(mload(var_30), mload(32 + var_30));
                                var_31 = phi_3116_3;
                                var_32 = phi_3116_7;
                            } else {
                                var_31 = phi_310f_3;
                                var_32 = phi_310f_7;
                            }
                        }
                        var_9 = keccak256(abi.encode(var_32, 1 + var_31));
                        storage[var_9] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_9]; // slot not recovered
                        storage[var_9].m1 = 0; // slot not recovered
                        var_13 = var_31;
                        var_14 = phi_3128_6;
                        var_15 = var_32 + 1;
                        continue;
                    } else {
                        var_27 = phi_2f94_3;
                        var_28 = phi_2f94_7;
                        if (address(mload(var_20)) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                        }
                        label_0x3043:
                        var_10 = keccak256(abi.encode(var_28, 1 + var_27));
                        storage[var_10] = ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_10]; // slot not recovered
                        storage[var_10].m1 = 0; // slot not recovered
                        var_33 = phi_3043_5;
                        var_34 = var_28 + 1;
                        var_35 = 0;
                        goto label_0x315c;
                    }
                    var_24 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                    var_25 = phi_2fd1_8;
                    var_26 = var_20;
                    if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                        var_24 = address(mload(phi_300d_9)) == address(param_3);
                        var_25 = phi_300d_8;
                        var_26 = phi_300d_9;
                    }
                    if (!var_24) {
                        internal_12(mload(var_26), var_25);
                        var_27 = phi_3037_3;
                        var_28 = phi_3037_7;
                    } else {
                        var_27 = phi_3030_3;
                        var_28 = phi_3030_7;
                    }
                    goto label_0x3043;
                } else {
                    var_11 = keccak256(abi.encode(var_18, 1 + var_17));
                    storage[var_11] = address(mload(var_20)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage[var_11]; // slot not recovered
                    storage[var_11].m1 = mload(32 + var_20) - phi_2e83_8; // slot not recovered
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 == address(mload(var_20))) {
                        label_0x2f7e:
                        var_33 = phi_2f7e_5;
                        var_34 = phi_2f7e_7;
                        var_35 = 0;
                        goto label_0x315c;
                    } else {
                    }
                }
                var_21 = address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                var_22 = phi_2efb_8;
                var_23 = var_20;
                if (address(param_3) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_21 = address(mload(phi_2f37_9)) == address(param_3);
                    var_22 = phi_2f37_8;
                    var_23 = phi_2f37_9;
                }
                if (!var_21) {
                    internal_12(mload(var_23), var_22);
                    goto label_0x2f7e;
                } else {
                    var_41 = phi_2f64_10;
                }
            }
            revert("ctp");
        }
        revert("ctp");
    } else {
        internal_23(38, 4 + 96 + free_mem + 32 + 32, free_mem + 32);
        var_41 = 32 + (~31 & 69) + 4 + 96 + free_mem + 32;
    }
    goto var_41; // unresolved dynamic jump
    // unresolved phi origins: phi_2dd1_5, phi_2dd1_8, phi_2dda_3, phi_2dda_7
    // unresolved phi origins: phi_2dda_8, phi_2e4c_10, phi_2e4c_11, phi_2e4c_3
    // unresolved phi origins: phi_2e4c_7, phi_2e4c_8, phi_2e4c_9, phi_2e83_8
    // unresolved phi origins: phi_2efb_8, phi_2f37_8, phi_2f37_9, phi_2f64_10
    // unresolved phi origins: phi_2f7e_5, phi_2f7e_7, phi_2f94_3, phi_2f94_7
    // unresolved phi origins: phi_2fd1_8, phi_300d_8, phi_300d_9, phi_3030_3
    // unresolved phi origins: phi_3030_7, phi_3037_3, phi_3037_7, phi_3043_5
    // unresolved phi origins: phi_3072_3, phi_3072_7, phi_30ec_9, phi_310f_3
    // unresolved phi origins: phi_310f_7, phi_3116_3, phi_3116_7, phi_3128_6
    // unresolved phi origins: phi_3190_0, phi_3190_1, phi_3190_3, phi_3190_4
    // unresolved phi origins: phi_31a1_0, phi_31a1_1, phi_31a1_3, phi_31a1_9
    // unresolved phi origins: phi_31e9_9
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
    var_11 = address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_0) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_0 = internal_13(param_0);
        var_11 = !var_0;
    }
    require(var_11 != 0);
    var_12 = address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
    if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
        var_1 = internal_13(param_1);
        var_12 = !var_1;
    }
    require(var_12 != 0);
    require(uint32((storage_1[address(param_0)].m0) >> 192) < 4294967295, Error(string));
    require(uint32((storage_1[address(param_0)].m0) >> 160) <= uint32((storage_1[address(param_0)].m0) >> 192), Error(string));
    (var_2, var_3, var_4) = (uint32((storage_1[address(param_0)].m0) >> 160), uint32((storage_1[address(param_0)].m0) >> 192), uint32((storage_1[address(param_0)].m0) >> 192) - uint32((storage_1[address(param_0)].m0) >> 160));
    require(var_2 < var_3);
    var_5 = (storage_1[address(param_0)].m0) & 9223372036854775807;
    if (var_5 >= uint64(unknown)) {
        storage_1[address(param_0)].m0 = storage_1[address(param_0)].m0 - uint64(unknown);
        if (var_3 - var_2 > 18446744073709551615) {
            internal_59();
        }
        if (var_3 - var_2 != 0) {
            var_13 = var_3 - var_2;
            label_0x33ec:
            var_35 = var_13 - 1;
            var_13 = var_35;
            if (var_13 - 1 != 0) {
                goto label_0x33ec;
            }
        }
        var_14 = var_2;
        while (true) {
            if (var_14 >= var_3) {
                label_0x3790:
                var_28 = storage_1[address(param_2)].m0;
                var_29 = 0;
                var_30 = phi_3790_7;
            } else {
                var_15 = address(storage_1[address(param_0)].m1[phi_3420_3]) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                var_16 = phi_3420_3;
                var_17 = phi_3420_5;
                var_18 = phi_3420_7;
                var_19 = 64 + 64 + 96 + free_mem + 32 + 32 * (var_3 - var_2);
                if (address(storage_1[address(param_0)].m1[var_14]) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_6 = internal_13(mload(64 + 64 + 96 + free_mem + 32 + 32 * (var_3 - var_2)));
                    var_15 = phi_34a7_12 > 0;
                    var_16 = phi_34a7_3;
                    var_17 = phi_34a7_5;
                    var_18 = phi_34a7_7;
                    var_19 = phi_34a7_9;
                }
                require(var_15 != 0);
                if (mload(32 + var_19) <= var_17) {
                    if (mload(32 + phi_34de_9) - phi_34de_5 != 0) {
                        var_25 = !phi_36a8_7;
                        var_26 = phi_36a8_7;
                        if (phi_34de_7 != 0) {
                            var_7 = ((phi_36a8_7)) - (1);
                            if (var_7 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_25 = address(mload(mload(32 + 32 * phi_36d7_13 + 96 + free_mem))) != phi_36d7_11;
                            var_26 = phi_36d7_7;
                        }
                        if (!var_25) {
                            if (var_26 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_27 = phi_3742_3;
                        } else {
                            if (var_26 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_27 = phi_3715_3;
                        }
                        storage_1[address(param_0)].m1[var_27] = ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(param_0)].m1[var_27];
                        storage_1[address(param_0)].m1[var_27].m1 = 0;
                        var_14 = var_27 + 1;
                        continue;
                    } else {
                        var_22 = !phi_35da_7;
                        var_23 = phi_35da_7;
                        if (phi_34de_7 != 0) {
                        }
                        label_0x3620:
                        if (!var_22) {
                            if (var_23 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_24 = phi_3661_3;
                        } else {
                            if (var_23 >= var_3 - var_2) {
                                internal_60();
                            }
                            var_24 = phi_3638_3;
                        }
                        storage_1[address(param_0)].m1[var_24] = ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(param_0)].m1[var_24];
                        storage_1[address(param_0)].m1[var_24].m1 = 0;
                        goto label_0x3790;
                    }
                    var_8 = ((phi_35da_7)) - (1);
                    if (var_8 >= var_3 - var_2) {
                        internal_60();
                    }
                    var_22 = address(mload(mload(32 + 32 * phi_3608_13 + 96 + free_mem))) != phi_3608_11;
                    var_23 = phi_3608_7;
                    goto label_0x3620;
                } else {
                    storage_1[address(param_0)].m1[var_16] = address(mload(phi_34de_9)) | ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(param_0)].m1[var_16];
                    storage_1[address(param_0)].m1[var_16].m1 = mload(32 + phi_34de_9) - phi_34de_5;
                    var_20 = !phi_34eb_7;
                    var_21 = phi_34eb_7;
                    if (var_18 != 0) {
                    }
                    label_0x356f:
                    if (!var_20) {
                        if (var_21 >= var_3 - var_2) {
                            internal_60();
                        }
                    } else {
                        if (var_21 >= var_3 - var_2) {
                            internal_60();
                        }
                    }
                    goto label_0x3790;
                }
                var_9 = ((phi_34eb_7)) - (1);
                if (var_9 >= var_3 - var_2) {
                    internal_60();
                }
                var_20 = address(mload(mload(32 + 32 * phi_3557_13 + 96 + free_mem))) != phi_3557_11;
                var_21 = phi_3557_7;
                goto label_0x356f;
            }
            while (var_29 < var_30) {
                var_31 = phi_37b6_11;
                if (var_29 >= var_3 - var_2) {
                    internal_60();
                    var_31 = phi_37c5_11;
                }
                var_32 = phi_37cc_14;
                var_33 = mload(mload(32 + 32 * phi_37cc_16 + 96 + free_mem));
                var_34 = var_31;
                if (var_31 >= var_3 - var_2) {
                    internal_60();
                    var_32 = phi_37e3_14;
                    var_33 = phi_37e3_15;
                    var_34 = phi_37e3_17;
                }
                var_10 = internal_53(keccak256(abi.encode(address(param_2), 1)), var_32, var_33, mload(32 + mload(32 + 32 * var_34 + 96 + free_mem)));
                var_28 = phi_37fb_12;
                var_29 = 1 + phi_37fb_11;
                var_30 = phi_37fb_7;
            }
            storage_1[address(param_2)].m0 = var_28;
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
            var_84 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_84 = address(param_1) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (address(param_1) != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_84 = address(param_2) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_84) {
                label_0x1d49:
                if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(param_1);
                    if (var_0 <= 0) {
                        if (address(param_2) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_2);
                            if (var_1 <= 0) {
                                internal_58(param_1, param_2, uint64(unknown));
                            } else {
                                var_2 = internal_56(param_1, param_2, storage_1[address(param_2)].m0, uint64(unknown), keccak256(abi.encode(address(param_2), 1)));
                                storage_1[address(param_2)].m0 = var_2;
                            }
                        } else {
                            var_3 = internal_56(param_1, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(unknown), keccak256(abi.encode(address(param_2), 1)));
                        }
                    } else {
                        var_4 = internal_15(storage_1[address(param_1)].m0, block.timestamp, 0);
                        var_5 = ((var_4)) & 9223372036854775807;
                        if (var_5 >= uint64(unknown)) {
                            var_6 = internal_13(param_2);
                            if (var_6 <= 0) {
                                var_86 = phi_1ed9_2;
                                if (address(param_2) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    require(uint32((storage_1[address(param_2)].m0) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(param_2)].m0) >> 160) <= uint32((storage_1[address(param_2)].m0) >> 192), Error(string));
                                    (var_7, var_8, var_9) = (uint32((storage_1[address(param_2)].m0) >> 160), uint32((storage_1[address(param_2)].m0) >> 192), uint32((storage_1[address(param_2)].m0) >> 192) - uint32((storage_1[address(param_2)].m0) >> 160));
                                    if (var_9 <= 10) {
                                        if (phi_2a5a_14 <= 20) {
                                            if (phi_2aa2_11 <= 30) {
                                                if (phi_2ae1_11 <= 40) {
                                                    if (phi_2b21_11 <= 50) {
                                                        var_88 = phi_2ba4_10;
                                                        if (phi_2b62_11 <= 60) {
                                                        } else {
                                                            var_88 = phi_2bae_10;
                                                            require(uint64(uint64(unknown)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(unknown)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_88 < 4294967295) {
                                                        storage_1[address(param_2)].m1[var_88] = address(param_1) | ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(param_2)].m1[var_88];
                                                        storage_1[address(param_2)].m1[var_88].m1 = uint64(uint64(unknown));
                                                        var_85 = phi_2c83_13;
                                                        label_0x1ed2:
                                                        storage_1[address(param_2)].m0 = var_85;
                                                        var_86 = phi_1ed2_2;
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
                                    var_88 = phi_2a9d_10;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_10 = internal_15(uint64(unknown), 7612, storage_1[address(param_2)].m0, block.timestamp);
                                var_85 = var_10;
                                goto label_0x1ed2;
                            }
                            storage_1[address(param_1)].m0 = var_86;
                        } else {
                            var_97 = phi_1e67_3;
                            var_98 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_11 = internal_61(param_1, param_2);
                if (var_11 > 0) {
                    if (address(param_1) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_12 = internal_13(param_1);
                        if (var_12 <= 0) {
                            var_13 = internal_63(storage_3, block.timestamp, uint64(unknown), storage_3, uint64(unknown));
                            var_89 = phi_398c_6;
                        } else {
                            var_14 = internal_68(storage_3, block.timestamp, 0);
                            label_0x395e:
                            var_89 = phi_395e_6;
                        }
                    } else {
                        goto label_0x395e;
                    }
                    if (address(param_2) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_15 = internal_13(param_2);
                        if (var_15 <= 0) {
                            var_16 = internal_70(var_89, block.timestamp, uint64(unknown), var_89, uint64(unknown));
                            var_90 = phi_3a0b_6;
                        } else {
                            var_17 = internal_68(var_89, block.timestamp, 0);
                            label_0x39dd:
                            var_90 = phi_39dd_6;
                        }
                    } else {
                        goto label_0x39dd;
                    }
                    storage_3 = var_90;
                }
            } else {
                var_18 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_18 != 0);
                var_19 = mload((9e19));
                require(var_19 > 9e19);
                goto label_0x1d49;
            }
            var_20 = internal_13(param_2);
            if (var_20 <= 0) {
                var_21 = internal_53(keccak256(abi.encode(address(param_2), 1)), storage_1[address(param_2)].m0, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(unknown));
                storage_1[address(param_2)].m0 = var_21;
            } else {
                var_22 = internal_15(storage_1[address(param_2)].m0, block.timestamp, uint64(unknown));
                var_23 = (uint64((uint64(unknown))) + ((uint64(unknown)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(unknown)));
                storage_1[address(param_2)].m0 = var_23;
            }
            goto label_0x1ff4;
        } else {
            var_24 = internal_47(param_1);
            if (var_24 >= uint64(unknown)) {
                var_87 = address(this) == address(param_1);
                if (address(this) != address(param_1)) {
                    var_87 = address(this) == address(param_2);
                }
                if (!var_87) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_1) != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_2) != 0) {
                            var_25 = internal_31(param_1);
                            if (var_25 <= 0) {
                                var_26 = internal_31(param_2);
                                if (var_26 <= 0) {
                                } else {
                                    var_27 = uint32((storage_5[address(param_2)]) >> 160);
                                    if (var_27 == block.timestamp) {
                                        var_28 = ~0 + 2 ** 160 & ((storage_5[address(param_2)]));
                                        var_29 = uint32(((storage_5[address(param_2)])) >> 160);
                                        var_30 = ((storage_5[address(param_2)])) >> 192 & 9223372036854775807;
                                        var_31 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_2)]))) >> 255;
                                        (var_32, var_33, var_34, var_35) = (var_36, var_37, var_38, var_39);
                                        if (tx.origin - address(var_32) != 0) {
                                            require(1 == var_35);
                                            var_91 = 9723;
                                            var_92 = param_2;
                                            var_93 = tx.origin;
                                            var_94 = var_33;
                                            var_95 = uint64(unknown);
                                            var_96 = 1;
                                        } else {
                                            if (1 - var_35 != 0) {
                                                var_99 = 15913;
                                                var_100 = var_34;
                                                label_0x46df:
                                                require(var_100 - uint64(unknown) <= var_100, Panic(17));
                                                goto var_99; // unresolved dynamic jump
                                            } else {
                                                var_91 = 16617;
                                                var_92 = param_2;
                                                var_93 = var_32;
                                                var_94 = var_33;
                                                var_95 = var_34 + uint64(unknown);
                                                var_96 = 1;
                                            }
                                        }
                                    } else {
                                        var_91 = uint64(unknown);
                                        var_92 = 1;
                                        // var_93 has no stack value on this path
                                        var_93 = unknown;
                                        // var_94 has no stack value on this path
                                        var_94 = unknown;
                                        // var_95 has no stack value on this path
                                        var_95 = unknown;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    }
                                }
                            } else {
                                var_40 = uint32((storage_5[address(param_1)]) >> 160);
                                if (var_40 == block.timestamp) {
                                    var_41 = ~0 + 2 ** 160 & ((storage_5[address(param_1)]));
                                    var_42 = uint32(((storage_5[address(param_1)])) >> 160);
                                    var_43 = ((storage_5[address(param_1)])) >> 192 & 9223372036854775807;
                                    var_44 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_1)]))) >> 255;
                                    (var_45, var_46, var_47, var_48) = (var_49, var_50, var_51, var_52);
                                    if (tx.origin - address(var_45) != 0) {
                                        require(!var_48);
                                        var_91 = 9723;
                                        var_92 = param_1;
                                        var_93 = tx.origin;
                                        var_94 = var_46;
                                        var_95 = uint64(unknown);
                                        var_96 = 0;
                                    } else {
                                        if (0 - var_48 != 0) {
                                            var_99 = 15539;
                                            var_100 = var_47;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(param_1, var_45, var_46, var_47 + uint64(unknown), 0);
                                            emit Transfer(indexed: address(param_1), indexed: address(param_2));
                                            return;
                                        }
                                    }
                                } else {
                                    var_91 = uint64(unknown);
                                    var_92 = 0;
                                    // var_93 has no stack value on this path
                                    var_93 = unknown;
                                    // var_94 has no stack value on this path
                                    var_94 = unknown;
                                    // var_95 has no stack value on this path
                                    var_95 = unknown;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                }
                            }
                        } else {
                            var_53 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_53 == block.timestamp) {
                                var_54 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_55 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_56 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_57 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_58, var_59, var_60, var_61) = (var_62, var_63, var_64, var_65);
                                if (tx.origin - address(var_58) != 0) {
                                    require(1 == var_61);
                                    var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_92 = tx.origin;
                                    var_93 = var_59;
                                    var_94 = uint64(unknown);
                                    var_95 = 1;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                } else {
                                    if (1 - var_61 != 0) {
                                        var_66 = (var_60) - (uint64(unknown));
                                        var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_92 = var_58;
                                        var_93 = var_59;
                                        var_94 = var_66;
                                        var_95 = 0;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    } else {
                                        var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_92 = var_58;
                                        var_93 = var_59;
                                        var_94 = var_60 + uint64(unknown);
                                        var_95 = 1;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    }
                                }
                            } else {
                                var_91 = 1;
                                // var_92 has no stack value on this path
                                var_92 = unknown;
                                // var_93 has no stack value on this path
                                var_93 = unknown;
                                // var_94 has no stack value on this path
                                var_94 = unknown;
                                // var_95 has no stack value on this path
                                var_95 = unknown;
                                // var_96 has no stack value on this path
                                var_96 = unknown;
                            }
                        }
                    } else {
                        var_67 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_67 == block.timestamp) {
                            var_68 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_69 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_70 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_71 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_72, var_73, var_74, var_75) = (var_76, var_77, var_78, var_79);
                            if (tx.origin - address(var_72) != 0) {
                                require(!var_75);
                                var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_92 = tx.origin;
                                var_93 = var_73;
                                var_94 = uint64(unknown);
                                var_95 = 0;
                                // var_96 has no stack value on this path
                                var_96 = unknown;
                            } else {
                                if (0 - var_75 != 0) {
                                    require(var_74 >= uint64(unknown));
                                    var_80 = (var_74) - (uint64(unknown));
                                    var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_92 = var_72;
                                    var_93 = var_73;
                                    var_94 = var_80;
                                    var_95 = 1;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_72, var_73, var_74 + uint64(unknown), 0);
                                }
                            }
                        } else {
                            var_91 = 0;
                            // var_92 has no stack value on this path
                            var_92 = unknown;
                            // var_93 has no stack value on this path
                            var_93 = unknown;
                            // var_94 has no stack value on this path
                            var_94 = unknown;
                            // var_95 has no stack value on this path
                            var_95 = unknown;
                            // var_96 has no stack value on this path
                            var_96 = unknown;
                        }
                    }
                    var_81 = (uint32((var_94)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_93)));
                    var_82 = ((((var_95)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_81)));
                    var_83 = internal_42(var_82, var_96);
                    storage_5[address(var_92)] = var_83;
                    goto var_91; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_97 has no stack value on this path
                var_97 = unknown;
                // var_98 has no stack value on this path
                var_98 = unknown;
            }
        }
        internal_23(mload(var_97), var_98 + 32 + 32, var_97 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(param_1, param_2, uint64(unknown));
    }
    emit Transfer(indexed: address(param_1), indexed: address(param_2));
    return;
    // unresolved phi origins: phi_1e67_3, phi_1ed2_2, phi_1ed9_2, phi_2a5a_14
    // unresolved phi origins: phi_2a9d_10, phi_2aa2_11, phi_2ae1_11, phi_2b21_11
    // unresolved phi origins: phi_2b62_11, phi_2ba4_10, phi_2bae_10, phi_2c83_13
    // unresolved phi origins: phi_395e_6, phi_398c_6, phi_39dd_6, phi_3a0b_6
}

// internal function at 0x2011
function internal_73(uint256 param_0, uint256 param_1) internal {
    var_0 = internal_13(param_0);
    require(var_0 > 0);
    var_1 = internal_15(storage_1[address(param_0)].m0, block.timestamp, 0);
    var_2 = (var_1) >> 64 & 9223372036854775807;
    storage_1[address(param_0)].m0 = ((uint64(unknown) + var_2 & 9223372036854775807) << 64) + ((~0 ^ 0x7fffffffffffffff0000000000000000) & var_1);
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
        var_10 = internal_76(9975 * msg.value * uint112(var_3) / (uint112(var_4) * 10000 + 9975 * msg.value), 0, tx.origin, free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31), free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 36);
        require(extcodesize(address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)) != 0);
        var_11 = address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1).call.swap(...); // args not recovered
        require(var_11 != 0);
        var_12 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.staticcall.getReserves();
        require(var_12 != 0);
        require((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32 + returndatasize()) - (unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) >= 96);
        var_13 = mload(((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32)));
        var_14 = mload(((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 32));
        require(mload((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64) == uint32(mload((unknown + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64)));
        (var_15, var_16, var_17) = (var_18, var_19, mload((free_mem + (returndatasize() + 31 & ~31) + (returndatasize() + 31 & ~31) + 32) + 64));
        if (false) {
            internal_5();
        }
        if (uint112(var_15) - uint112(uint112(var_16) / 1e6) != 0) {
            var_20 = ((uint112(uint112(var_16) / 1e6)) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (storage_3));
            storage_3 = var_20;
            require(extcodesize(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0);
            var_21 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1.call.sync();
            require(var_21 != 0);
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
            var_84 = 0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin;
            if (0xee81c60925f67496f9866e7797a52bb9fb3ced97 != tx.origin) {
                var_84 = msg.sender == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                if (msg.sender != 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                    var_84 = address(param_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                }
            }
            if (!var_84) {
                label_0x1d49:
                if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                    var_0 = internal_13(msg.sender);
                    if (var_0 <= 0) {
                        if (address(param_0) - address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) != 0) {
                            var_1 = internal_13(param_0);
                            if (var_1 <= 0) {
                                internal_58(msg.sender, param_0, uint64(param_1));
                            } else {
                                var_2 = internal_56(msg.sender, param_0, storage_1[address(param_0)].m0, uint64(param_1), keccak256(abi.encode(address(param_0), 1)));
                                storage_1[address(param_0)].m0 = var_2;
                            }
                        } else {
                            var_3 = internal_56(msg.sender, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, 0, uint64(param_1), keccak256(abi.encode(address(param_0), 1)));
                        }
                    } else {
                        var_4 = internal_15(storage_1[msg.sender].m0, block.timestamp, 0);
                        var_5 = ((var_4)) & 9223372036854775807;
                        if (var_5 >= uint64(param_1)) {
                            var_6 = internal_13(param_0);
                            if (var_6 <= 0) {
                                var_86 = phi_1ed9_6;
                                if (address(param_0) == 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1) {
                                } else {
                                    require(uint32((storage_1[address(param_0)].m0) >> 192) < 4294967295, Error(string));
                                    require(uint32((storage_1[address(param_0)].m0) >> 160) <= uint32((storage_1[address(param_0)].m0) >> 192), Error(string));
                                    (var_7, var_8, var_9) = (uint32((storage_1[address(param_0)].m0) >> 160), uint32((storage_1[address(param_0)].m0) >> 192), uint32((storage_1[address(param_0)].m0) >> 192) - uint32((storage_1[address(param_0)].m0) >> 160));
                                    if (var_9 <= 10) {
                                        if (phi_2a5a_18 <= 20) {
                                            if (phi_2aa2_15 <= 30) {
                                                if (phi_2ae1_15 <= 40) {
                                                    if (phi_2b21_15 <= 50) {
                                                        var_88 = phi_2ba4_14;
                                                        if (phi_2b62_15 <= 60) {
                                                        } else {
                                                            var_88 = phi_2bae_14;
                                                            require(uint64(uint64(param_1)) > 1e12);
                                                        }
                                                        revert();
                                                    } else {
                                                        require(uint64(uint64(param_1)) > 1e10);
                                                    }
                                                    label_0x2be6:
                                                    if (var_88 < 4294967295) {
                                                        storage_1[address(param_0)].m1[var_88] = msg.sender | ~0xffffffffffffffffffffffffffffffffffffffff & storage_1[address(param_0)].m1[var_88];
                                                        storage_1[address(param_0)].m1[var_88].m1 = uint64(uint64(param_1));
                                                        var_85 = phi_2c83_17;
                                                        label_0x1ed2:
                                                        storage_1[address(param_0)].m0 = var_85;
                                                        var_86 = phi_1ed2_6;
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
                                    var_88 = phi_2a9d_14;
                                    goto label_0x2be6;
                                }
                            } else {
                                var_10 = internal_15(uint64(param_1), 7612, storage_1[address(param_0)].m0, block.timestamp);
                                var_85 = var_10;
                                goto label_0x1ed2;
                            }
                            storage_1[msg.sender].m0 = var_86;
                        } else {
                            var_97 = phi_1e67_7;
                            var_98 = 4 + free_mem;
                        }
                    }
                } else {
                }
                label_0x1ff4:
                var_11 = internal_61(msg.sender, param_0);
                if (var_11 > 0) {
                    if (msg.sender - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_12 = internal_13(msg.sender);
                        if (var_12 <= 0) {
                            var_13 = internal_63(storage_3, block.timestamp, uint64(param_1), storage_3, uint64(param_1));
                            var_89 = phi_398c_10;
                        } else {
                            var_14 = internal_68(storage_3, block.timestamp, 0);
                            label_0x395e:
                            var_89 = phi_395e_10;
                        }
                    } else {
                        goto label_0x395e;
                    }
                    if (address(param_0) - 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 != 0) {
                        var_15 = internal_13(param_0);
                        if (var_15 <= 0) {
                            var_16 = internal_70(var_89, block.timestamp, uint64(param_1), var_89, uint64(param_1));
                            var_90 = phi_3a0b_10;
                        } else {
                            var_17 = internal_68(var_89, block.timestamp, 0);
                            label_0x39dd:
                            var_90 = phi_39dd_10;
                        }
                    } else {
                        goto label_0x39dd;
                    }
                    storage_3 = var_90;
                }
            } else {
                var_18 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.staticcall.balanceOf(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1);
                require(var_18 != 0);
                var_19 = mload((9e19));
                require(var_19 > 9e19);
                goto label_0x1d49;
            }
            var_20 = internal_13(param_0);
            if (var_20 <= 0) {
                var_21 = internal_53(keccak256(abi.encode(address(param_0), 1)), storage_1[address(param_0)].m0, 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, uint64(param_1));
                storage_1[address(param_0)].m0 = var_21;
            } else {
                var_22 = internal_15(storage_1[address(param_0)].m0, block.timestamp, uint64(param_1));
                var_23 = (uint64((uint64(param_1))) + ((uint64(param_1)) & 9223372036854775807) & 9223372036854775807) + ((~0 ^ 9223372036854775807) & (uint64(param_1)));
                storage_1[address(param_0)].m0 = var_23;
            }
            goto label_0x1ff4;
        } else {
            var_24 = internal_47(msg.sender);
            if (var_24 >= uint64(param_1)) {
                var_87 = address(this) == msg.sender;
                if (address(this) != msg.sender) {
                    var_87 = address(this) == address(param_0);
                }
                if (!var_87) {
                    if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - msg.sender != 0) {
                        if (0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1 - address(param_0) != 0) {
                            var_25 = internal_31(msg.sender);
                            if (var_25 <= 0) {
                                var_26 = internal_31(param_0);
                                if (var_26 <= 0) {
                                    label_0x14cd:
                                } else {
                                    var_27 = uint32((storage_5[address(param_0)]) >> 160);
                                    if (var_27 == block.timestamp) {
                                        var_28 = ~0 + 2 ** 160 & ((storage_5[address(param_0)]));
                                        var_29 = uint32(((storage_5[address(param_0)])) >> 160);
                                        var_30 = ((storage_5[address(param_0)])) >> 192 & 9223372036854775807;
                                        var_31 = (~0 + 2 ** 1 << 255 & ((storage_5[address(param_0)]))) >> 255;
                                        (var_32, var_33, var_34, var_35) = (var_36, var_37, var_38, var_39);
                                        if (tx.origin - address(var_32) != 0) {
                                            require(1 == var_35);
                                            var_91 = 9723;
                                            var_92 = param_0;
                                            var_93 = tx.origin;
                                            var_94 = var_33;
                                            var_95 = uint64(param_1);
                                            var_96 = 1;
                                        } else {
                                            if (1 - var_35 != 0) {
                                                var_99 = var_34;
                                                label_0x46df:
                                                var_100 = phi_46df_21;
                                                require(var_99 - uint64(param_1) <= var_99, Panic(17));
                                            } else {
                                                var_91 = 16617;
                                                var_92 = param_0;
                                                var_93 = var_32;
                                                var_94 = var_33;
                                                var_95 = var_34 + uint64(param_1);
                                                var_96 = 1;
                                            }
                                        }
                                    } else {
                                        var_91 = uint64(param_1);
                                        var_92 = 1;
                                        // var_93 has no stack value on this path
                                        var_93 = unknown;
                                        // var_94 has no stack value on this path
                                        var_94 = unknown;
                                        // var_95 has no stack value on this path
                                        var_95 = unknown;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    }
                                }
                                label_0xae7:
                                goto var_100; // unresolved dynamic jump
                            } else {
                                var_40 = uint32((storage_5[msg.sender]) >> 160);
                                if (var_40 == block.timestamp) {
                                    var_41 = ~0 + 2 ** 160 & ((storage_5[msg.sender]));
                                    var_42 = uint32(((storage_5[msg.sender])) >> 160);
                                    var_43 = ((storage_5[msg.sender])) >> 192 & 9223372036854775807;
                                    var_44 = (~0 + 2 ** 1 << 255 & ((storage_5[msg.sender]))) >> 255;
                                    (var_45, var_46, var_47, var_48) = (var_49, var_50, var_51, var_52);
                                    if (tx.origin - address(var_45) != 0) {
                                        require(!var_48);
                                        var_91 = 9723;
                                        var_92 = msg.sender;
                                        var_93 = tx.origin;
                                        var_94 = var_46;
                                        var_95 = uint64(param_1);
                                        var_96 = 0;
                                    } else {
                                        if (0 - var_48 != 0) {
                                            var_99 = var_47;
                                            goto label_0x46df;
                                        } else {
                                            internal_41(msg.sender, var_45, var_46, var_47 + uint64(param_1), 0);
                                            goto label_0x14cd;
                                        }
                                    }
                                } else {
                                    var_91 = uint64(param_1);
                                    var_92 = 0;
                                    // var_93 has no stack value on this path
                                    var_93 = unknown;
                                    // var_94 has no stack value on this path
                                    var_94 = unknown;
                                    // var_95 has no stack value on this path
                                    var_95 = unknown;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                }
                            }
                        } else {
                            var_53 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                            if (var_53 == block.timestamp) {
                                var_54 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                                var_55 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                                var_56 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                                var_57 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                                (var_58, var_59, var_60, var_61) = (var_62, var_63, var_64, var_65);
                                if (tx.origin - address(var_58) != 0) {
                                    require(1 == var_61);
                                    var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_92 = tx.origin;
                                    var_93 = var_59;
                                    var_94 = uint64(param_1);
                                    var_95 = 1;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                } else {
                                    if (1 - var_61 != 0) {
                                        var_66 = (var_60) - (uint64((var_60)));
                                        var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_92 = var_58;
                                        var_93 = var_59;
                                        var_94 = var_66;
                                        var_95 = 0;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    } else {
                                        var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                        var_92 = var_58;
                                        var_93 = var_59;
                                        var_94 = var_60 + uint64(param_1);
                                        var_95 = 1;
                                        // var_96 has no stack value on this path
                                        var_96 = unknown;
                                    }
                                }
                            } else {
                                var_91 = 1;
                                // var_92 has no stack value on this path
                                var_92 = unknown;
                                // var_93 has no stack value on this path
                                var_93 = unknown;
                                // var_94 has no stack value on this path
                                var_94 = unknown;
                                // var_95 has no stack value on this path
                                var_95 = unknown;
                                // var_96 has no stack value on this path
                                var_96 = unknown;
                            }
                        }
                    } else {
                        var_67 = uint32((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]) >> 160);
                        if (var_67 == block.timestamp) {
                            var_68 = ~0 + 2 ** 160 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]));
                            var_69 = uint32(((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 160);
                            var_70 = ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)])) >> 192 & 9223372036854775807;
                            var_71 = (~0 + 2 ** 1 << 255 & ((storage_5[address(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1)]))) >> 255;
                            (var_72, var_73, var_74, var_75) = (var_76, var_77, var_78, var_79);
                            if (tx.origin - address(var_72) != 0) {
                                require(!var_75);
                                var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                var_92 = tx.origin;
                                var_93 = var_73;
                                var_94 = uint64(param_1);
                                var_95 = 0;
                                // var_96 has no stack value on this path
                                var_96 = unknown;
                            } else {
                                if (0 - var_75 != 0) {
                                    require(var_74 >= uint64(param_1));
                                    var_80 = (var_74) - (uint64((var_74)));
                                    var_91 = 0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1;
                                    var_92 = var_72;
                                    var_93 = var_73;
                                    var_94 = var_80;
                                    var_95 = 1;
                                    // var_96 has no stack value on this path
                                    var_96 = unknown;
                                } else {
                                    internal_41(0x5cee9d44f641586f0c8b2328b8ee52d14a22bc1, var_72, var_73, var_74 + uint64(param_1), 0);
                                }
                            }
                        } else {
                            var_91 = 0;
                            // var_92 has no stack value on this path
                            var_92 = unknown;
                            // var_93 has no stack value on this path
                            var_93 = unknown;
                            // var_94 has no stack value on this path
                            var_94 = unknown;
                            // var_95 has no stack value on this path
                            var_95 = unknown;
                            // var_96 has no stack value on this path
                            var_96 = unknown;
                        }
                    }
                    var_81 = (uint32((var_94)) << 160) + ((~0 ^ 0xffffffff0000000000000000000000000000000000000000) & (address(var_93)));
                    var_82 = ((((var_95)) & 9223372036854775807) << 192) + ((~0 ^ 0x7fffffffffffffff000000000000000000000000000000000000000000000000) & ((var_81)));
                    var_83 = internal_42(var_82, var_96);
                    storage_5[address(var_92)] = var_83;
                    goto var_91; // unresolved dynamic jump
                } else {
                }
            } else {
                // var_97 has no stack value on this path
                var_97 = unknown;
                // var_98 has no stack value on this path
                var_98 = unknown;
            }
        }
        internal_23(mload(var_97), var_98 + 32 + 32, var_97 + 32);
        goto 3795; // unresolved dynamic jump
    } else {
        internal_30(msg.sender, param_0, uint64(param_1));
    }
    emit Transfer(indexed: msg.sender, indexed: address(param_0));
    // var_100 has no stack value on this path
    var_100 = unknown;
    goto label_0xae7;
    // unresolved phi origins: phi_1e67_7, phi_1ed2_6, phi_1ed9_6, phi_2a5a_18
    // unresolved phi origins: phi_2a9d_14, phi_2aa2_15, phi_2ae1_15, phi_2b21_15
    // unresolved phi origins: phi_2b62_15, phi_2ba4_14, phi_2bae_14, phi_2c83_17
    // unresolved phi origins: phi_395e_10, phi_398c_10, phi_39dd_10, phi_3a0b_10
    // unresolved phi origins: phi_46df_21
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
        var_2 = internal_15(storage_1[address(param_1)].m0, block.timestamp, storage_1[address(param_1)].m0);
        storage_1[address(param_1)].m0 = uint64(unknown) + var_2;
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

