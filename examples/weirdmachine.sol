// decompiled by cfg-decompiler (CFG structuring pilot)

// storage:
uint8 storage_0; // slot 0, offset 0
uint8 storage_0_28; // slot 0, offset 28
uint256 storage_1; // slot 1, offset 0
int128 storage_2; // slot 2, offset 0
uint256 storage_3; // slot 3, offset 0
uint256 storage_4; // slot 4, offset 0
address storage_5; // slot 5, offset 0
mapping(uint256 => uint128) storage_6; // slot 6, offset 0
mapping(uint256 => int64[]) storage_7; // slot 7, offset 0
mapping(address => mapping(uint256 => uint256)) storage_8; // slot 8, offset 0
mapping(uint256 => uint256) storage_9; // slot 9, offset 0
uint64[][] storage_10; // slot 10, offset 0
uint256[] storage_11; // slot 11, offset 0
uint256 storage; // inferred from use

function func_0839d762(uint256 arg_0) view // selector 0x0839d762 {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    (var_1, var_2) = internal_1(var_0);
    return (var_1, var_2);
}

function func_08433da8(uint256 arg_0) // selector 0x08433da8 {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    var_1 = internal_8(var_0);
    require(var_1 < 6, Panic(33));
    return var_1;
}

function func_16c50d39() view // selector 0x16c50d39 {
    require(!msg.value);
    return storage_3;
}

function func_172ae9f4(uint256 arg_0, uint256 arg_1) // selector 0x172ae9f4 {
    require(!msg.value);
    (var_0, var_1) = internal_14(msg.data.length, 4);
    (var_2, var_3, var_4) = internal_15(var_0, var_1);
    return (var_2, var_3, var_4);
}

function func_1b85e588() view // selector 0x1b85e588 {
    require(!msg.value);
    if (!storage_10) {
    } else {
        if (0 >= storage_10) {
            internal_5();
        }
        var_0 = keccak256(10);
    }
    return mem[mload(64)..mload(64) + 64]; // return data not recovered
}

function func_1f02796f(uint256[] arg_0) view // selector 0x1f02796f {
    require(!msg.value);
    (var_0, var_1) = internal_21(msg.data.length, 4);
    (var_2, var_3, var_4) = internal_23(var_0, var_1);
    while (phi_26b5_9 < mload(var_2)) {
    }
    return mem[mload(64)..mload(64) + phi_2ae_0 - mload(64)]; // return data not recovered
}

function func_2d3f1126(bytes arg_0) // selector 0x2d3f1126 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    internal_25(var_0, var_1);
    return;
}

function func_36961182(uint256 arg_0, uint256 arg_1, uint64 arg_2) // selector 0x36961182 {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_27(msg.data.length, 4);
    require(msg.sender == address(storage_5));
    require(var_0 <= 24);
    internal_28(10, 0);
    while (phi_10c6_4 < var_1) {
        storage_10 = 1 + storage_10;
        while (phi_10dc_5 < var_0) {
            var_3 = internal_4(phi_10e5_5, 17);
            var_4 = internal_4(phi_10f2_4, 31);
            var_5 = internal_2(phi_10fd_8, phi_10fd_9);
            var_6 = internal_11(97, phi_1107_8);
            var_7 = internal_31(phi_1111_7, var_2);
            if (phi_111b_4 >= storage_10) {
                internal_5();
            }
            var_8 = keccak256(10);
            var_9 = internal_32(phi_1130_5, phi_1130_4);
            storage[phi_115e_7] = 1 + storage[phi_115e_7];
            var_10 = keccak256(phi_115e_7);
            storage[storage[phi_115e_7] + var_10] = (uint64(mload(mload(64))) | storage[storage[phi_115e_7] + var_10] & ~0xffffffffffffffffffffffff | 0x10000000000000000 * uint32(mload(mload(64) + 32))) & ~0xff000000000000000000000000 | 0x1000000000000000000000000 * (mload(mload(64) + 64) != 0);
        }
    }
    return;
}

function func_420b6a3b(uint256 arg_0, uint256[] arg_1) // selector 0x420b6a3b {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_33(msg.data.length, 4);
    require(address(storage_6[var_0].m1) != 0);
    while (true) {
        if (phi_1238_8 < var_2) {
            if (phi_1241_8 >= var_2) {
                internal_5();
            }
            if (0 - calldataload(32 * phi_1253_12 + var_1) != 0) {
                if (phi_1269_9 <= 1000000) {
                    var_3 = internal_35(7, phi_127a_9);
                    if (!phi_1286_11) {
                        var_4 = internal_16(7, phi_12cc_9);
                    } else {
                        var_5 = internal_35(5, phi_128c_9);
                        if (!phi_1296_11) {
                            if (false) {
                                internal_12();
                            }
                            if ((5 == ~0) & (phi_2c23_13 == 0x8000000000000000000000000000000000000000000000000000000000000000) != 0) {
                                internal_7();
                            }
                            label_0x12bc:
                        } else {
                            var_6 = internal_35(3, phi_129c_9);
                            if (!phi_12a6_11) {
                                var_7 = internal_16(3, phi_12b1_9);
                                goto label_0x12bc;
                            } else {
                            }
                        }
                    }
                    var_8 = internal_19(phi_12d7_11, phi_12d7_7);
                    var_9 = internal_6(phi_12e3_5);
                    if (phi_12ef_7 >= ~499999) {
                        label_0x1320:
                        continue;
                    } else {
                        storage_6[var_0] = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_0];
                    }
                } else {
                }
            } else {
                goto label_0x1320;
            }
        }
        label_0x1328:
        storage_6[var_0].m2 = uint128(phi_1328_7) | ~0xffffffffffffffffffffffffffffffff & storage_6[var_0].m2;
        var_10 = internal_34(phi_1328_5, uint32(storage_6[var_0] / 0x1000000000000000000000000000000000000000000000000));
        storage_6[var_0] = uint32(phi_1367_11) * 256 ** 24 | storage_6[var_0] & ~(4294967295 * 256 ** 24);
        storage_6[var_0] = uint64(block.timestamp) * 0x100000000000000000000000000000000 | ~0xffffffffffffffff00000000000000000000000000000000 & storage_6[var_0];
        var_11 = internal_20(0, phi_1367_7);
        var_12 = internal_19(phi_13b5_8, storage_4);
        storage_4 = phi_13c5_11;
        return mem[mload(64)..mload(64) + 64]; // return data not recovered
    }
    goto label_0x1328;
}

