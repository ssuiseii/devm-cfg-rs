// decompiled by cfg-decompiler (CFG structuring pilot)

// constants:
bytes32 constant const_5747456c = 0x5747456c5cb88b115fec1185e459d3da98f6ac63853e129b5ca40cc9bb6258ea;

// storage:
uint8 storage_0; // slot 0, offset 0
uint8 storage_0_28; // slot 0, offset 28
uint256 storage_1; // slot 1, offset 0
int128 storage_2; // slot 2, offset 0
uint256 storage_3; // slot 3, offset 0
uint256 storage_4; // slot 4, offset 0
address storage_5; // slot 5, offset 0
struct struct_6 {
    uint128 m0_0;
    uint128 m0_16;
    address m1;
    uint256 m2;
}
mapping(bytes32 => struct_6) storage_6; // slot 6, offset 0
mapping(uint256 => int64[]) storage_7; // slot 7, offset 0
mapping(address => mapping(uint256 => uint256)) storage_8; // slot 8, offset 0
mapping(uint256 => uint256) storage_9; // slot 9, offset 0
uint64[][] storage_10; // slot 10, offset 0
uint256[] storage_11; // slot 11, offset 0
uint256 storage; // inferred from use

function func_0839d762(uint256 arg_0) view // selector 0x0839d762 {
    var_0 = calldataload((669));
    (var_1, var_2) = internal_1(var_0);
    return (var_1, var_2);
}

function func_08433da8(uint256 arg_0) // selector 0x08433da8 {
    var_0 = calldataload((726));
    var_1 = internal_8(var_0);
    require(var_1 < 6, Panic(33));
    return var_1;
}

function func_16c50d39() view // selector 0x16c50d39 {
    return storage_3;
}

function func_172ae9f4(uint256 arg_0, uint256 arg_1) // selector 0x172ae9f4 {
    (var_0, var_1) = (calldataload((4)), calldataload((805) + 32));
    (var_2, var_3, var_4) = internal_15(var_0, var_1);
    return (var_2, var_3, var_4);
}

function func_1b85e588() view // selector 0x1b85e588 {
    if (!storage_10) {
    } else {
        if (0 >= storage_10) {
            internal_5();
        }
        var_0 = keccak256(10);
    }
    return mem[free_mem..free_mem + 64]; // return data not recovered
}

function func_1f02796f(uint256[] arg_0) view // selector 0x1f02796f {
    require((msg.data.length) - (4) >= 32);
    (var_0, var_1) = (((4) + calldataload((4))) + 32, calldataload(((4) + calldataload((4)))));
    (var_2, var_3) = (var_4, var_5);
    (var_6, var_7, var_8) = internal_23(var_2, var_3);
    var_9 = 0;
    var_10 = free_mem + 128;
    while (var_9 < mload(var_6)) {
        var_9 = 1 + phi_26be_10;
        var_10 = phi_26be_8 + 192;
    }
    return mem[free_mem..free_mem + var_10 - free_mem]; // return data not recovered
    // unresolved phi origins: phi_26be_10, phi_26be_8
}

function func_2d3f1126(bytes arg_0) // selector 0x2d3f1126 {
    (var_0, var_1) = ((4) + calldataload((4)) + 32, calldataload((4) + calldataload((4))));
    internal_25(var_0, var_1);
    return;
}

function func_36961182(uint256 arg_0, uint256 arg_1, uint64 arg_2) // selector 0x36961182 {
    require((msg.data.length) - (4) >= 96);
    require(calldataload((4) + 64) == uint64(calldataload((4) + 64)));
    (var_0, var_1, var_2) = (calldataload((4)), calldataload((4) + 32), calldataload((4) + 64));
    require(msg.sender == address(storage_5));
    require(var_0 <= 24);
    internal_28(10, 0);
    var_11 = 0;
    while (var_11 < var_1) {
        storage_10 = 1 + storage_10;
        var_12 = phi_10cf_5;
        var_13 = 0;
        while (var_13 < var_0) {
            var_3 = ((var_13)) * (17);
            var_4 = (((var_12))) * (31);
            var_5 = (((var_3))) + ((var_4));
            var_6 = internal_11(97, var_5);
            var_7 = uint64(((var_6))) + uint64((var_2));
            var_14 = phi_111b_5;
            var_15 = phi_111b_6;
            var_16 = phi_111b_5;
            if (phi_10f2_5 >= storage_10) {
                internal_5();
                var_14 = phi_1129_5;
                var_15 = phi_1129_6;
                var_16 = phi_1129_9;
            }
            var_8 = keccak256(10);
            var_9 = signextend(3, (var_14)) - signextend(3, (var_15));
            storage[phi_115e_8] = 1 + storage[phi_115e_8]; // slot not recovered
            var_10 = keccak256(var_8 + var_16);
            storage[storage[phi_115e_8] + var_10] = (uint64(mload(96 + free_mem)) | storage[storage[phi_115e_8] + var_10] & ~0xffffffffffffffffffffffff | 0x10000000000000000 * uint32(mload(96 + free_mem + 32))) & ~0xff000000000000000000000000 | 0x1000000000000000000000000 * (mload(96 + free_mem + 64) != 0); // slot not recovered
            var_12 = phi_115e_5;
            var_13 = 1 + phi_115e_6;
        }
        var_11 = 1 + phi_11e1_5;
    }
    return;
    // unresolved phi origins: phi_10cf_5, phi_10f2_5, phi_111b_5, phi_111b_6
    // unresolved phi origins: phi_1129_5, phi_1129_6, phi_1129_9, phi_115e_5
    // unresolved phi origins: phi_115e_6, phi_115e_8, phi_11e1_5
}

function func_420b6a3b(uint256 arg_0, uint256[] arg_1) // selector 0x420b6a3b {
    require((msg.data.length) - (4) >= 64);
    (var_0, var_1) = (((4) + calldataload((4) + 32)) + 32, calldataload(((4) + calldataload((4) + 32))));
    (var_2, var_3, var_4) = (calldataload((4)), var_5, var_6);
    if (!(storage_6[var_2].m1 != 0)) revert error_0x13cb7c51(var_2);
    var_17 = 0;
    while (true) {
        var_22 = phi_1238_6;
        var_23 = phi_1238_8;
        if (var_17 < var_4) {
            var_18 = phi_1241_9;
            if (var_17 >= var_4) {
                internal_5();
                var_18 = phi_124c_13;
            }
            if (0 - calldataload(32 * var_18 + var_3) != 0) {
                if (calldataload(32 * var_18 + var_3) <= 1e6) {
                    var_7 = internal_35(7, phi_1269_10);
                    if (!var_7) {
                        var_8 = internal_16(7, phi_127a_10);
                        var_19 = var_8;
                        var_20 = phi_12cc_6;
                        var_21 = phi_12cc_8;
                    } else {
                        var_9 = internal_35(5, phi_127a_10);
                        if (!var_9) {
                            var_24 = phi_2c15_14;
                            if (false) {
                                internal_12();
                                var_24 = phi_2c1c_14;
                            }
                            if ((5 == ~0) & (var_24 == 0x8000000000000000000000000000000000000000000000000000000000000000) != 0) {
                                internal_7();
                            }
                            label_0x12bc:
                            var_19 = phi_12bc_12;
                            var_20 = phi_12bc_6;
                            var_21 = phi_12bc_8;
                        } else {
                            var_10 = internal_35(3, phi_128c_10);
                            if (!var_10) {
                                var_11 = internal_16(3, phi_129c_10);
                                goto label_0x12bc;
                            } else {
                                var_19 = phi_12ac_10;
                                var_20 = phi_12ac_6;
                                var_21 = phi_12ac_8;
                            }
                        }
                    }
                    var_12 = internal_19(var_19, var_21);
                    var_13 = internal_6(var_20);
                    if (var_12 >= ~499999) {
                        label_0x1320:
                        var_17 = 1 + phi_1320_9;
                        continue;
                    } else {
                        storage_6[var_2].m0_0 = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_2].m0_0;
                        var_22 = phi_12ff_6;
                        var_23 = ~499999;
                    }
                } else {
                }
            } else {
                goto label_0x1320;
            }
        }
        label_0x1328:
        storage_6[var_2].m2 = uint128(var_23) | ~0xffffffffffffffffffffffffffffffff & storage_6[var_2].m2;
        var_14 = uint32((var_22)) + uint32((uint32(storage_6[var_2].m0_0 / 0x1000000000000000000000000000000000000000000000000)));
        storage_6[var_2].m0_0 = uint32(var_14) * 256 ** 24 | storage_6[var_2].m0_0 & ~(4294967295 * 256 ** 24);
        storage_6[var_2].m0_0 = uint64(block.timestamp) * 0x100000000000000000000000000000000 | ~0xffffffffffffffff00000000000000000000000000000000 & storage_6[var_2].m0_0;
        var_15 = internal_20(0, var_23);
        var_16 = internal_19(var_15, storage_4);
        storage_4 = var_16;
        return mem[free_mem..free_mem + 64]; // return data not recovered
    }
    var_22 = phi_1275_6;
    var_23 = phi_1275_8;
    goto label_0x1328;
    // unresolved phi origins: phi_1238_6, phi_1238_8, phi_1241_9, phi_124c_13
    // unresolved phi origins: phi_1269_10, phi_1275_6, phi_1275_8, phi_127a_10
    // unresolved phi origins: phi_128c_10, phi_129c_10, phi_12ac_10, phi_12ac_6
    // unresolved phi origins: phi_12ac_8, phi_12bc_12, phi_12bc_6, phi_12bc_8
    // unresolved phi origins: phi_12cc_6, phi_12cc_8, phi_12ff_6, phi_1320_9
    // unresolved phi origins: phi_2c15_14, phi_2c1c_14
}