function func_6824fbbc(uint256 arg_0, uint256 arg_1, uint8 arg_2) view // selector 0x6824fbbc {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_36(msg.data.length, 4);
    while (uint8(phi_13dd_8) < uint8(var_2)) {
        var_3 = internal_11(1000003, phi_13ec_6 << 3 | phi_13ec_6 >> 61 ^ uint16(phi_13ec_7));
        if (!(1 - (phi_140d_6 & 1))) {
        }
    }
    while (phi_1444_8 != 0) {
        var_4 = internal_37(1, phi_144b_8);
        var_5 = internal_6(phi_1455_5);
    }
    return mem[mload(64)..mload(64) + 64]; // return data not recovered
}

function func_6bd887a1(bytes arg_0) view // selector 0x6bd887a1 {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    if (0 - var_1 != 0) {
        if (0 >= var_1) {
            internal_5();
        }
        if (calldataload(var_0) >> 248 >= 48) {
            if (uint8(calldataload(var_0) >> 248) >= 65) {
                if (uint8(calldataload(var_0) >> 248) >= 97) {
                    if (uint8(calldataload(var_0) >> 248) >= 123) {
                    } else {
                    }
                } else {
                }
            } else {
            }
        } else {
        }
        var_2 = internal_11(2, var_1);
        if (!var_2) {
            var_3 = internal_4(phi_14f6_3, 10);
            var_4 = internal_2(var_3, 1);
        } else {
            var_5 = internal_4(phi_14f6_3, 10);
        }
        var_6 = internal_37(1, var_1);
        if (var_6 >= var_1) {
            internal_5();
        }
        var_7 = internal_38(3, calldataload(var_0 + var_6) >> 248);
        var_8 = internal_2(uint8(var_7), phi_152c_5);
    } else {
    }
    return mem[mload(64)..mload(64) + 32]; // return data not recovered
}

function func_77e33e0e(uint256 arg_0) // selector 0x77e33e0e {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    while (true) {
        if (phi_157b_4 < var_0) {
            while (phi_1586_6 < storage_10) {
                while (true) {
                    if (phi_1590_6 >= storage_10) {
                        internal_5();
                    }
                    var_1 = keccak256(10);
                    if (phi_15a3_7 < storage[var_1 + phi_15a3_9]) {
                        if (phi_15b6_6 >= storage_10) {
                            internal_5();
                        }
                        var_2 = keccak256(10);
                        if (phi_15c9_7 >= storage[var_2 + phi_15c9_10]) {
                            internal_5();
                        }
                        var_3 = keccak256(phi_15e2_9);
                        if (!phi_15e2_7) {
                        } else {
                            if (phi_15f4_6 >= storage_10) {
                                internal_5();
                            }
                            var_4 = keccak256(10);
                            var_5 = internal_37(1, phi_1606_7);
                            if (phi_161b_11 >= storage[phi_161b_10]) {
                                internal_5();
                            }
                            var_6 = keccak256(phi_162b_10);
                        }
                        if (!phi_1650_6) {
                        } else {
                            var_7 = internal_37(1, phi_165a_6);
                            if (phi_1666_12 >= storage_10) {
                                internal_5();
                            }
                            var_8 = keccak256(10);
                            if (phi_1676_7 >= storage[var_8 + phi_1676_12]) {
                                internal_5();
                            }
                            var_9 = keccak256(phi_168f_11);
                        }
                        var_10 = internal_31(phi_16b4_9, uint64(storage[phi_16b4_8]));
                        var_11 = internal_31(phi_16d4_13, phi_16d4_14);
                        var_12 = internal_39(3, phi_16de_13);
                        if (uint64(storage[phi_16e8_8]) != uint64(phi_16e8_12)) {
                            storage[phi_1700_8] = uint64(phi_1700_11) | ~18446744073709551615 & storage[phi_1700_8];
                            var_13 = internal_32(uint64(phi_1700_9), uint64(phi_1700_11));
                            var_14 = internal_40(phi_1729_12, signextend(3, storage[phi_1729_8] / 0x10000000000000000));
                            storage[phi_1745_13] = uint32(signextend(3, phi_1745_15)) * 256 ** 8 | ~(4294967295 * 256 ** 8) & storage[phi_1745_13];
                            var_15 = internal_6(phi_1745_2);
                        }
                        continue;
                    }
                }
            }
            if (phi_1792_5 != 0) {
                continue;
            } else {
            }
        }
        return mem[mload(64)..mload(64) + 32]; // return data not recovered
    }
    return mem[mload(64)..mload(64) + 32]; // return data not recovered
}

function func_7f322500(uint256 arg_0, (uint256,uint256,uint256,uint256)[] arg_1) // selector 0x7f322500 {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_41(msg.data.length, 4);
    require(address(storage_6[var_0].m1) != 0);
    while (phi_17eb_6 < var_2) {
        if (phi_17f4_6 >= var_2) {
            internal_5();
        }
        storage_7[var_0] = storage_7[var_0] + 1;
        var_3 = keccak256(__mapslot(var_0, 7));
        internal_42(phi_1806_10 * 128 + var_1, storage_7[var_0] + var_3);
        var_4 = internal_46(phi_183c_7 + 128, phi_183c_7 + 96);
        if (phi_184f_8 != 0) {
            var_5 = internal_47(phi_1856_7 + 96, phi_1856_7 + 64);
        }
        if (!phi_186e_8) {
            var_6 = internal_48(phi_18e3_7 + 32, phi_18e3_7);
            if (signextend(7, phi_18f4_9) < ~9999) {
                storage_6[var_0] = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_0];
            }
        } else {
            var_7 = internal_6(phi_1874_4);
            var_8 = internal_47(phi_187d_7 + 96, phi_187d_7 + 64);
            var_9 = internal_49(uint16(phi_1891_8), 3);
            var_10 = internal_50(phi_18a0_8, uint128(storage_6[var_0]));
            storage_6[var_0] = uint128(phi_18ba_11) * 256 ** 0 | ~(0xffffffffffffffffffffffffffffffff * 256 ** 0) & storage_6[var_0];
        }
    }
    var_11 = internal_34(var_2, uint32(storage_6[var_0] / 0x1000000000000000000000000000000000000000000000000));
    storage_6[var_0] = uint32(phi_193a_9) * 256 ** 24 | ~(4294967295 * 256 ** 24) & storage_6[var_0];
    return mem[mload(64)..mload(64) + 32]; // return data not recovered
}

function func_8a56a0aa(address[] arg_0, uint256 arg_1) view // selector 0x8a56a0aa {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_51(msg.data.length, 4);
    (var_3, var_4) = internal_52(var_0, var_1, var_2);
    return (var_3, address(var_4));
}

function func_8e76c332() view // selector 0x8e76c332 {
    require(!msg.value);
    return storage_1;
}

function func_92f859db(uint256 arg_0) view // selector 0x92f859db {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    return (uint128(uint128(storage_6[var_0])), uint64(uint64(storage_6[var_0] / 0x100000000000000000000000000000000)), uint32(uint32(storage_6[var_0] / 0x1000000000000000000000000000000000000000000000000)), uint8(storage_6[var_0] / 0x100000000000000000000000000000000000000000000000000000000) != 0, address(storage_6[var_0].m1), signextend(15, signextend(15, storage_6[var_0].m2)));
}

function func_9a06e70e(address arg_0, uint256 arg_1, bytes arg_2) // selector 0x9a06e70e {
    require(!msg.value);
    (var_0, var_1, var_2, var_3) = internal_54(msg.data.length, 4);
    (var_4, var_5, var_6) = internal_57(var_0, var_1, var_2, var_3);
    return (var_4, uint64(var_5), var_6 != 0);
}

function func_a42c718d(bool arg_0, uint256 arg_1) view // selector 0xa42c718d {
    require(!msg.value);
    (var_0, var_1) = internal_14(msg.data.length, 4);
    while (true) {
        if (1 != phi_1c3a_6) {
        }
        if (phi_1c4c_7 != 0) {
        }
        if (phi_1c57_7 != 0) {
        }
        if (phi_1c62_7 != 0) {
            var_2 = internal_35(2, phi_1c68_6);
            if (0 - phi_1c72_7 != 0) {
                if (phi_1c8a_6 <= 0) {
                    var_3 = internal_18(phi_1ca8_6, 3);
                    var_4 = internal_20(1, phi_1cb5_8);
                    if (phi_1cbf_7 >= ~999999) {
                        label_0x1ccd:
                        if (phi_1ccd_6 > phi_1ccd_4) {
                        }
                        var_5 = internal_6(phi_1cd9_3);
                        var_6 = internal_11(64, phi_1ce3_8);
                        if (phi_1cf2_7 == 0) {
                            var_7 = internal_35(7, phi_1cfa_6);
                        }
                        if (phi_1d07_7 != 0) {
                            var_8 = internal_16(7, phi_1d0d_6);
                        }
                        continue;
                    }
                } else {
                    var_9 = internal_18(phi_1c93_6, 3);
                    if ((1 < 0) & (phi_2b9b_8 + 1 >= phi_2b9b_8) | (phi_2b9b_8 + 1 < phi_2b9b_8) & (1 >= 0) != 0) {
                        internal_7();
                    }
                    label_0x1c83:
                    goto label_0x1ccd;
                }
            } else {
                var_10 = internal_16(2, phi_1c79_6);
                goto label_0x1c83;
            }
        }
    }
    return mem[mload(64)..mload(64) + 96]; // return data not recovered
}

function func_b1c9fe6e() view // selector 0xb1c9fe6e {
    require(!msg.value);
    require(uint8(storage_0) < 6, Panic(33));
    return uint8(storage_0);
}

function func_b5d4d73c(bytes arg_0) view // selector 0xb5d4d73c {
    require(!msg.value);
    (var_0, var_1) = internal_24(msg.data.length, 4);
    (var_2, var_3) = internal_64(var_0, var_1);
    return mem[mload(64)..mload(64) + mload(64) + (mload(var_2) + 31 & ~31) + 96 - mload(64)]; // return data not recovered
}

function func_c513bb71(address arg_0, uint256 arg_1) view // selector 0xc513bb71 {
    require(!msg.value);
    (var_0, var_1) = internal_65(msg.data.length, 4);
    return storage_8[var_0][var_1];
}

function func_c8f7a817() view // selector 0xc8f7a817 {
    require(!msg.value);
    return storage_4;
}

function func_cd78a011(uint256 arg_0, uint256 arg_1) view // selector 0xcd78a011 {
    require(!msg.value);
    (var_0, var_1) = internal_14(msg.data.length, 4);
    (var_2, var_3) = internal_66(var_0, var_1);
    while (phi_2a13_8 < mload(var_2)) {
    }
    return mem[mload(64)..mload(64) + phi_2ae_0 - mload(64)]; // return data not recovered
}