function func_6824fbbc(uint256 arg_0, uint256 arg_1, uint8 arg_2) view // selector 0x6824fbbc {
    require((msg.data.length) - (4) >= 96);
    require(calldataload((4) + 64) == uint8(calldataload((4) + 64)));
    (var_0, var_1, var_2) = (calldataload((4)), calldataload((4) + 32), calldataload((4) + 64));
    var_6 = var_0;
    var_7 = var_1;
    var_8 = 0;
    while (uint8(var_8) < uint8(var_2)) {
        var_3 = internal_11(1000003, var_6 << 3 | var_6 >> 61 ^ uint16(var_7));
        if (!(1 - ((phi_13ec_7 << 3 | phi_13ec_7 >> 61 ^ uint16(phi_13ec_8)) & 1))) {
        }
        var_6 = phi_1430_7;
        var_7 = phi_1430_8;
        var_8 = 1 + phi_1430_9;
    }
    var_9 = 0;
    var_10 = phi_1438_7 ^ phi_1438_8 << 1;
    while (var_10 != 0) {
        var_4 = ((var_10)) - (1);
        var_5 = internal_6(var_9);
        var_9 = phi_1460_11;
        var_10 = phi_1460_9;
    }
    return mem[free_mem..free_mem + 64]; // return data not recovered
    // unresolved phi origins: phi_13ec_7, phi_13ec_8, phi_1430_7, phi_1430_8
    // unresolved phi origins: phi_1430_9, phi_1438_7, phi_1438_8, phi_1460_11
    // unresolved phi origins: phi_1460_9
}

function func_6bd887a1(bytes arg_0) view // selector 0x6bd887a1 {
    (var_0, var_1) = ((4) + calldataload((4)) + 32, calldataload((4) + calldataload((4))));
    if (0 - var_1 != 0) {
        if (0 >= var_1) {
            internal_5();
        }
        if (calldataload(var_0) >> 248 >= 48) {
            if (uint8(calldataload(var_0) >> 248) >= 65) {
                if (uint8(calldataload(var_0) >> 248) >= 97) {
                    if (uint8(calldataload(var_0) >> 248) >= 123) {
                        var_9 = 5;
                    } else {
                        var_9 = 4;
                    }
                } else {
                    var_9 = 3;
                }
            } else {
                var_9 = 2;
            }
        } else {
            var_9 = 1;
        }
        var_2 = internal_11(2, var_1);
        if (!var_2) {
            var_3 = (var_9) * (10);
            var_4 = (var_3) + (1);
            var_10 = var_4;
        } else {
            var_5 = (var_9) * (10);
            var_10 = var_5;
        }
        var_6 = (var_1) - (1);
        if (var_6 >= var_1) {
            internal_5();
        }
        var_7 = internal_38(3, calldataload(var_0 + var_6) >> 248);
        var_8 = (uint8(var_7)) + (var_10);
    } else {
    }
    return mem[free_mem..free_mem + 32]; // return data not recovered
}

function func_77e33e0e(uint256 arg_0) // selector 0x77e33e0e {
    var_0 = calldataload((760));
    var_16 = 0;
    while (true) {
        if (var_16 < var_0) {
            var_17 = 0;
            var_18 = 0;
            while (var_18 < storage_10) {
                var_19 = phi_158f_7;
                while (true) {
                    var_20 = var_19;
                    var_21 = var_19;
                    var_22 = phi_1590_8;
                    if (var_19 >= storage_10) {
                        internal_5();
                        var_20 = phi_159c_10;
                        var_21 = phi_159c_7;
                        var_22 = phi_159c_8;
                    }
                    var_1 = keccak256(10);
                    if (var_22 < storage[var_1 + var_20]) { // slot not recovered
                        var_23 = phi_15b6_7;
                        var_24 = phi_15b6_8;
                        if (var_21 >= storage_10) {
                            internal_5();
                            var_23 = phi_15c2_11;
                            var_24 = phi_15c2_8;
                        }
                        var_2 = keccak256(10);
                        var_25 = var_2 + var_23;
                        var_26 = phi_15c9_7;
                        var_27 = var_24;
                        if (var_24 >= storage[var_2 + var_23]) { // slot not recovered
                            internal_5();
                            var_25 = phi_15db_10;
                            var_26 = phi_15db_7;
                            var_27 = phi_15db_8;
                        }
                        var_3 = keccak256(var_25);
                        if (!var_27) {
                            var_30 = phi_1644_7;
                        } else {
                            var_28 = phi_15f4_8;
                            if (var_26 >= storage_10) {
                                internal_5();
                                var_28 = phi_15ff_8;
                            }
                            var_4 = keccak256(10);
                            var_5 = (var_28) - (1);
                            var_29 = phi_161b_11;
                            if (var_5 >= storage[phi_161b_11]) { // slot not recovered
                                internal_5();
                                var_29 = phi_1624_11;
                            }
                            var_6 = keccak256(var_29);
                            var_30 = phi_162b_7;
                        }
                        if (!var_30) {
                            var_34 = phi_16a8_10;
                            var_35 = uint64(storage[phi_16a8_9]); // slot not recovered
                            var_36 = phi_16a8_3;
                            var_37 = phi_16a8_9;
                        } else {
                            var_7 = ((var_30)) - (1);
                            var_31 = phi_1666_13;
                            var_32 = phi_1666_8;
                            if (var_7 >= storage_10) {
                                internal_5();
                                var_31 = phi_166f_13;
                                var_32 = phi_166f_8;
                            }
                            var_8 = keccak256(10);
                            var_33 = var_8 + var_31;
                            if (var_32 >= storage[var_8 + var_31]) { // slot not recovered
                                internal_5();
                                var_33 = phi_1688_12;
                            }
                            var_9 = keccak256(var_33);
                            var_34 = phi_168f_10;
                            var_35 = uint64(storage[var_9 + phi_168f_13]); // slot not recovered
                            var_36 = phi_168f_3;
                            var_37 = phi_168f_9;
                        }
                        var_10 = uint64((var_34)) + uint64((uint64(storage[var_37]))); // slot not recovered
                        var_11 = uint64(((var_35))) + uint64(((var_10)));
                        var_12 = internal_39(3, var_11);
                        if (uint64(storage[phi_16e8_9]) != uint64(var_12)) { // slot not recovered
                            storage[phi_1700_9] = uint64(phi_16e8_13) | ~18446744073709551615 & storage[phi_1700_9]; // slot not recovered
                            var_13 = signextend(3, (uint64((phi_16e8_13)))) - signextend(3, (uint64(((((var_34)))))));
                            var_14 = signextend(3, ((var_13))) + signextend(3, (signextend(3, storage[(phi_1700_9)] / 0x10000000000000000))); // slot not recovered
                            storage[phi_1745_14] = uint32(signextend(3, var_14)) * 256 ** 8 | ~(4294967295 * 256 ** 8) & storage[phi_1745_14]; // slot not recovered
                            var_15 = internal_6(var_36);
                        }
                        var_19 = phi_1779_7;
                        continue;
                    }
                }
                var_17 = phi_1789_6;
                var_18 = 1 + phi_1789_7;
            }
            if (var_17 != 0) {
                var_16 = 1 + phi_179e_5;
                continue;
            } else {
            }
        }
        return mem[free_mem..free_mem + 32]; // return data not recovered
    }
    return mem[free_mem..free_mem + 32]; // return data not recovered
    // unresolved phi origins: phi_158f_7, phi_1590_8, phi_159c_10, phi_159c_7
    // unresolved phi origins: phi_159c_8, phi_15b6_7, phi_15b6_8, phi_15c2_11
    // unresolved phi origins: phi_15c2_8, phi_15c9_7, phi_15db_10, phi_15db_7
    // unresolved phi origins: phi_15db_8, phi_15f4_8, phi_15ff_8, phi_161b_11
    // unresolved phi origins: phi_1624_11, phi_162b_7, phi_1644_7, phi_1666_13
    // unresolved phi origins: phi_1666_8, phi_166f_13, phi_166f_8, phi_1688_12
    // unresolved phi origins: phi_168f_10, phi_168f_13, phi_168f_3, phi_168f_9
    // unresolved phi origins: phi_16a8_10, phi_16a8_3, phi_16a8_9, phi_16e8_13
    // unresolved phi origins: phi_16e8_9, phi_1700_9, phi_1745_14, phi_1779_7
    // unresolved phi origins: phi_1789_6, phi_1789_7, phi_179e_5
}