function func_d1b34a04(bytes arg_0, uint256 arg_1) // selector 0xd1b34a04 {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_67(msg.data.length, 4);
    require(128 >= mload(mload(64)));
    var_3 = keccak256(mload(64) + 32 + mload(mload(64)));
    while (true) {
        if (phi_1f92_6 < var_2) {
            var_4 = internal_2(mload(mload(64)), 32);
            if (phi_1fa9_8 > 18446744073709551615) {
                internal_3();
            }
            if (phi_1fc0_8 != 0) {
            }
            while (phi_1fef_8 < mload(mload(64))) {
                var_5 = internal_2(phi_1ff9_8, phi_1ff9_6);
                if (phi_2002_8 >= mload(mload(64))) {
                    internal_5();
                }
                if (phi_2014_8 >= mload(mload(64))) {
                    internal_5();
                }
            }
            var_6 = keccak256(mload(64) + 32 + mload(mload(64)));
            var_7 = internal_11(251, var_6);
            if (0 - phi_2075_9 != 0) {
                continue;
            } else {
            }
        }
        label_0x208c:
        var_8 = internal_6(storage_9[phi_208c_4]);
        storage[phi_20a6_7] = phi_20a6_9;
        if (var_2 > 3) {
            log(topics: [0x5747456c5cb88b115fec1185e459d3da98f6ac63853e129b5ca40cc9bb6258ea, phi_20b5_4], data: [var_2, msg.sender]); // event not recovered
        }
        return mem[mload(64)..mload(64) + 32]; // return data not recovered
    }
    goto label_0x208c;
}

function func_d28689ea(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0xd28689ea {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_68(msg.data.length, 4);
    var_3 = internal_2(var_2, var_1);
    if (var_3 > storage_7[var_0]) {
    }
    while (phi_2127_11 < phi_2127_8) {
        if (phi_2130_11 >= storage_7[var_0]) {
            internal_5();
        }
        var_4 = keccak256(__mapslot(var_0, 7));
        var_5 = internal_19(signextend(7, storage[var_4 + phi_2141_13]), phi_2141_9);
        if (phi_2159_11 >= storage_7[var_0]) {
            internal_5();
        }
        var_6 = keccak256(__mapslot(var_0, 7));
        if (uint16(storage[var_6 + phi_216e_14] / 0x1000000000000000000000000) > phi_216e_12) {
            if (phi_218b_11 >= storage_7[var_0]) {
                internal_5();
            }
            var_7 = keccak256(__mapslot(var_0, 7));
        }
        if (phi_21b5_11 >= storage_7[var_0]) {
            internal_5();
        }
        var_8 = keccak256(__mapslot(var_0, 7));
        if (uint8(storage[var_8 + phi_21c7_13] / 0x10000000000000000000000000000) != 0) {
            var_9 = internal_6(phi_21e2_6);
        }
        var_10 = internal_6(phi_21ef_10);
    }
    if (!phi_2204_10) {
    } else {
        var_11 = internal_16(phi_220c_10, phi_220c_9);
    }
    return mem[mload(64)..mload(64) + 96]; // return data not recovered
}

function func_d408cce2() view // selector 0xd408cce2 {
    require(!msg.value);
    return address(storage_5);
}

function func_d75aec4e(uint256 arg_0) view // selector 0xd75aec4e {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    return storage_9[var_0];
}

function func_d75fd882(uint256 arg_0) view // selector 0xd75fd882 {
    require(!msg.value);
    var_0 = internal_0(msg.data.length, 4);
    require(var_0 >= 0);
    if (0 - var_0 != 0) {
        var_1 = internal_2(var_0, 1);
        var_2 = internal_69(2, var_1);
        while (phi_227f_4 < phi_227f_2) {
            var_3 = internal_69(phi_2288_4, var_0);
            var_4 = internal_2(phi_2296_6, phi_2296_2);
            var_5 = internal_69(2, phi_22a0_6);
        }
    } else {
    }
    return mem[mload(64)..mload(64) + 32]; // return data not recovered
}

function func_da36d3db() view // selector 0xda36d3db {
    require(!msg.value);
    return storage_2;
}

function func_de98356b(uint128 arg_0, int128 arg_1) // selector 0xde98356b {
    require(!msg.value);
    (var_0, var_1) = internal_70(msg.data.length, 4);
    var_2 = internal_6(storage_2);
    storage_2 = var_2;
    storage_6[var_2] = ~0xffffffff000000000000000000000000000000000000000000000000 & (uint64(block.timestamp) * 0x100000000000000000000000000000000 | storage_6[var_2] & ~0xffffffffffffffffffffffffffffffffffffffffffffffff | uint128(var_0));
    var_3 = internal_71(13, var_0);
    storage_6[var_2] = 0x100000000000000000000000000000000000000000000000000000000 * !uint128(var_3) | ~0xff00000000000000000000000000000000000000000000000000000000 & storage_6[var_2];
    storage_6[var_2].m1 = storage_6[var_2].m1 & ~0xffffffffffffffffffffffffffffffffffffffff | msg.sender;
    storage_6[var_2].m2 = uint128(var_1) | ~0xffffffffffffffffffffffffffffffff & storage_6[var_2].m2;
    var_4 = internal_11(1000, uint128(var_0));
    storage_8[msg.sender][var_2] = var_4;
    log(topics: [0x65afcafe996817e1d734498dd941e92e4af4070b75c75e867eed4762af1d7d35, var_2], data: [msg.sender, uint128(var_0)]); // event not recovered
    return var_2;
}

function func_ee645fab(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0xee645fab {
    require(!msg.value);
    (var_0, var_1, var_2) = internal_68(msg.data.length, 4);
    require(0 - var_1 != 0);
    var_3 = internal_16(var_1, var_0);
    var_4 = internal_35(var_1, var_0);
    if (var_4 != 0) {
    }
    if (phi_2445_7 != 0) {
        var_5 = internal_20(1, var_3);
    }
    var_6 = internal_18(phi_2458_6, 1000);
    var_7 = internal_19(var_2, phi_2465_8);
    if (phi_246f_7 < 0) {
        var_8 = internal_35(3, phi_247a_6);
        var_9 = internal_16(3, phi_2484_6);
        var_10 = internal_63(phi_248f_8);
        var_11 = internal_19(phi_2498_7, phi_2498_8);
    }
    return mem[mload(64)..mload(64) + 96]; // return data not recovered
}

// internal function at 0x259c
function internal_0(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    return (calldataload(in2));
}

// internal function at 0x2562
function internal_2(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_1 <= param_0 + param_1, Panic(17));
    return (param_0 + param_1);
}