function func_7f322500(uint256 arg_0, (uint256,uint256,uint256,uint256)[] arg_1) // selector 0x7f322500 {
    require((msg.data.length) - (4) >= 64);
    require((msg.data.length) > (4) + calldataload((4) + 32) + 31);
    require(4) + calldataload((4) + 32) + (calldataload((4) + calldataload((4) + 32)) << 7) + 32 <= (msg.data.length);
    (var_0, var_1, var_2) = (calldataload((4)), 32 + (4) + calldataload((4) + 32), calldataload((4) + calldataload((4) + 32)));
    if (!(storage_6[var_0].m1 != 0)) revert error_0x13cb7c51(var_0);
    var_12 = 0;
    while (var_12 < var_2) {
        var_13 = phi_17f4_7;
        if (var_12 >= var_2) {
            internal_5();
            var_13 = phi_17ff_11;
        }
        storage_7[var_0] = storage_7[var_0] + 1;
        var_3 = keccak256(storage_7[var_0]);
        internal_42(var_13 * 128 + var_1, storage_7[var_0] + var_3);
        var_4 = calldataload(((var_13 * 128 + var_1) + 96));
        var_14 = phi_184f_5;
        var_15 = phi_184f_8;
        var_16 = phi_184f_9;
        if (var_4 != 0) {
            var_5 = calldataload((((phi_183c_8)) + 64));
            var_14 = phi_1868_5;
            var_15 = phi_1868_8;
            var_16 = uint16(phi_1868_10) > 40;
        }
        if (!var_16) {
            var_6 = calldataload(((var_15)));
            if (signextend(7, var_6) < ~9999) {
                storage_6[var_0].m0_0 = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_0].m0_0;
            }
        } else {
            var_7 = internal_6(var_14);
            var_8 = calldataload((((var_15)) + 64));
            var_9 = uint128(uint128((uint16((var_8)))) * uint128((3)));
            var_10 = uint128(((var_9))) + uint128((storage_6[var_0].m0_0));
            storage_6[var_0].m0_0 = uint128(var_10) * 256 ** 0 | ~(0xffffffffffffffffffffffffffffffff * 256 ** 0) & storage_6[var_0].m0_0;
        }
        var_12 = 1 + phi_190f_7;
    }
    var_11 = uint32((var_2)) + uint32((uint32(storage_6[var_0].m0_0 / 0x1000000000000000000000000000000000000000000000000)));
    storage_6[var_0].m0_0 = uint32(var_11) * 256 ** 24 | ~(4294967295 * 256 ** 24) & storage_6[var_0].m0_0;
    return mem[free_mem..free_mem + 32]; // return data not recovered
    // unresolved phi origins: phi_17f4_7, phi_17ff_11, phi_183c_8, phi_184f_5
    // unresolved phi origins: phi_184f_8, phi_184f_9, phi_1868_10, phi_1868_5
    // unresolved phi origins: phi_1868_8, phi_190f_7
}

function func_8a56a0aa(address[] arg_0, uint256 arg_1) view // selector 0x8a56a0aa {
    (var_0, var_1, var_2) = internal_51(msg.data.length, 4);
    (var_3, var_4) = internal_52(var_0, var_1, var_2);
    return (var_3, address(var_4));
}

function func_8e76c332() view // selector 0x8e76c332 {
    return storage_1;
}

function func_92f859db(uint256 arg_0) view // selector 0x92f859db {
    var_0 = calldataload((1320));
    return (uint128(storage_6[var_0].m0_0), uint64(uint64(storage_6[var_0].m0_0 / 0x100000000000000000000000000000000)), uint32(uint32(storage_6[var_0].m0_0 / 0x1000000000000000000000000000000000000000000000000)), uint8(storage_6[var_0].m0_0 / 0x100000000000000000000000000000000000000000000000000000000) != 0, storage_6[var_0].m1, signextend(15, signextend(15, storage_6[var_0].m2)));
}

function func_9a06e70e(address arg_0, uint256 arg_1, bytes arg_2) // selector 0x9a06e70e {
    require((msg.data.length) - (4) >= 96);
    var_0 = calldataload(((4)));
    (var_1, var_2) = (((4) + calldataload((4) + 64)) + 32, calldataload(((4) + calldataload((4) + 64))));
    (var_3, var_4, var_5, var_6) = (var_7, calldataload((4) + 32), var_8, var_9);
    (var_10, var_11, var_12) = internal_57(var_3, var_4, var_5, var_6, 2584143630);
    return (var_10, uint64(var_11), var_12 != 0);
}

function func_a42c718d(bool arg_0, uint256 arg_1) view // selector 0xa42c718d {
    (var_0, var_1) = (calldataload((4)), calldataload((805) + 32));
    var_11 = var_0;
    while (true) {
        var_12 = 1 != var_11;
        if (1 != var_11) {
            var_12 = ~0 != phi_1c46_7;
        }
        var_13 = var_12;
        if (var_12 != 0) {
            var_13 = phi_1c53_7 != 0;
        }
        var_14 = phi_1c57_7;
        var_15 = var_13;
        if (var_13 != 0) {
            var_14 = phi_1c5e_7;
            var_15 = phi_1c5e_4 < var_1;
        }
        if (var_15 != 0) {
            var_2 = internal_35(2, var_14);
            if (0 - var_2 != 0) {
                if (phi_1c68_7 <= 0) {
                    var_3 = internal_18(phi_1c8a_7, 3);
                    var_4 = internal_20(1, var_3);
                    var_16 = phi_1cbf_5;
                    var_17 = phi_1cbf_8;
                    if (var_4 >= ~999999) {
                        label_0x1ccd:
                        var_18 = phi_1ccd_4;
                        var_19 = var_17;
                        if (var_17 > var_16) {
                            var_18 = phi_1cd6_4;
                            var_19 = phi_1cd6_7;
                        }
                        var_5 = internal_6(var_18);
                        var_6 = internal_11(64, var_5);
                        var_20 = phi_1cf2_7;
                        var_21 = !phi_1cf2_8;
                        if (var_6 == 0) {
                            var_7 = internal_35(7, var_19);
                            var_20 = phi_1d05_7;
                            var_21 = !phi_1d05_8;
                        }
                        if (var_21 != 0) {
                            var_8 = internal_16(7, var_20);
                        }
                        var_11 = phi_1d1a_7;
                        continue;
                    }
                } else {
                    var_9 = internal_18(phi_1c8a_7, 3);
                    if ((1 < 0) & (var_9 + 1 >= var_9) | (var_9 + 1 < var_9) & (1 >= 0) != 0) {
                        internal_7();
                    }
                    label_0x1c83:
                    var_16 = phi_1c83_5;
                    var_17 = phi_1c83_8;
                    goto label_0x1ccd;
                }
            } else {
                var_10 = internal_16(2, phi_1c68_7);
                goto label_0x1c83;
            }
        }
    }
    return mem[free_mem..free_mem + 96]; // return data not recovered
    // unresolved phi origins: phi_1c46_7, phi_1c53_7, phi_1c57_7, phi_1c5e_4
    // unresolved phi origins: phi_1c5e_7, phi_1c68_7, phi_1c83_5, phi_1c83_8
    // unresolved phi origins: phi_1c8a_7, phi_1cbf_5, phi_1cbf_8, phi_1ccd_4
    // unresolved phi origins: phi_1cd6_4, phi_1cd6_7, phi_1cf2_7, phi_1cf2_8
    // unresolved phi origins: phi_1d05_7, phi_1d05_8, phi_1d1a_7
}

function func_b1c9fe6e() view // selector 0xb1c9fe6e {
    require(uint8(storage_0) < 6, Panic(33));
    return uint8(storage_0);
}

function func_b5d4d73c(bytes arg_0) view // selector 0xb5d4d73c {
    (var_0, var_1) = ((4) + calldataload((4)) + 32, calldataload((4) + calldataload((4))));
    (var_2, var_3) = internal_64(var_0, var_1);
    return mem[free_mem..free_mem + free_mem + (mload(var_2) + 31 & ~31) + 96 - free_mem]; // return data not recovered
}

function func_c513bb71(address arg_0, uint256 arg_1) view // selector 0xc513bb71 {
    (var_0, var_1) = (var_2, calldataload(32 + (760)));
    return storage_8[var_0][var_1];
}

function func_c8f7a817() view // selector 0xc8f7a817 {
    return storage_4;
}

function func_cd78a011(uint256 arg_0, uint256 arg_1) view // selector 0xcd78a011 {
    (var_0, var_1) = (calldataload((4)), calldataload((1681) + 32));
    (var_2, var_3) = internal_66(var_0, var_1);
    var_4 = free_mem + 96;
    var_5 = 0;
    while (var_5 < mload(var_2)) {
        var_4 = phi_2a1c_7 + 32;
        var_5 = 1 + phi_2a1c_9;
    }
    return mem[free_mem..free_mem + var_4 - free_mem]; // return data not recovered
    // unresolved phi origins: phi_2a1c_7, phi_2a1c_9
}

function func_d1b34a04(bytes arg_0, uint256 arg_1) // selector 0xd1b34a04 {
    (var_0, var_1, var_2) = internal_67(msg.data.length, 4);
    if (!(128 >= var_1)) revert error_0x44d676c2(var_1);
    var_3 = keccak256(mem[free_mem + 32..free_mem + 32 + var_1] /* slice not recovered */);
    var_10 = 0;
    while (true) {
        var_15 = phi_1f92_5;
        if (var_10 < var_2) {
            var_4 = (var_1) + (32);
            var_11 = phi_1fa9_9;
            if (var_4 > 18446744073709551615) {
                internal_3();
                var_11 = phi_1fb9_9;
            }
            if (var_11 != 0) {
            }
            var_12 = phi_1fea_7;
            var_13 = 0;
            while (var_13 < var_1) {
                var_5 = ((var_13)) + ((var_12));
                var_14 = phi_2002_9;
                if (phi_1ff9_9 >= var_1) {
                    internal_5();
                    var_14 = phi_200d_9;
                }
                if (var_14 >= var_6) {
                    internal_5();
                }
                var_12 = phi_2038_7;
                var_13 = 1 + phi_2038_9;
            }
            var_7 = keccak256(mem[free_mem + 32 + (31 + var_1) / 32 * 32 + 32..free_mem + 32 + (31 + var_1) / 32 * 32 + 32 + var_6] /* slice not recovered */);
            var_8 = internal_11(251, var_7);
            if (0 - var_8 != 0) {
                var_10 = 1 + phi_2082_7;
                continue;
            } else {
            }
        }
        label_0x208c:
        var_9 = internal_6(storage_9[var_15]);
        storage[phi_20a6_8] = var_9; // slot not recovered
        if (var_2 > 3) {
            log(topics: [const_5747456c, var_15], data: [var_2, msg.sender]); // event not recovered
        }
        return mem[free_mem + 32 + (31 + var_1) / 32 * 32..free_mem + 32 + (31 + var_1) / 32 * 32 + 32]; // return data not recovered
    }
    var_15 = phi_207c_5;
    goto label_0x208c;
    // unresolved phi origins: phi_1f92_5, phi_1fa9_9, phi_1fb9_9, phi_1fea_7
    // unresolved phi origins: phi_1ff9_9, phi_2002_9, phi_200d_9, phi_2038_7
    // unresolved phi origins: phi_2038_9, phi_207c_5, phi_2082_7, phi_20a6_8
}

function func_d28689ea(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0xd28689ea {
    (var_0, var_1, var_2) = internal_68(msg.data.length, 4);
    var_3 = (var_2) + (var_1);
    if (var_3 > storage_7[var_0]) {
    }
    var_12 = 0;
    var_13 = 0;
    var_14 = var_1;
    var_15 = phi_2123_9;
    while (var_14 < var_15) {
        var_16 = phi_2130_10;
        var_17 = phi_2130_12;
        var_18 = phi_2130_12;
        if (var_14 >= storage_7[var_0]) {
            internal_5();
            var_16 = phi_213a_10;
            var_17 = phi_213a_12;
            var_18 = phi_213a_14;
        }
        var_4 = keccak256(storage_7[var_0]);
        var_5 = internal_19(signextend(7, storage[var_4 + var_18]), var_16); // slot not recovered
        var_19 = phi_2159_12;
        var_20 = phi_2159_6;
        var_21 = phi_2159_12;
        if (var_17 >= storage_7[var_0]) {
            internal_5();
            var_19 = phi_2167_12;
            var_20 = phi_2167_13;
            var_21 = phi_2167_15;
        }
        var_6 = keccak256(storage_7[var_0]);
        var_22 = var_19;
        if (uint16(storage[var_6 + var_21] / 0x1000000000000000000000000) > var_20) { // slot not recovered
            if (var_19 >= storage_7[var_0]) {
                internal_5();
            }
            var_7 = keccak256(storage_7[var_0]);
            var_22 = phi_219c_12;
        }
        var_23 = var_22;
        var_24 = phi_21b5_7;
        if (var_22 >= storage_7[var_0]) {
            internal_5();
            var_23 = phi_21c0_14;
            var_24 = phi_21c0_7;
        }
        var_8 = keccak256(storage_7[var_0]);
        var_25 = phi_21c7_11;
        if (uint8(storage[var_8 + var_23] / 0x10000000000000000000000000000) != 0) { // slot not recovered
            var_9 = internal_6(var_24);
            var_25 = phi_21eb_11;
        }
        var_10 = internal_6(var_25);
        var_12 = phi_21f9_10;
        var_13 = phi_21f9_14;
        var_14 = 1 + phi_21f9_12;
        var_15 = phi_21f9_9;
    }
    if (!var_13) {
    } else {
        var_11 = internal_16(phi_2204_11, var_12);
    }
    return mem[free_mem..free_mem + 96]; // return data not recovered
    // unresolved phi origins: phi_2123_9, phi_2130_10, phi_2130_12, phi_213a_10
    // unresolved phi origins: phi_213a_12, phi_213a_14, phi_2159_12, phi_2159_6
    // unresolved phi origins: phi_2167_12, phi_2167_13, phi_2167_15, phi_219c_12
    // unresolved phi origins: phi_21b5_7, phi_21c0_14, phi_21c0_7, phi_21c7_11
    // unresolved phi origins: phi_21eb_11, phi_21f9_10, phi_21f9_12, phi_21f9_14
    // unresolved phi origins: phi_21f9_9, phi_2204_11
}

function func_d408cce2() view // selector 0xd408cce2 {
    return address(storage_5);
}