// internal function at 0x2ae8
function internal_3() internal {
    revert(Panic(65));
}

// internal function at 0x2afc
function internal_4(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require((param_0 == param_0 * param_1 / param_1) | !param_1 != 0, Panic(17));
    return (param_0 * param_1);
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
    return (1 + in1);
}

// internal function at 0x7b1
function internal_1(uint256 param_0) internal returns (uint256, uint256) {
    if (param_0 >= 2) {
        var_0 = internal_2(param_0, 1);
        if (var_0 > 18446744073709551615) {
            internal_3();
        }
        if (var_0 != 0) {
        }
        while (true) {
            var_1 = internal_4(phi_818_3, phi_818_3);
            if (phi_823_5 <= param_0) {
                if (phi_829_3 >= mload(mload(64))) {
                    internal_5();
                }
                if (!mload(32 + 32 * phi_83a_5 + mload(64))) {
                    var_2 = internal_4(phi_847_3, phi_847_3);
                    while (phi_854_4 <= param_0) {
                        if (phi_85c_4 >= mload(mload(64))) {
                            internal_5();
                        }
                        var_3 = internal_2(phi_86f_3, phi_86f_4);
                    }
                }
                var_4 = internal_6(phi_892_3);
                continue;
            }
        }
        while (phi_8a8_3 <= param_0) {
            if (phi_8b0_3 >= mload(mload(64))) {
                internal_5();
            }
            if (!mload(32 + 32 * phi_8c1_5 + mload(64))) {
                var_5 = internal_6(phi_8ce_0);
                var_6 = internal_2(phi_8d7_3, phi_8d7_1);
            }
            var_7 = internal_6(phi_8e8_3);
        }
        return (phi_8fa_0, phi_8fa_1);
    } else {
        return (0, 0);
    }
}

// internal function at 0x2b27
function internal_9(uint256 param_0) internal returns (uint256) {
    return (96 + in1);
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
    return (in2 % in3);
}

// internal function at 0x25c7
function internal_13(uint256 param_0, uint256 param_1) internal {
    require(param_1 < 6, Panic(33));
    return;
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
                        internal_13(4 + mload(64), uint8(storage_0));
                        internal_13(4 + mload(64) + 32, 0);
                        revert();
                    } else {
                        var_0 = internal_11(2, param_0);
                        if (!var_0) {
                            label_0x9a8:
                        } else {
                            label_0x96f:
                        }
                        label_0xa68:
                        if (phi_a68_2 > 5) {
                            internal_10();
                        }
                        storage_0 = phi_a68_2 | ~255 & storage_0;
                        var_1 = internal_11(9, param_0 >> 8);
                        var_2 = internal_2(var_1, 1);
                        var_3 = internal_2(var_2, storage_1);
                        storage_1 = var_3;
                        if (phi_a68_2 > 5) {
                            internal_10();
                        }
                        if (uint8(storage_0) > 5) {
                            internal_10();
                        }
                        log(topics: [0xdb4a55748bd1f32f4c289b642c0cb4033124601584851d067bafd57d74b65259, uint8(storage_0), phi_a68_2, msg.sender], data: [storage_1]); // event not recovered
                        return (phi_a68_2);
                    }
                } else {
                    var_4 = internal_11(11, param_0);
                    if (10 == var_4) {
                    } else {
                        goto label_0x96f;
                    }
                    goto label_0xa68;
                }
            } else {
                var_5 = internal_11(7, param_0);
                if (var_5 < 2) {
                    label_0x96c:
                } else {
                }
                goto label_0x96f;
            }
        } else {
            var_6 = internal_11(5, param_0);
            if (4 == var_6) {
                goto label_0x9a8;
            } else {
                goto label_0x96f;
            }
            goto label_0xa68;
        }
    } else {
        var_7 = internal_11(3, param_0);
        if (!var_7) {
            goto label_0x96c;
        } else {
        }
        goto label_0x96f;
    }
}

// internal function at 0x25f5
function internal_14(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    return (calldataload(param_1), calldataload(in2 + 32));
}