function func_d75aec4e(uint256 arg_0) view // selector 0xd75aec4e {
    var_0 = calldataload((760));
    return storage_9[var_0];
}

function func_d75fd882(uint256 arg_0) view // selector 0xd75fd882 {
    var_0 = calldataload((760));
    if (!(var_0 >= 0)) revert error_0xab1156f6(var_0);
    if (0 - var_0 != 0) {
        var_1 = (var_0) + (1);
        var_2 = internal_69(2, var_1);
        var_6 = var_0;
        var_7 = var_2;
        while (var_7 < var_6) {
            var_3 = internal_69(var_7, var_0);
            var_4 = ((var_3)) + ((phi_2288_5));
            var_5 = internal_69(2, var_4);
            var_6 = phi_22aa_3;
            var_7 = phi_22aa_6;
        }
    } else {
    }
    return mem[free_mem..free_mem + 32]; // return data not recovered
    // unresolved phi origins: phi_2288_5, phi_22aa_3, phi_22aa_6
}

function func_da36d3db() view // selector 0xda36d3db {
    return storage_2;
}

function func_de98356b(uint128 arg_0, int128 arg_1) // selector 0xde98356b {
    (var_0, var_1) = (calldataload((4)), calldataload((4) + 32));
    var_2 = internal_6(storage_2);
    storage_2 = var_2;
    storage_6[var_2].m0_0 = ~0xffffffff000000000000000000000000000000000000000000000000 & (uint64(block.timestamp) * 0x100000000000000000000000000000000 | storage_6[var_2].m0_0 & ~0xffffffffffffffffffffffffffffffffffffffffffffffff | uint128(var_0));
    var_3 = internal_71(13, var_0);
    storage_6[var_2].m0_0 = 0x100000000000000000000000000000000000000000000000000000000 * !uint128(var_3) | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_2].m0_0;
    storage_6[var_2].m1 = storage_6[var_2].m1 & ~0xffffffffffffffffffffffffffffffffffffffff | msg.sender;
    storage_6[var_2].m2 = uint128(var_1) | ~0xffffffffffffffffffffffffffffffff & storage_6[var_2].m2;
    var_4 = internal_11(1000, uint128(var_0));
    storage_8[msg.sender][var_2] = var_4;
    log(topics: [0x65afcafe996817e1d734498dd941e92e4af4070b75c75e867eed4762af1d7d35, var_2], data: [msg.sender, uint128(var_0)]); // event not recovered
    return var_2;
}

function func_ee645fab(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0xee645fab {
    (var_0, var_1, var_2) = internal_68(msg.data.length, 4);
    require(0 - var_1 != 0, "zero denom");
    var_3 = internal_16(var_1, var_0);
    var_4 = internal_35(var_1, var_0);
    var_12 = var_4 != 0;
    if (var_4 != 0) {
        var_12 = var_1 < 0 != var_4 < 0;
    }
    var_13 = var_3;
    if (var_12 != 0) {
        var_5 = internal_20(1, var_3);
        var_13 = var_5;
    }
    var_6 = internal_18(var_13, 1000);
    var_7 = internal_19(var_2, var_6);
    if (var_7 < 0) {
        var_8 = internal_35(3, phi_246f_8);
        var_9 = internal_16(3, phi_247a_7);
        var_10 = internal_63(var_9);
        var_11 = internal_19(var_8, var_10);
    }
    return mem[free_mem..free_mem + 96]; // return data not recovered
    // unresolved phi origins: phi_246f_8, phi_247a_7
}

// internal function at 0x2ae8
function internal_3() internal {
    revert(Panic(65));
}

// internal function at 0x2b13
function internal_5() internal {
    revert(Panic(50));
}

// internal function at 0x254e
function internal_7() internal {
    revert(Panic(17));
}

// internal function at 0x2584
function internal_6(uint256 param_0) internal returns (uint256) {
    if (!(param_0 + 1)) {
        internal_7();
    }
    return (1 + unknown);
}

// internal function at 0x7b1
function internal_1(uint256 param_0) internal returns (uint256, uint256) {
    if (param_0 >= 2) {
        var_0 = ((1)) + (1);
        if (var_0 > 18446744073709551615) {
            internal_3();
        }
        if (var_0 != 0) {
        }
        var_8 = 2;
        while (true) {
            var_1 = (var_8) * (var_8);
            if (var_1 <= param_0) {
                var_9 = phi_829_3;
                var_10 = phi_829_3;
                if (var_8 >= var_0) {
                    internal_5();
                    var_9 = phi_833_3;
                    var_10 = phi_833_5;
                }
                var_14 = var_9;
                if (!mload(32 + 32 * var_10 + free_mem)) {
                    var_2 = ((var_9)) * ((var_9));
                    var_11 = phi_851_5;
                    while (var_11 <= param_0) {
                        var_12 = phi_85c_3;
                        var_13 = phi_85c_4;
                        if (var_11 >= var_0) {
                            internal_5();
                            var_12 = phi_868_3;
                            var_13 = phi_868_4;
                        }
                        var_3 = (var_12) + (var_13);
                        var_11 = phi_889_5;
                    }
                    var_14 = phi_890_3;
                }
                var_4 = internal_6(var_14);
                var_8 = phi_89c_5;
                continue;
            }
        }
        var_15 = 0;
        var_16 = 0;
        var_17 = 2;
        while (var_17 <= param_0) {
            var_18 = phi_8b0_0;
            var_19 = phi_8b0_1;
            var_20 = phi_8b0_3;
            var_21 = phi_8b0_3;
            if (var_17 >= var_0) {
                internal_5();
                var_18 = phi_8ba_0;
                var_19 = phi_8ba_1;
                var_20 = phi_8ba_3;
                var_21 = phi_8ba_5;
            }
            var_22 = var_20;
            if (!mload(32 + 32 * var_21 + free_mem)) {
                var_5 = internal_6(var_18);
                var_6 = (((var_20))) + (((var_19)));
                var_22 = phi_8e5_3;
            }
            var_7 = internal_6(var_22);
            var_15 = phi_8f2_0;
            var_16 = phi_8f2_1;
            var_17 = phi_8f2_5;
        }
        return (var_15, var_16);
    } else {
        return (0, 0);
    }
    // unresolved phi origins: phi_829_3, phi_833_3, phi_833_5, phi_851_5
    // unresolved phi origins: phi_85c_3, phi_85c_4, phi_868_3, phi_868_4
    // unresolved phi origins: phi_889_5, phi_890_3, phi_89c_5, phi_8b0_0
    // unresolved phi origins: phi_8b0_1, phi_8b0_3, phi_8ba_0, phi_8ba_1
    // unresolved phi origins: phi_8ba_3, phi_8ba_5, phi_8e5_3, phi_8f2_0
    // unresolved phi origins: phi_8f2_1, phi_8f2_5
}

// internal function at 0x25b3
function internal_10() internal {
    revert(Panic(33));
}

// internal function at 0x2527
function internal_12() internal {
    revert(Panic(18));
}

// internal function at 0x253b
function internal_11(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    return (unknown % unknown);
}

// internal function at 0x901
function internal_8(uint256 param_0) internal returns (uint256) {
    require(msg.sender == address(storage_5));
    if (uint8(storage_0) > 5) {
        internal_10();
    }
    if (uint8(storage_0) != 0) {
        if (uint8(storage_0) > 5) {
            internal_10();
        }
        if (uint8(storage_0) - 1 != 0) {
            if (uint8(storage_0) > 5) {
                internal_10();
            }
            if (uint8(storage_0) - 2 != 0) {
                if (uint8(storage_0) > 5) {
                    internal_10();
                }
                if (uint8(storage_0) - 3 != 0) {
                    if (uint8(storage_0) > 5) {
                        internal_10();
                    }
                    if (uint8(storage_0) - 4 != 0) {
                        require(uint8(storage_0)) < 6, Panic(33);
                        require(0) < 6, Panic(33);
                        revert();
                    } else {
                        var_0 = internal_11(2, param_0);
                        if (!var_0) {
                            label_0x9a8:
                            var_8 = 0;
                        } else {
                        }
                        label_0xa68:
                        if (var_8 > 5) {
                            internal_10();
                        }
                        storage_0 = var_8 | ~255 & storage_0;
                        var_1 = internal_11(9, param_0 >> 8);
                        var_2 = (var_1) + (1);
                        var_3 = (var_2) + (storage_1);
                        storage_1 = var_3;
                        if (var_8 > 5) {
                            internal_10();
                        }
                        if (uint8(storage_0) > 5) {
                            internal_10();
                        }
                        log(topics: [0xdb4a55748bd1f32f4c289b642c0cb4033124601584851d067bafd57d74b65259, uint8(storage_0), var_8, msg.sender], data: [storage_1]); // event not recovered
                        return (var_8);
                    }
                } else {
                    var_4 = internal_11(11, param_0);
                    if (10 == var_4) {
                        var_8 = 5;
                    } else {
                    }
                    goto label_0xa68;
                }
            } else {
                var_5 = internal_11(7, param_0);
                if (var_5 < 2) {
                } else {
                }
            }
        } else {
            var_6 = internal_11(5, param_0);
            if (4 == var_6) {
                goto label_0x9a8;
            } else {
            }
            goto label_0xa68;
        }
        label_0x96f:
        var_8 = phi_96f_3;
        goto label_0xa68;
    } else {
        var_7 = internal_11(3, param_0);
        if (!var_7) {
        } else {
        }
        goto label_0x96f;
    }
    goto label_0x96f;
    // unresolved phi origins: phi_96f_3
}

// internal function at 0x2c15
function internal_16(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    if ((param_0 == ~0) & (param_1 == 0x8000000000000000000000000000000000000000000000000000000000000000) != 0) {
        internal_7();
    }
    return (sdiv(unknown, unknown));
}

// internal function at 0x2be8
function internal_17(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!uint64(param_0)) {
        internal_12();
    }
    return (uint64(param_1) % uint64(param_0));
}

// internal function at 0x2b6c
function internal_18(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if ((param_0 == 0x8000000000000000000000000000000000000000000000000000000000000000) & (param_1 < 0) != 0) {
        internal_7();
    }
    require(!param_1 | (param_0 == sdiv(param_0 * param_1, param_1)) != 0, Panic(17));
    return (param_0 * param_1);
}

// internal function at 0x2b9b
function internal_19(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if ((param_1 < 0) & (param_0 + param_1 >= param_0) | (param_0 + param_1 < param_0) & (param_1 >= 0) != 0) {
        internal_7();
    }
    return (param_0 + param_1);
}

// internal function at 0x2bc2
function internal_20(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if ((param_0 < 0) & (param_1 - param_0 < param_1) | (param_1 - param_0 > param_1) & (param_0 >= 0) != 0) {
        internal_7();
    }
    return (param_1 - param_0);
}

// internal function at 0xb24
function internal_15(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    var_14 = 0;
    while (true) {
        if (var_14 >= param_1) {
            var_35 = phi_d62_0;
            var_36 = phi_d62_1;
            var_37 = phi_d62_2;
        } else {
            var_15 = 0;
            while (true) {
                var_34 = phi_b3d_2;
                if (var_15 >= storage_10) {
                    label_0xd48:
                    var_0 = internal_16(2, param_0);
                    if (var_34 > var_0) {
                        var_35 = phi_d62_0;
                        var_36 = phi_d62_1;
                        var_37 = phi_d62_2;
                        return (var_35, var_36, var_37);
                    } else {
                        var_14 = 1 + phi_d5b_4;
                        continue;
                    }
                } else {
                    if (var_15 >= storage_10) {
                        internal_5();
                    }
                    var_1 = keccak256(10);
                    var_16 = phi_b59_5;
                    var_17 = storage[var_1 + phi_b59_8]; // slot not recovered
                    var_18 = 0;
                    while (true) {
                        var_30 = var_16;
                        if (var_18 >= var_17) {
                            label_0xcd2:
                            var_33 = var_30 > 0;
                            if (var_30 > 0) {
                                var_31 = phi_cdd_5;
                                if (var_30 >= storage_10) {
                                    internal_5();
                                    var_31 = phi_ceb_9;
                                }
                                var_2 = keccak256(10);
                                var_32 = var_2 + var_31;
                                if (0 >= storage[var_2 + var_31]) { // slot not recovered
                                    internal_5();
                                    var_32 = phi_d04_8;
                                }
                                var_3 = keccak256(var_32);
                                var_4 = internal_17(53, uint64(storage[var_3])); // slot not recovered
                                var_33 = !uint64(phi_d29_7);
                            }
                            if (!var_33) {
                                var_15 = 1 + phi_d3f_5;
                                continue;
                            } else {
                                var_34 = phi_d3a_2;
                                goto label_0xd48;
                            }
                        } else {
                            var_19 = phi_b6f_5;
                            var_20 = phi_b6f_7;
                            if (var_16 >= storage_10) {
                                internal_5();
                                var_19 = phi_b7b_10;
                                var_20 = phi_b7b_7;
                            }
                            var_5 = keccak256(10);
                            var_21 = var_20;
                            var_22 = var_5 + var_19;
                            if (var_20 >= storage[var_5 + var_19]) { // slot not recovered
                                internal_5();
                                var_21 = phi_b94_10;
                                var_22 = phi_b94_9;
                            }
                            var_6 = keccak256(var_22);
                            var_23 = phi_b9b_2;
                            var_24 = phi_b9b_4;
                            var_25 = phi_b9b_7;
                            var_26 = uint8(storage[var_6 + var_21] / 0x1000000000000000000000000); // slot not recovered
                            if (uint8(storage[var_6 + var_21] / 0x1000000000000000000000000) != 0) { // slot not recovered
                                var_23 = phi_bbb_2;
                                var_24 = phi_bbb_4;
                                var_25 = phi_bbb_7;
                                var_26 = phi_bbb_4 > 0;
                            }
                            if (!var_26) {
                                var_7 = ((var_25)) * ((var_25));
                                var_8 = (((var_24))) + (1);
                                var_9 = internal_18(var_8, signextend(3, storage[phi_be0_8] / 0x10000000000000000)); // slot not recovered
                                var_10 = internal_18(uint64(storage[phi_bf6_8]), 3); // slot not recovered
                                var_11 = internal_19(var_9, var_10);
                                var_12 = internal_20(var_7, var_11);
                                storage[phi_c20_8] = 0x1000000000000000000000000 | ~0xff000000000000000000000000 & storage[phi_c20_8]; // slot not recovered
                                var_27 = phi_c20_5;
                                var_28 = phi_c20_7;
                                var_29 = phi_c20_10;
                                if (var_12 > var_23) {
                                    var_27 = phi_c3c_5;
                                    var_28 = phi_c3c_7;
                                    var_29 = phi_c3c_9;
                                }
                                if (var_29 < param_0) {
                                    var_13 = internal_17(89, uint64(storage[phi_c9a_8])); // slot not recovered
                                    if (0 - uint64(var_13) != 0) {
                                        label_0xcca:
                                        var_16 = phi_cca_5;
                                        var_17 = phi_cca_6;
                                        var_18 = 1 + phi_cca_7;
                                        continue;
                                    } else {
                                        var_30 = phi_cc1_5;
                                        goto label_0xcd2;
                                    }
                                } else {
                                }
                            } else {
                                goto label_0xcca;
                            }
                        }
                    }
                }
            }
        }
        return (var_35, var_36, var_37);
    }
    log(topics: [0x7a98e68b83e2304a88a5e88da2cb94e0c5df69fe89365bddfa6c40fa01a99ca0, var_27, var_28], data: [var_29]); // event not recovered
    var_35 = phi_c7f_5;
    var_36 = phi_c7f_7;
    var_37 = phi_c7f_9;
    return (var_35, var_36, var_37);
    // unresolved phi origins: phi_b3d_2, phi_b59_5, phi_b59_8, phi_b6f_5
    // unresolved phi origins: phi_b6f_7, phi_b7b_10, phi_b7b_7, phi_b94_10
    // unresolved phi origins: phi_b94_9, phi_b9b_2, phi_b9b_4, phi_b9b_7
    // unresolved phi origins: phi_bbb_2, phi_bbb_4, phi_bbb_7, phi_be0_8
    // unresolved phi origins: phi_bf6_8, phi_c20_10, phi_c20_5, phi_c20_7
    // unresolved phi origins: phi_c20_8, phi_c3c_5, phi_c3c_7, phi_c3c_9
    // unresolved phi origins: phi_c7f_5, phi_c7f_7, phi_c7f_9, phi_c9a_8
    // unresolved phi origins: phi_cc1_5, phi_cca_5, phi_cca_6, phi_cca_7
    // unresolved phi origins: phi_cdd_5, phi_ceb_9, phi_d04_8, phi_d29_7
    // unresolved phi origins: phi_d3a_2, phi_d3f_5, phi_d5b_4, phi_d62_0
    // unresolved phi origins: phi_d62_1, phi_d62_2
}