// internal function at 0x2c15
function internal_16(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    if ((param_0 == ~0) & (param_1 == 0x8000000000000000000000000000000000000000000000000000000000000000) != 0) {
        internal_7();
    }
    return (sdiv(in2, in3));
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
    while (true) {
        if (phi_b33_4 >= param_1) {
        } else {
            while (true) {
                if (phi_b3d_5 >= storage_10) {
                    label_0xd48:
                    var_0 = internal_16(2, param_0);
                    if (phi_d54_2 > phi_d54_5) {
                        return (phi_d65_0, phi_d65_1, phi_d65_2);
                    } else {
                        continue;
                    }
                } else {
                    if (phi_b46_5 >= storage_10) {
                        internal_5();
                    }
                    var_1 = keccak256(10);
                    while (true) {
                        if (phi_b66_7 >= phi_b66_6) {
                            label_0xcd2:
                            if (phi_cd2_5 > 0) {
                                if (phi_cdd_5 >= storage_10) {
                                    internal_5();
                                }
                                var_2 = keccak256(10);
                                if (0 >= storage[var_2 + phi_cf2_9]) {
                                    internal_5();
                                }
                                var_3 = keccak256(phi_d0b_8);
                                var_4 = internal_17(53, uint64(storage[var_3]));
                            }
                            if (!phi_d34_7) {
                                continue;
                            } else {
                                goto label_0xd48;
                            }
                        } else {
                            if (phi_b6f_5 >= storage_10) {
                                internal_5();
                            }
                            var_5 = keccak256(10);
                            if (phi_b82_7 >= storage[var_5 + phi_b82_10]) {
                                internal_5();
                            }
                            var_6 = keccak256(phi_b9b_9);
                            if (uint8(storage[var_6 + phi_b9b_10] / 0x1000000000000000000000000) != 0) {
                            }
                            if (!phi_bbf_9) {
                                var_7 = internal_4(phi_bca_7, phi_bca_7);
                                var_8 = internal_2(phi_bd5_4, 1);
                                var_9 = internal_18(phi_be0_11, signextend(3, storage[phi_be0_8] / 0x10000000000000000));
                                var_10 = internal_18(uint64(storage[phi_bf6_8]), 3);
                                var_11 = internal_19(phi_c0c_11, phi_c0c_12);
                                var_12 = internal_20(phi_c16_10, phi_c16_11);
                                storage[phi_c20_8] = 0x1000000000000000000000000 | ~0xff000000000000000000000000 & storage[phi_c20_8];
                                if (phi_c20_10 > phi_c20_2) {
                                }
                                if (phi_c45_9 < param_0) {
                                    var_13 = internal_17(89, uint64(storage[phi_c9a_8]));
                                    if (0 - uint64(phi_cb1_10) != 0) {
                                        label_0xcca:
                                        continue;
                                    } else {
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
        return (phi_d65_0, phi_d65_1, phi_d65_2);
    }
    log(topics: [0x7a98e68b83e2304a88a5e88da2cb94e0c5df69fe89365bddfa6c40fa01a99ca0, phi_c7f_11, phi_c7f_10], data: mem[mload(64)..]); // event not recovered
    return (phi_d65_0, phi_d65_1, phi_d65_2);
}

// internal function at 0x2615
function internal_22(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_1 + 31 < param_0);
    require(param_1 + (calldataload(param_1) << 5) + 32 <= param_0);
    return (param_1 + 32, calldataload(param_1));
}

// internal function at 0x265c
function internal_21(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 32);
    (var_0, var_1) = internal_22(param_0, param_1 + calldataload(param_1));
    return (var_0, var_1);
}

// internal function at 0xda1
function internal_23(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
        label_0xddb:
        if (phi_ddb_4 + ~0 != 0) {
            goto label_0xddb;
        }
    }
    while (phi_e20_3 < param_1) {
        if (phi_e29_3 >= param_1) {
            internal_5();
        }
        if (phi_e3d_3 >= uint128(storage_6[calldataload(32 * phi_e3d_8 + param_0)])) {
            internal_5();
        }
        if (phi_ee0_3 >= mload(mload(64))) {
            internal_5();
        }
        var_0 = internal_19(signextend(15, mload(160 + mload(32 + 32 * phi_efd_5 + mload(64)))), phi_efd_1);
        if (phi_f17_3 >= mload(mload(64))) {
            internal_5();
        }
        if (mload(96 + mload(32 + 32 * phi_f2b_5 + mload(64))) != 0) {
            var_1 = internal_6(phi_f3d_2);
        }
    }
    return (mload(64), phi_f52_1, phi_f52_2);
}

// internal function at 0x2782
function internal_24(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 32);
    require(param_1 + calldataload(param_1) + 31 < param_0);
    require(param_1 + calldataload(param_1) + calldataload(param_1 + calldataload(param_1)) + 32 <= param_0);
    return (param_1 + calldataload(param_1) + 32, calldataload(param_1 + calldataload(param_1)));
}

// internal function at 0x2c41
function internal_26(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    require(param_3 < 6, Panic(33));
    return (33 + param_4 + param_1);
}

// internal function at 0xf5a
function internal_25(uint256 param_0, uint256 param_1) internal {
    require(msg.sender == address(storage_5));
    require(param_1 <= 64);
    if (uint8(storage_0) > 5) {
        internal_10();
    }
    if (uint8(storage_0) - 5 != 0) {
        var_0 = internal_26(param_0, param_1, storage_1, uint8(storage_0), 32 + mload(64));
        var_1 = keccak256(32 + mload(64) + ~31 + var_0 - mload(64));
        storage_3 = var_1;
        storage_0 = 5 | ~255 & storage_0;
        log(topics: [0x5747456c5cb88b115fec1185e459d3da98f6ac63853e129b5ca40cc9bb6258ea, var_1], data: [param_1, msg.sender]); // event not recovered
        return;
    } else {
        internal_13(4 + mload(64), uint8(storage_0));
        internal_13(4 + mload(64) + 32, 5);
        revert();
    }
}

// internal function at 0x27c8
function internal_27(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    require(calldataload(param_1 + 64) == uint64(calldataload(param_1 + 64)));
    return (calldataload(param_1), calldataload(param_1 + 32), calldataload(param_1 + 64));
}

// internal function at 0x24ec
function internal_30(uint256 param_0, uint256 param_1) internal {
    storage[param_1] = 0;
    var_0 = keccak256(param_0);
    while (var_0 + storage[param_1] > phi_2503_2) {
        storage[phi_250c_2] = ~0xffffffffffffffffffffffffff & storage[phi_250c_2];
    }
    return;
}

// internal function at 0x24cc
function internal_29(uint256 param_0, uint256 param_1) internal returns (uint256) {
    while (param_1 > phi_24cc_0) {
        internal_30(phi_24d5_0, 0);
    }
    return (in3);
}

// internal function at 0x24ae
function internal_28(uint256 param_0, uint256 param_1) internal {
    storage[param_1] = 0;
    var_0 = keccak256(param_0);
    var_1 = internal_29(var_0 + storage[param_1], var_0);
    return;
}

// internal function at 0x2c7f
function internal_31(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (uint64(param_0) + uint64(param_1));
}

// internal function at 0x2c9e
function internal_32(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(!((signextend(3, param_1) - signextend(3, param_0) > 2147483647) | (signextend(3, param_1) - signextend(3, param_0) < ~2147483647)), Panic(17));
    return (signextend(3, param_1) - signextend(3, param_0));
}

// internal function at 0x27f3
function internal_33(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    (var_0, var_1) = internal_22(param_0, param_1 + calldataload(param_1 + 32));
    return (calldataload(param_1), var_0, var_1);
}

// internal function at 0x2cd8
function internal_34(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(uint32(param_0) + uint32(param_1) <= 4294967295, Panic(17));
    return (uint32(param_0) + uint32(param_1));
}

// internal function at 0x2cc5
function internal_35(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    return (smod(in2, in3));
}

// internal function at 0x283a
function internal_36(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    require(calldataload(param_1 + 64) == uint8(calldataload(param_1 + 64)));
    return (calldataload(param_1), calldataload(param_1 + 32), calldataload(param_1 + 64));
}

// internal function at 0x2cf4
function internal_37(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_1 - param_0 <= param_1, Panic(17));
    return (param_1 - param_0);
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

// internal function at 0x2d55
function internal_40(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(!((signextend(3, param_0) + signextend(3, param_1) < ~2147483647) | (signextend(3, param_0) + signextend(3, param_1) > 2147483647)), Panic(17));
    return (signextend(3, param_0) + signextend(3, param_1));
}

// internal function at 0x286a
function internal_41(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    require(param_0 > param_1 + calldataload(param_1 + 32) + 31);
    require(param_1 + calldataload(param_1 + 32) + (calldataload(param_1 + calldataload(param_1 + 32)) << 7) + 32 <= param_0);
    return (calldataload(param_1), 32 + param_1 + calldataload(param_1 + 32), calldataload(param_1 + calldataload(param_1 + 32)));
}

// internal function at 0x2d7c
function internal_43(uint256 param_0) internal {
    require(param_0 == signextend(7, param_0));
    return;
}

// internal function at 0x2d8a
function internal_44(uint256 param_0) internal {
    require(param_0 == uint16(param_0));
    return;
}

// internal function at 0x2da6
function internal_45(uint256 param_0) internal returns (uint256) {
    require(calldataload(param_0) == calldataload(param_0) != 0);
    return (calldataload(param_0));
}

// internal function at 0x2db2
function internal_42(uint256 param_0, uint256 param_1) internal {
    internal_43(calldataload(param_0));
    storage[param_1] = uint64(calldataload(param_0)) | storage[param_1] & ~18446744073709551615;
    require(calldataload(param_0 + 32) == uint32(calldataload(param_0 + 32)));
    storage[param_1] = storage[param_1] & ~0xffffffffffffffffffffffff | uint64(calldataload(param_0)) | calldataload(param_0 + 32) << 64 & 0xffffffff0000000000000000;
    internal_44(calldataload(param_0 + 64));
    storage[param_1] = calldataload(param_0 + 64) << 96 & 0xffff000000000000000000000000 | ~0xffff000000000000000000000000 & storage[param_1];
    var_0 = internal_45(param_0 + 96);
    storage[param_1] = (var_0 != 0) << 112 & 0xff0000000000000000000000000000 | ~0xff0000000000000000000000000000 & storage[param_1];
    return;
}

// internal function at 0x2e7b
function internal_46(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(calldataload(param_1) == calldataload(param_1) != 0);
    return (calldataload(param_1));
}

// internal function at 0x2e96
function internal_47(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(calldataload(param_1) == uint16(calldataload(param_1)));
    return (calldataload(param_1));
}

// internal function at 0x2ef2
function internal_48(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(calldataload(param_1) == signextend(7, calldataload(param_1)));
    return (calldataload(param_1));
}

// internal function at 0x2eb1
function internal_49(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(uint128(param_0) * uint128(param_1) == uint128(uint128(param_0) * uint128(param_1)), Panic(17));
    return (uint128(uint128(param_0) * uint128(param_1)));
}

// internal function at 0x2ed3
function internal_50(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(uint128(param_0) + uint128(param_1) <= 0xffffffffffffffffffffffffffffffff, Panic(17));
    return (uint128(param_0) + uint128(param_1));
}

// internal function at 0x28e2
function internal_51(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    (var_0, var_1) = internal_22(param_0, param_1 + calldataload(param_1));
    return (var_0, var_1, calldataload(32 + in2));
}

// internal function at 0x2f0d
function internal_53(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 - param_1 >= 32);
    require(calldataload(param_1) == address(calldataload(param_1)));
    return (calldataload(param_1));
}

// internal function at 0x1960
function internal_52(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256, uint256) {
    while (phi_1964_2 < param_1) {
        if (phi_196d_2 >= param_1) {
            internal_5();
        }
        var_0 = internal_53(32 * phi_1982_8 + param_0 + 32, 32 * phi_1982_8 + param_0);
        var_1 = internal_2(storage_8[address(phi_1997_6)][param_2], phi_1997_0);
        if (address(phi_19c9_1) != 0) {
        }
        if (phi_1a02_4 != 0) {
            if (phi_1a08_2 >= param_1) {
                internal_5();
            }
            var_2 = internal_53(32 * phi_1a19_6 + param_0 + 32, 32 * phi_1a19_6 + param_0);
        }
    }
    return (phi_1a3a_0, phi_1a3a_1);
}

// internal function at 0x2929
function internal_55(uint256 param_0) internal returns (uint256) {
    require(calldataload(param_0) == address(calldataload(param_0)));
    return (calldataload(param_0));
}

// internal function at 0x2745
function internal_56(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_1 + 31 < param_0);
    require(param_1 + calldataload(param_1) + 32 <= param_0);
    return (param_1 + 32, calldataload(param_1));
}

// internal function at 0x293f
function internal_54(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    var_0 = internal_55(param_1);
    (var_1, var_2) = internal_56(param_0, param_1 + calldataload(param_1 + 64));
    return (var_0, calldataload(param_1 + 32), var_1, var_2);
}

// internal function at 0x2f26
function internal_58(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    return ((~31 & in5 + 31) + in4 + 96);
}

// internal function at 0x2f5b
function internal_59(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    require(mload(param_1 + 32) == uint64(mload(param_1 + 32)));
    return (mload(param_1), mload(param_1 + 32));
}

// internal function at 0x2f7e
function internal_60() internal returns (uint256) {
    if (returndatasize() > 3) {
    }
    return (phi_2f94_0);
}

// internal function at 0x3063
function internal_61(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(!((signextend(15, param_0) + signextend(15, param_1) < ~0x7fffffffffffffffffffffffffffffff) | (signextend(15, param_0) + signextend(15, param_1) > 0x7fffffffffffffffffffffffffffffff)), Panic(17));
    return (signextend(15, param_0) + signextend(15, param_1));
}

// internal function at 0x2fcf
function internal_62() internal returns (uint256) {
    if (returndatasize() >= 68) {
        if (!((mload(mload(64)) > 18446744073709551615) | (mload(mload(64)) + 36 > returndatasize()))) {
            if (mload(mload(64) + mload(mload(64))) <= 18446744073709551615) {
                if (32 + mload(mload(64) + mload(mload(64))) + mload(64) + mload(mload(64)) <= ~3 + mload(64) + returndatasize()) {
                    return (mload(64) + mload(mload(64)));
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
    return (0 - in1);
}

// internal function at 0x1a43
function internal_57(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256, uint256, uint256) {
    require(address(storage_6[param_1].m1) != 0);
    var_0 = internal_58(param_1, param_2, param_3, 4 + mload(64));
    var_1 = address(param_0).call(mload(64), var_0 - mload(64));
    if (var_1 != 0) {
        (var_2, var_3) = internal_59(mload(64) + returndatasize(), mload(64));
    }
    if (true) {
        var_4 = internal_16(1000, phi_1aeb_4);
        var_5 = internal_61(phi_1bb7_6, signextend(15, storage[phi_1bb7_3].m2));
        storage[phi_1bcd_7] = storage[phi_1bcd_7] & ~(256 ** 0 * 0xffffffffffffffffffffffffffffffff) | 256 ** 0 * uint128(phi_1bcd_9);
        var_6 = internal_2(uint64(phi_1bcd_5), storage_8[msg.sender][param_1]);
        storage_8[msg.sender][param_1] = phi_1c22_9;
    } else {
        var_7 = internal_60();
        if (147028384 - var_7 != 0) {
            label_0x1b34:
            if (!returndatasize()) {
            } else {
            }
            if (mload(phi_1b62_6) > 0) {
                if (0 >= mload(phi_1b62_6)) {
                    internal_5();
                }
                var_8 = internal_63(mload(32 + phi_1b62_6) >> 248);
            } else {
            }
        } else {
            var_9 = internal_62();
            if (var_9 != 0) {
                storage[var_3] = 0x100000000000000000000000000000000000000000000000000000000 | ~0xff00000000000000000000000000000000000000000000000000000000 & storage[var_3];
            } else {
                goto label_0x1b34;
            }
        }
    }
    return (phi_1c2a_2, phi_1c2a_3, 0);
}

// internal function at 0x1d2a
function internal_64(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
    }
    while (phi_1d74_2 < param_1) {
        var_0 = internal_37(1, param_1);
        var_1 = internal_37(phi_1d8b_6, phi_1d8b_7);
        if (phi_1d95_6 >= param_1) {
            internal_5();
        }
        if (phi_1da4_2 >= mload(mload(64))) {
            internal_5();
        }
        var_2 = internal_2(phi_1dc9_2, 1);
        var_3 = internal_4(phi_1dea_4, uint8(phi_1dea_3));
        var_4 = internal_2(phi_1df7_4, phi_1df7_1);
        if (255 - uint8(phi_1e01_3) != 0) {
            if (!(0 - uint8(phi_1e21_3))) {
                if (phi_1e2c_1 > 7) {
                    var_5 = internal_37(7, phi_1e39_1);
                } else {
                }
            }
        } else {
            var_6 = internal_2(1000, phi_1e0f_1);
        }
    }
    return (mload(64), phi_1e50_1);
}

// internal function at 0x29d0
function internal_65(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    var_0 = internal_55(param_1);
    return (var_0, calldataload(32 + in2));
}

// internal function at 0x1e58
function internal_66(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    if (param_1 > 18446744073709551615) {
        internal_3();
    }
    if (param_1 != 0) {
    }
    while (phi_1ea5_2 < param_1) {
        var_0 = internal_2(phi_1eae_2, param_0);
        var_1 = internal_11(storage_11, phi_1ebe_6);
        if (phi_1ec8_5 >= storage_11) {
            internal_5();
        }
        var_2 = keccak256(11);
        if (phi_1ed8_2 >= mload(mload(64))) {
            internal_5();
        }
        var_3 = internal_4(phi_1ef6_3, phi_1ef6_1);
        var_4 = internal_11(1000000007, phi_1f10_5);
    }
    return (mload(64), phi_1e50_1);
}

// internal function at 0x2a44
function internal_67(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 64);
    require(param_1 + calldataload(param_1) + 31 < param_0);
    require(param_1 + calldataload(param_1) + calldataload(param_1 + calldataload(param_1)) + 32 <= param_0);
    return (param_1 + calldataload(param_1) + 32, calldataload(param_1 + calldataload(param_1)), calldataload(32 + in2));
}

// internal function at 0x2a77
function internal_68(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256) {
    require(param_0 - param_1 >= 96);
    return (calldataload(param_1), calldataload(in2 + 32), calldataload(in2 + 64));
}

// internal function at 0x30a2
function internal_69(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!param_0) {
        internal_12();
    }
    return (in2 / in3);
}

// internal function at 0x2aa0
function internal_70(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(param_0 - param_1 >= 64);
    require(calldataload(param_1) == uint128(calldataload(param_1)));
    require(calldataload(param_1 + 32) == signextend(15, calldataload(param_1 + 32)));
    return (calldataload(param_1), calldataload(param_1 + 32));
}

// internal function at 0x30b5
function internal_71(uint256 param_0, uint256 param_1) internal returns (uint256) {
    if (!uint128(param_0)) {
        internal_12();
    }
    return (uint128(param_1) % uint128(param_0));
}