// internal function at 0xda1
function internal_23(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
        var_2 = param_1;
        label_0xddb:
        var_14 = var_2 + ~0;
        var_2 = var_14;
        if (var_2 + ~0 != 0) {
            goto label_0xddb;
        }
    }
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    while (var_5 < param_1) {
        var_6 = phi_e29_3;
        var_7 = phi_e29_3;
        if (var_5 >= param_1) {
            internal_5();
            var_6 = phi_e36_3;
            var_7 = phi_e36_8;
        }
        var_8 = var_6;
        if (var_6 >= storage_6[calldataload(32 * var_7 + param_0)].m0_0) {
            internal_5();
            var_8 = phi_ed9_3;
        }
        var_9 = phi_ee0_1;
        var_10 = var_8;
        var_11 = var_8;
        if (var_8 >= mload(free_mem)) {
            internal_5();
            var_9 = phi_ef6_1;
            var_10 = phi_ef6_3;
            var_11 = phi_ef6_5;
        }
        var_0 = internal_19(signextend(15, mload(160 + mload(32 + 32 * var_11 + free_mem))), var_9);
        var_12 = phi_f17_2;
        var_13 = phi_f17_3;
        if (var_10 >= param_1) {
            internal_5();
            var_12 = phi_f24_2;
            var_13 = phi_f24_5;
        }
        if (mload(96 + mload(32 + 32 * var_13 + free_mem)) != 0) {
            var_1 = internal_6(var_12);
        }
        var_3 = phi_f4a_1;
        var_4 = phi_f4a_2;
        var_5 = 1 + phi_f4a_3;
    }
    return (free_mem, var_3, var_4);
    // unresolved phi origins: phi_e29_3, phi_e36_3, phi_e36_8, phi_ed9_3
    // unresolved phi origins: phi_ee0_1, phi_ef6_1, phi_ef6_3, phi_ef6_5
    // unresolved phi origins: phi_f17_2, phi_f17_3, phi_f24_2, phi_f24_5
    // unresolved phi origins: phi_f4a_1, phi_f4a_2, phi_f4a_3
}

// internal function at 0xf5a
function internal_25(uint256 param_0, uint256 param_1) internal {
    if (!(msg.sender == address(storage_5))) revert error_0x05fb5e1b();
    if (!(param_1 <= 64)) revert error_0x05fb5e1b();
    if (uint8(storage_0) > 5) {
        internal_10();
    }
    if (uint8(storage_0) - 5 != 0) {
        var_0 = 33 + (32 + free_mem) + ((32 + free_mem));
        var_1 = keccak256(mem[32 + free_mem..32 + free_mem + ~31 + var_0 - free_mem] /* slice not recovered */);
        storage_3 = var_1;
        storage_0 = 5 | ~255 & storage_0;
        log(topics: [const_5747456c, var_1], data: [param_1, msg.sender]); // event not recovered
        return;
    } else {
        require(uint8(storage_0)) < 6, Panic(33);
        require(5) < 6, Panic(33);
        revert error_0x05fb5e1b();
    }
}

// internal function at 0x24ec
function internal_30(uint256 param_0, uint256 param_1) internal {
    storage[param_1] = 0; // slot not recovered
    var_0 = keccak256(param_0);
    var_1 = var_0;
    while (var_0 + storage[param_1] > var_1) { // slot not recovered
        storage[phi_250c_2] = ~0xffffffffffffffffffffffffff & storage[phi_250c_2]; // slot not recovered
        var_1 = 1 + phi_250c_2;
    }
    return;
    // unresolved phi origins: phi_250c_2
}

// internal function at 0x24cc
function internal_29(uint256 param_0, uint256 param_1) internal returns (uint256) {
    while (param_1 > 1 + phi_24d5_0) {
        internal_30(phi_24cc_0, 0);
    }
    return (unknown);
    // unresolved phi origins: phi_24cc_0, phi_24d5_0
}

// internal function at 0x24ae
function internal_28(uint256 param_0, uint256 param_1) internal {
    storage[param_1] = 0; // slot not recovered
    var_0 = keccak256(param_0);
    var_1 = internal_29(var_0 + storage[param_1], var_0); // slot not recovered
    return;
}

// internal function at 0x2cc5
function internal_35(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    return (smod(unknown, unknown));
}

// internal function at 0x2d07
function internal_38(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!uint8(param_0)) {
        internal_12();
    }
    return (uint8(param_1) % uint8(param_0));
}

// internal function at 0x2d28
function internal_39(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!uint64(param_0)) {
        internal_12();
    }
    return (uint64(param_1) / uint64(param_0));
}

// internal function at 0x2db2
function internal_42(uint256 param_0, uint256 param_1) internal {
    require(calldataload(param_0)) == signextend(7, (calldataload(param_0)));
    storage[param_1] = uint64(calldataload(param_0)) | storage[param_1] & ~18446744073709551615; // slot not recovered
    require(calldataload(param_0 + 32) == uint32(calldataload(param_0 + 32)));
    storage[param_1] = storage[param_1] & ~0xffffffffffffffffffffffff | uint64(calldataload(param_0)) | calldataload(param_0 + 32) << 64 & 0xffffffff0000000000000000; // slot not recovered
    require(calldataload(param_0 + 64)) == uint16((calldataload(param_0 + 64)));
    storage[param_1] = calldataload(param_0 + 64) << 96 & 0xffff000000000000000000000000 | ~0xffff000000000000000000000000 & storage[param_1]; // slot not recovered
    var_0 = calldataload((param_0 + 96));
    storage[param_1] = (var_0 != 0) << 112 & 0xff0000000000000000000000000000 | ~0xff0000000000000000000000000000 & storage[param_1]; // slot not recovered
    return;
}

// internal function at 0x28e2
function internal_51(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    (var_0, var_1) = ((param_1 + calldataload(param_1)) + 32, calldataload((param_1 + calldataload(param_1))));
    return (var_0, var_1, calldataload(32 + unknown));
}

// internal function at 0x1960
function internal_52(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256, uint256) {
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    while (var_5 < param_1) {
        var_6 = phi_196d_0;
        var_7 = phi_196d_1;
        var_8 = phi_196d_2;
        if (var_5 >= param_1) {
            internal_5();
            var_6 = phi_197b_0;
            var_7 = phi_197b_1;
            var_8 = phi_197b_8;
        }
        var_0 = calldataload((32 * var_8 + param_0));
        var_1 = (storage_8[address((var_0))][((var_6))]) + ((var_6));
        var_9 = phi_19c9_2;
        var_10 = !address(phi_19c9_1);
        if (address(var_7) != 0) {
            var_9 = phi_19dc_2;
            var_10 = phi_19dc_3 > storage_8[address(phi_19dc_1)][param_2];
        }
        if (var_10 != 0) {
            var_11 = phi_1a08_2;
            if (var_9 >= param_1) {
                internal_5();
                var_11 = phi_1a12_6;
            }
            var_2 = calldataload((32 * var_11 + param_0));
        }
        var_3 = phi_1a31_0;
        var_4 = phi_1a31_1;
        var_5 = 1 + phi_1a31_2;
    }
    return (var_3, var_4);
    // unresolved phi origins: phi_196d_0, phi_196d_1, phi_196d_2, phi_197b_0
    // unresolved phi origins: phi_197b_1, phi_197b_8, phi_19c9_1, phi_19c9_2
    // unresolved phi origins: phi_19dc_1, phi_19dc_2, phi_19dc_3, phi_1a08_2
    // unresolved phi origins: phi_1a12_6, phi_1a31_0, phi_1a31_1, phi_1a31_2
}

// internal function at 0x2f26
function internal_58(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    return ((~31 & unknown + 31) + unknown + 96);
}

// internal function at 0x2f7e
function internal_60() internal returns (uint256) {
    var_0 = 0;
    if (returndatasize() > 3) {
        var_0 = abi.decode(returndata, (uint256)) >> 224;
    }
    return (var_0);
}

// internal function at 0x2fcf
function internal_62() internal returns (uint256) {
    if (returndatasize() >= 68) {
        if (!((returndata_word_0 > 18446744073709551615) | (returndata_word_0 + 36 > returndatasize()))) {
            if (mload(free_mem + returndata_word_0) <= 18446744073709551615) {
                if (32 + mload(free_mem + returndata_word_0) + free_mem + returndata_word_0 <= ~3 + free_mem + returndatasize()) {
                    return (free_mem + returndata_word_0);
                } else {
                    return (0);
                }
            } else {
                return (0);
            }
        } else {
            return (0);
        }
    } else {
        return (0);
    }
}

// internal function at 0x3049
function internal_63(uint256 param_0) internal returns (uint256) {
    if (!(param_0 + 0x8000000000000000000000000000000000000000000000000000000000000000)) {
        internal_7();
    }
    return (0 - unknown);
}

// internal function at 0x1a43
function internal_57(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256, uint256, uint256) {
    if (!(storage_6[param_1].m1 != 0)) revert error_0x13cb7c51(param_1);
    var_0 = internal_58(param_1, param_2, param_3, 4 + free_mem);
    var_1 = address(param_0).call.func_a7ee895f();
    var_10 = var_1;
    if (var_1 != 0) {
        require((unknown + returndatasize()) - (unknown) >= 64);
        require(mload((unknown) + 32) == uint64(mload((unknown) + 32)));
        (var_2, var_3) = (mload((free_mem)), mload((free_mem) + 32));
        var_10 = var_2;
    }
    if (true) {
        var_4 = internal_16(1000, var_10);
        var_5 = signextend(15, ((var_4))) + signextend(15, (signextend(15, storage[(storage_6[param_1].m0_0)].m2))); // slot not recovered
        storage[phi_1bcd_7] = storage[phi_1bcd_7] & ~(256 ** 0 * 0xffffffffffffffffffffffffffffffff) | 256 ** 0 * uint128(var_5); // slot not recovered
        var_6 = (uint64(((var_3)))) + (storage_8[msg.sender][param_1]);
        storage_8[msg.sender][param_1] = var_6;
        var_12 = 1;
        var_13 = phi_1c22_3;
    } else {
        var_7 = internal_60();
        if (147028384 - var_7 != 0) {
            label_0x1b34:
            if (!returndatasize()) {
                var_11 = 96;
            } else {
                var_11 = free_mem + (~31 & returndatasize() + 31);
            }
            if (mload(var_11) > 0) {
                if (0 >= mload(var_11)) {
                    internal_5();
                }
                var_8 = internal_63(mload(32 + var_11) >> 248);
            } else {
            }
            var_12 = phi_1b95_7;
            var_13 = storage_6[param_1].m0_0;
        } else {
            var_9 = internal_62();
            if (var_9 != 0) {
                storage[var_3] = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage[var_3]; // slot not recovered
                var_12 = mload(var_9);
                var_13 = storage_6[param_1].m0_0;
            } else {
                goto label_0x1b34;
            }
        }
    }
    return (var_12, var_13, 0);
    // unresolved phi origins: phi_1b95_7, phi_1bcd_7, phi_1c22_3
}

// internal function at 0x1d2a
function internal_64(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
    }
    var_7 = 0;
    var_8 = 0;
    while (var_8 < param_1) {
        var_0 = (param_1) - (1);
        var_1 = ((var_0)) - (((var_8)));
        var_9 = phi_1d95_2;
        if (var_1 >= param_1) {
            internal_5();
            var_9 = phi_1d9d_2;
        }
        var_10 = phi_1da4_1;
        var_11 = var_9;
        var_12 = calldataload(phi_1da4_6 + param_0) >> 248 << 248 >> 248;
        if (var_9 >= param_1) {
            internal_5();
            var_10 = phi_1dc2_1;
            var_11 = phi_1dc2_2;
            var_12 = phi_1dc2_3;
        }
        var_2 = (var_11) + (1);
        var_3 = ((var_2)) * (uint8((var_12)));
        var_4 = ((var_3)) + (((var_10)));
        if (255 - uint8(phi_1dea_3) != 0) {
            if (!(0 - uint8(phi_1e01_3))) {
                if (phi_1e01_4 > 7) {
                    var_5 = ((phi_1e2c_1)) - (7);
                } else {
                }
            }
        } else {
            var_6 = (1000) + (((var_4)));
        }
        var_7 = phi_1e47_1;
        var_8 = 1 + phi_1e47_2;
    }
    return (free_mem, var_7);
    // unresolved phi origins: phi_1d95_2, phi_1d9d_2, phi_1da4_1, phi_1da4_6
    // unresolved phi origins: phi_1dc2_1, phi_1dc2_2, phi_1dc2_3, phi_1dea_3
    // unresolved phi origins: phi_1e01_3, phi_1e01_4, phi_1e2c_1, phi_1e47_1
    // unresolved phi origins: phi_1e47_2
}

// internal function at 0x1e58
function internal_66(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
    }
    var_5 = 1;
    var_6 = 0;
    while (var_6 < param_1) {
        var_0 = ((var_6)) + (param_0);
        var_1 = internal_11(storage_11, var_0);
        var_7 = phi_1ec8_2;
        if (var_1 >= storage_11) {
            internal_5();
            var_7 = phi_1ed1_2;
        }
        var_2 = keccak256(11);
        var_8 = phi_1ed8_1;
        var_9 = storage[var_2 + phi_1ed8_5]; // slot not recovered
        if (var_7 >= param_1) {
            internal_5();
            var_8 = phi_1eef_1;
            var_9 = phi_1eef_3;
        }
        var_3 = (var_9) * (var_8);
        var_4 = internal_11(1000000007, var_3);
        var_5 = phi_1f1a_4;
        var_6 = 1 + phi_1f1a_2;
    }
    return (free_mem, var_5);
    // unresolved phi origins: phi_1ec8_2, phi_1ed1_2, phi_1ed8_1, phi_1ed8_5
    // unresolved phi origins: phi_1eef_1, phi_1eef_3, phi_1f1a_2, phi_1f1a_4
}

// internal function at 0x2a44
function internal_67(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    require(param_1 + calldataload(param_1) + 31 < param_0);
    require(param_1 + calldataload(param_1) + calldataload(param_1 + calldataload(param_1)) + 32 <= param_0);
    return (param_1 + calldataload(param_1) + 32, calldataload(param_1 + calldataload(param_1)), calldataload(32 + unknown));
}

// internal function at 0x2a77
function internal_68(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    return (calldataload(param_1), calldataload(unknown + 32), calldataload(unknown + 64));
}

// internal function at 0x30a2
function internal_69(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    return (unknown / unknown);
}

// internal function at 0x30b5
function internal_71(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!uint128(param_0)) {
        internal_12();
    }
    return (uint128(param_1) % uint128(param_0));
}

