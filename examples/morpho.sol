// decompiled by cfg-decompiler (CFG structuring pilot)

// constants:
bytes32 constant AUTHORIZATION_TYPEHASH = keccak256("Authorization(address authorizer,address authorized,bool isAuthorized,uint256 nonce,uint256 deadline)"); // 0x81d0284fb0e2cde18d0553b06189d6f7613c96a01bb5b5e7828eade6a0dcac91
bytes32 constant const_ec6ac4ec = 0xec6ac4ec6469375712b671d38548b711c7a4a17b4db99be41e0eb9f28cafdd2d;

// storage:
address storage_owner; // slot 0, offset 0
address storage_feeRecipient; // slot 1, offset 0
struct struct_2 {
    uint256 m0;
    uint128 m1_0;
    uint128 m1_16;
}
mapping(bytes32 => mapping(address => struct_2)) storage_2; // slot 2, offset 0
struct struct_3 {
    uint128 m0_0;
    uint128 m0_16;
    uint128 m1_0;
    uint128 m1_16;
    uint128 m2_0;
    uint128 m2_16;
}
mapping(bytes32 => struct_3) storage_3; // slot 3, offset 0
mapping(address => bool) storage_isIrmEnabled; // slot 4, offset 0
mapping(uint256 => bool) storage_isLltvEnabled; // slot 5, offset 0
mapping(address => mapping(address => bool)) storage_isAuthorized; // slot 6, offset 0
mapping(address => uint256) storage_nonce; // slot 7, offset 0
struct struct_8 {
    address m0;
    address m1;
    address m2;
    address m3;
    uint256 m4;
}
mapping(bytes32 => struct_8) storage_8; // slot 8, offset 0
uint256 storage; // inferred from use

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
    var_0 = arg_0;
    require(msg.sender == address(storage_owner));
    require(address(var_0) != address(storage_owner));
    storage_owner = storage_owner | address(var_0);
    emit SetOwner(indexed: address(var_0));
    return;
}

function accrueInterest((address,address,address,address,uint256) arg_0) // selector 0x151c1ade {
    var_1 = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4));
    require(storage_3[var_1].m2_0 != 0);
    var_2 = (block.timestamp) - (storage_3[var_1].m2_0);
    if (!var_2) {
        return;
    } else {
        var_22 = 64;
        if (address(arg_0.3) != 0) {
            var_3 = (free_mem + 4) + 352;
            var_4 = address(arg_0.3).call.borrowRate(...); // args not recovered
            require(var_4 != 0);
            var_23 = 0;
            if (var_4 != 0) {
                var_24 = 32;
                if (32 > returndatasize()) {
                    var_24 = returndatasize();
                }
                require(var_24 >= 32);
                var_23 = abi.decode(returndata, (uint256));
                label_0x345f:
                var_5 = (var_23) * (var_2);
            } else {
                goto label_0x345f;
            }
            var_6 = ((var_5)) * ((var_5));
            var_7 = ((var_6) / 2e18) * ((phi_34b0_23));
            var_8 = ((phi_34c7_21)) + ((phi_34c7_26 / 2e18));
            var_9 = ((var_8)) + (((var_7) / 3e18));
            var_10 = (storage_3[var_1].m1_0) * ((var_9));
            var_11 = uint128(((var_10) / 1e18));
            var_12 = uint128((storage_3[var_1].m1_0)) + uint128(((var_11)));
            storage_3[var_1].m1_0 = uint128(var_12);
            var_13 = uint128((((phi_34fb_22 / 1e18))));
            var_14 = uint128((storage_3[var_1].m0_0)) + uint128(((var_13)));
            storage_3[var_1].m0_0 = uint128(var_14);
            if (storage_3[var_1].m2_16 != 0) {
                var_15 = ((((phi_3521_15)))) * (storage_3[var_1].m2_16);
                var_16 = (storage_3[var_1].m0_0) - ((var_15) / 1e18);
                var_17 = internal_14(storage_3[var_1].m0_16, var_16, phi_35bf_24 / 1e18, phi_35aa_15, 0xffffffffffffffffffffffffffffffffffffffff);
                var_18 = (storage_2[var_1][address(storage_feeRecipient)].m0) + ((var_17));
                storage_2[var_1][address(storage_feeRecipient)].m0 = var_18;
                var_19 = uint128(((phi_35e1_15)));
                var_20 = storage_3[var_1].m0_16 + uint128(((var_19)));
            }
            emit AccrueInterest(...); // event data not recovered
            var_22 = 2;
            label_0x33cf:
            var_21 = keccak256(mem[3..3 + 0] /* slice not recovered */);
            storage[var_21].m2 = storage[var_21].m2 | block.timestamp & var_22; // slot not recovered
        } else {
            goto label_0x33cf;
        }
    }
    // unresolved phi origins: phi_34b0_23, phi_34c7_21, phi_34c7_26, phi_34fb_22
    // unresolved phi origins: phi_3521_15, phi_35aa_15, phi_35bf_24, phi_35e1_15
    // unstructured: no CFG block at 0xffffffffffffffff
}

function repay((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, bytes arg_4) // selector 0x20b76e81 {
    (var_0, var_1, var_2, var_3, var_4, var_5) = internal_16(msg.data.length, 0);
    var_6 = keccak256(mem[var_0..var_0 + 160] /* slice not recovered */);
    var_7 = free_mem;
    var_8 = free_mem;
    var_9 = free_mem;
    internal_21(var_1, var_4);
    if (var_9 != 0) {
        var_10 = keccak256(mem[var_2..var_2 + 64] /* slice not recovered */);
        internal_22(storage[var_10].m1 >> 128, 0, 3); // slot not recovered
        var_29 = 32;
        var_30 = 0;
        var_31 = var_8;
    } else {
        var_11 = var_10;
        var_12 = internal_14(storage[var_11].m1 >> 128, 0, var_0, var_6, var_1); // slot not recovered
        var_29 = var_6;
        var_30 = var_0;
        var_31 = var_12;
    }
    var_13 = uint128((var_31));
    var_14 = var_10;
    var_15 = var_10;
    var_16 = uint128((0)) - uint128((var_13));
    storage[var_15].m1 = storage[var_15].m1 | 0; // slot not recovered
    var_17 = uint128((var_31));
    var_18 = var_10;
    var_19 = uint128((storage[var_18].m1 >> 128)) - uint128((var_17)); // slot not recovered
    var_20 = keccak256(mem[!var_7..!var_7 + 64] /* slice not recovered */);
    var_21 = uint128(((storage[var_20].m1 & var_19 > var_31) * ((storage[var_20].m1 & var_19) - var_31))); // slot not recovered
    var_22 = var_20;
    storage[var_22].m1 = 0 | var_21 & var_19; // slot not recovered
    emit Repay(indexed: var_29, indexed: msg.sender, indexed: var_1);
    if (address(0xffffffffffffffffffffffffffffffff) != 0) {
        require(extcodesize(msg.sender) != 0);
        var_23 = ((free_mem + 4) + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (free_mem + 4) + 96;
        var_24 = msg.sender.call.onMorphoRepay(...); // args not recovered
        require(var_24 != 0);
        if (var_24 != 0) {
        }
        internal_29(var_31, address(this), msg.sender, var_1 & var_30);
    } else {
        var_26 = msg.sender.call.transferFrom(...); // args not recovered
        var_27 = (!returndatasize()) ? (96) : (free_mem);
        require(var_26);
        var_32 = !mload(var_27);
        if (mload(var_27) != 0) {
            var_28 = mload((var_27 + 32));
            var_32 = var_28;
        }
        if (!var_32) {
            require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000, Error(string));
            internal_31(0, free_mem, 0x8c379a000000000000000000000000000000000000000000000000000000000, free_mem, 32, free_mem, 32, 4208, var_4);
        } else {
            goto 0; // unresolved dynamic jump
        }
    }
    return (var_31, 0x7472616e7366657246726f6d2072657475726e65642066616c73650000000000);
    // unstructured: jump to entry 0x0 at block 0x2f47 (destination lost in merge)
}

function supplyCollateral((address,address,address,address,uint256) arg_0, uint256 arg_1, address arg_2, bytes arg_3) // selector 0x238d6579 {
    var_1 = arg_2;
    (var_2, var_3) = internal_17(msg.data.length, 4 + arg_3);
    var_4 = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4));
    var_5 = free_mem;
    var_6 = free_mem;
    require(address(var_2) != 0);
    var_8 = uint128((var_3));
    var_9 = keccak256(mem[var_1..var_1 + 64] /* slice not recovered */);
    var_10 = var_9;
    var_11 = uint128((storage[var_10].m1 >> 128)) + uint128((var_8)); // slot not recovered
    emit SupplyCollateral(indexed: var_11, indexed: msg.sender, indexed: var_6, 0xffffffffffffffffffffffffffffffffffffffff);
    if (var_5 != 0) {
        require(extcodesize(msg.sender) != 0);
        var_12 = ((free_mem + 4) + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (free_mem + 4) + 96;
        var_13 = msg.sender.call.onMorphoSupplyCollateral(...); // args not recovered
        require(var_13 != 0);
        if (var_13 != 0) {
        }
        label_0x282e:
    } else {
        goto label_0x282e;
    }
    var_15 = msg.sender.call.transferFrom(...); // args not recovered
    var_16 = (!returndatasize()) ? (96) : (free_mem);
    require(((var_15)));
    var_18 = !mload(phi_3b83_7);
    if (mload(var_16) != 0) {
        var_17 = mload(((phi_3b83_7) + 32));
        var_18 = phi_3be1_7;
    }
    if (!var_18) {
        require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000, Error(string));
        internal_31(0, free_mem, 0x8c379a000000000000000000000000000000000000000000000000000000000, free_mem, 32, free_mem, 32, 1211, var_3);
        return mem[var_3..var_3 + var_3]; // return data not recovered
    } else {
        goto 0; // unresolved dynamic jump
    }
    // unresolved phi origins: phi_3b83_7, phi_3be1_7
    // unstructured: jump to entry 0x0 at block 0x2f47 (destination lost in merge)
}

function setFee((address,address,address,address,uint256) arg_0, uint256 arg_1) // selector 0x2b4f013c {
    var_0 = free_mem;
    // var_0 is the abi-decoded arg_0.0, arg_0.1, arg_0.2, arg_0.3
    var_1 = free_mem;
    var_2 = keccak256(mem[0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b..0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b + 160] /* slice not recovered */);
    var_3 = keccak256(abi.encode(arg_0.0, arg_0.1));
    var_4 = free_mem;
    var_5 = keccak256(mem[var_2..var_2 + 64] /* slice not recovered */);
    var_6 = free_mem;
    require(0xffffffffffffffffffffffffffffffff <= 25e16);
    internal_21(var_2, 0x139d6f58e9a127229667c8e3b36e88890a66cfc8ab1024ddc513e189e125b75b, var_4, var_6);
    var_7 = keccak256(abi.encode(arg_0.0, arg_0.1));
    storage[var_7].m2 = uint128(storage[var_7].m2) | uint128(var_1) << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000; // slot not recovered
    log(topics: [32, var_2], data: mem[free_mem..]); // event not recovered
    return mem[var_0..var_0 + var_0]; // return data not recovered
}

function idToMarketParams(bytes32 arg_0) view // selector 0x2c3c9157 {
    return (storage_8[arg_0].m0, storage_8[arg_0].m1, storage_8[arg_0].m2, storage_8[arg_0].m3, storage_8[arg_0].m4);
}

function DOMAIN_SEPARATOR() view // selector 0x3644e515 {
    return const_ec6ac4ec;
}

function feeRecipient() view // selector 0x46904840 {
    return address(storage_feeRecipient);
}

function enableLltv(uint256 arg_0) // selector 0x4d98a93b {
    var_1 = keccak256(mem[0x297b80e7a896fad470c630f6575072d609bde997260ff3db851939405ec29139..0x297b80e7a896fad470c630f6575072d609bde997260ff3db851939405ec29139 + 64] /* slice not recovered */);
    var_2 = free_mem;
    require(var_2 < 1e18);
    var_3 = keccak256(mem[32..32 + 64] /* slice not recovered */);
    storage[var_3] = storage[var_3] | 1; // slot not recovered
    log(topics: [arg_0], data: mem[free_mem..]); // event not recovered
    return var_2;
}

function borrow((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, address arg_4) // selector 0x50d8cd4b {
    (var_0, var_1, var_2, var_3, var_4) = internal_34(msg.data.length, 0);
    var_5 = keccak256(mem[var_0..var_0 + 160] /* slice not recovered */);
    var_6 = free_mem;
    require(!var_6 ^ !var_1);
    require(address(var_2) != 0);
    var_9 = (msg.sender != address((var_5))) ? (uint8(storage_isAuthorized[address((var_5))][msg.sender])) : (msg.sender == address((var_5)));
    internal_21(var_1, address(var_2));
    if (var_9 != 0) {
        var_10 = keccak256(mem[var_0..var_0 + 64] /* slice not recovered */);
        var_11 = internal_36(storage[var_10].m1 >> 128, storage[var_10].m1 & var_3, 3, var_0); // slot not recovered
        var_25 = !var_6;
        var_26 = var_0;
        var_27 = var_11;
        var_28 = !var_6;
        var_29 = var_11;
        var_30 = var_5;
    } else {
        var_12 = var_10;
        internal_37(storage[var_12].m1 >> 128, storage[var_12].m1 & var_3, 32); // slot not recovered
        var_25 = 0xffffffffffffffffffffffffffffffff;
        var_26 = 32;
        var_27 = var_0;
        var_28 = var_4;
        var_29 = 32;
        var_30 = var_0;
    }
    var_13 = uint128((var_25));
    var_14 = keccak256(mem[var_26..var_26 + 64] /* slice not recovered */);
    var_15 = uint128((storage_3[0].m1_0 & var_3)) + uint128((var_13));
    storage_3[0].m1_0 = storage_3[0].m1_0 | var_15 & var_3;
    var_16 = uint128((var_25));
    var_17 = var_14;
    var_18 = uint128((storage[var_17].m1 >> 128)) + uint128((var_16)); // slot not recovered
    storage[var_17].m1 = var_18 << 128 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(storage[var_17].m1); // slot not recovered
    var_19 = uint128((var_29));
    var_20 = var_14;
    var_21 = uint128((storage[var_20].m1 & var_3)) + uint128((var_19)); // slot not recovered
    storage[var_20].m1 = storage[var_20].m1 | var_21 & var_3; // slot not recovered
    var_22 = internal_38(0xffffffffffffffffffffffffffffffff, var_1, address(var_2));
    require(var_22);
    var_24 = var_14;
    require((storage[var_24] & var_3 >= storage[var_24].m1 & var_3)); // slot not recovered
    emit Borrow(indexed: var_1, indexed: 0, indexed: var_30, msg.sender, var_29, var_28);
    internal_42(var_29, 0xffffffffffffffffffffffffffffffffffffffff, 0);
    return (var_27, var_29);
}

function enableIrm(address arg_0) // selector 0x5a64f51e {
    var_0 = arg_0;
    var_1 = free_mem;
    var_2 = keccak256(mem[0xffffffffffffffffffffffffffffffffffffffff..0xffffffffffffffffffffffffffffffffffffffff + 64] /* slice not recovered */);
    var_3 = free_mem;
    var_4 = keccak256(mem[var_1 & var_0..var_1 & var_0 + 64] /* slice not recovered */);
    storage[var_4] = storage[var_4] | 1; // slot not recovered
    emit EnableIrm(indexed: var_3);
    return mem[var_1 & var_0..(var_1 & var_0) + (var_1 & var_0)]; // return data not recovered
}

function withdraw((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, address arg_4) // selector 0x5c2bea49 {
    (var_0, var_1, var_2, var_3, var_4) = internal_34(msg.data.length, 0);
    var_5 = keccak256(mem[var_0..var_0 + 160] /* slice not recovered */);
    var_6 = free_mem;
    require(!var_6 ^ !var_3);
    var_8 = free_mem;
    var_9 = (msg.sender != address((var_2))) ? (uint8(storage_isAuthorized[address((var_2))][msg.sender])) : (msg.sender == address((var_2)));
    internal_21(var_3, var_5);
    if (var_9 != 0) {
        var_10 = keccak256(mem[var_2..var_2 + var_4] /* slice not recovered */);
        var_11 = internal_36(storage[var_10] >> 128, uint128(storage[var_10]), var_8, 7950); // slot not recovered
        var_24 = var_4;
        var_25 = !var_6;
        var_26 = var_11;
    } else {
        var_12 = var_10;
        internal_37(storage[var_12] >> 128, uint128(storage[var_12]), var_0); // slot not recovered
        var_24 = var_0;
        var_25 = var_2;
        var_26 = var_0;
    }
    var_13 = keccak256(mem[var_2..var_2 + var_24] /* slice not recovered */);
    var_14 = keccak256(mem[0..0 + var_24] /* slice not recovered */);
    var_15 = (storage[var_14]) - (var_25); // slot not recovered
    storage[var_14] = var_15; // slot not recovered
    var_16 = uint128((var_25));
    var_17 = var_13;
    var_18 = uint128((storage[var_17] >> 128)) - uint128((var_16)); // slot not recovered
    var_19 = uint128((address(var_0)));
    var_20 = keccak256(mem[var_18..var_18 + var_2] /* slice not recovered */);
    var_21 = uint128((uint128(storage[var_20]))) - uint128((var_19)); // slot not recovered
    storage[var_20] = storage[var_20] | uint128(var_21); // slot not recovered
    var_22 = var_20;
    var_23 = free_mem;
    emit Withdraw(indexed: var_23, indexed: var_3, indexed: address(var_1), msg.sender, address(var_0), 2752);
    internal_43(free_mem, address(var_0), free_mem, free_mem + 36 + 64, free_mem + 32);
    goto var_26; // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x3a9d to var_26
}

function market(bytes32 arg_0) view // selector 0x5c60e39a {
    return (storage_3[arg_0].m0_0, storage_3[arg_0].m0_16, storage_3[arg_0].m1_0, storage_3[arg_0].m1_16, storage_3[arg_0].m2_0, storage_3[arg_0].m2_16);
}

function isAuthorized(address arg_0, address arg_1) view // selector 0x65e4ad9e {
    var_0 = arg_0;
    var_1 = arg_1;
    return uint8(storage_isAuthorized[address(var_0)][address(var_1)]) != 0;
}

function nonce(address arg_0) view // selector 0x70ae92d2 {
    var_0 = arg_0;
    return storage_nonce[address(var_0)];
}

function extSloads(bytes32[] arg_0) view // selector 0x7784c685 {
    if (arg_0 + 35 >= msg.data.length) {
        revert();
    } else {
        if (calldataload(4 + arg_0) > 18446744073709551615) {
            revert();
        } else {
            var_0 = internal_45(calldataload(4 + arg_0));
            var_1 = internal_45(calldataload(4 + arg_0));
            var_3 = 0;
            while (var_3 < calldataload(4 + arg_0)) {
                var_2 = 1 + ((var_3));
                require(phi_1b75_10 < calldataload(4 + arg_0), Panic(50));
                var_3 = phi_1b8d_10;
            }
            var_4 = free_mem + 64;
            var_5 = 0;
            while (var_5 < 32) {
                var_4 = 32 + phi_1b5e_4;
                var_5 = 1 + phi_1b5e_8;
            }
            return mem[free_mem..free_mem + var_4 - free_mem]; // return data not recovered
        }
    }
    // unresolved phi origins: phi_1b5e_4, phi_1b5e_8, phi_1b75_10, phi_1b8d_10
}

function setAuthorizationWithSig((address,address,bool,uint256,uint256) arg_0, (uint8,bytes32,bytes32) arg_1) // selector 0x8069218f {
    var_0 = arg_0;
    var_1 = arg_1;
    require(!(arg_0.2 - (arg_0.2 != 0)));
    require(block.timestamp <= arg_0.4);
    var_2 = 1 + (storage_nonce[unknown]);
    storage_nonce[unknown] = var_2;
    require(arg_0.3 == storage_nonce[unknown]);
    var_3 = keccak256(mem[free_mem + 32..free_mem + 32 + 192] /* slice not recovered */);
    if ((free_mem + 352 > 18446744073709551615) | (free_mem + 352 < free_mem + 224) != 0) {
        revert(Panic(65));
    } else {
        var_4 = keccak256(mem[free_mem + 256..free_mem + 256 + 66] /* slice not recovered */);
        require(!(arg_1.0 - uint8(arg_1.0)));
        var_5 = 1.staticcall(free_mem + 352, 128);
        require(var_5 != 0);
        var_6 = address(abi.decode(returndata, (uint256))) != 0;
        if (address(abi.decode(returndata, (uint256))) != 0) {
            var_6 = unknown == address(abi.decode(returndata, (uint256)));
        }
        require(var_6);
        emit IncrementNonce(indexed: msg.sender, indexed: unknown, AUTHORIZATION_TYPEHASH);
        storage_isAuthorized[unknown][AUTHORIZATION_TYPEHASH] = uint8(unknown != 0) | storage_isAuthorized[unknown][AUTHORIZATION_TYPEHASH];
        emit SetAuthorization(indexed: msg.sender, indexed: unknown, indexed: AUTHORIZATION_TYPEHASH, unknown != 0);
        return;
    }
}

function withdrawCollateral((address,address,address,address,uint256) arg_0, uint256 arg_1, address arg_2, address arg_3) // selector 0x8720316d {
    var_1 = arg_2;
    var_2 = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4));
    var_3 = free_mem;
    require(arg_3 != 0);
    require(0);
    var_6 = (msg.sender != address((var_3))) ? (uint8(storage_isAuthorized[address((var_3))][msg.sender])) : (msg.sender == address((var_3)));
    internal_21(0, 5630);
    var_8 = free_mem;
    emit WithdrawCollateral(indexed: var_8, indexed: var_2, indexed: 0, msg.sender, arg_3);
    internal_43(free_mem, arg_3, free_mem, free_mem + 36 + 64, free_mem + 32);
    goto arg_1; // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x3a9d to arg_1
}

function createMarket((address,address,address,address,uint256) arg_0) // selector 0x8c1358a2 {
    var_0 = free_mem;
    // var_0 is the abi-decoded arg_0.0, arg_0.1, arg_0.2, arg_0.3
    var_1 = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4));
    require(uint8(storage_isIrmEnabled[address(arg_0.3)]));
    require(uint8(storage_isLltvEnabled[mload(var_0 + 128)]));
    require(!storage_3[var_1].m2_0);
    storage_3[var_1].m2_0 = uint128(block.timestamp);
    storage_8[var_1].m0 = storage_8[var_1].m0 | address(arg_0.0);
    storage_8[var_1].m1 = storage_8[var_1].m1 | address(arg_0.1);
    storage_8[var_1].m2 = storage_8[var_1].m2 | address(arg_0.2);
    storage_8[var_1].m3 = storage_8[var_1].m3 | address(arg_0.3);
    storage_8[var_1].m4 = mload(var_0 + 128);
    emit CreateMarket(indexed: var_1, address(arg_0.0), address(arg_0.1), address(arg_0.2), address(arg_0.3), mload(var_0 + 128));
    if (address(arg_0.3) != 0) {
        var_2 = (free_mem + 4) + 352;
        var_3 = address(arg_0.3).call.borrowRate(address(arg_0.1), address(arg_0.2), address(arg_0.3), mload(var_0 + 128), ...); // args not recovered
        require(var_3 != 0);
        if (var_3 != 0) {
            var_4 = 32;
            if (32 > returndatasize()) {
                var_4 = returndatasize();
            }
            require(var_4 >= 32);
            return;
        } else {
            return;
        }
    } else {
        return;
    }
}

function owner() view // selector 0x8da5cb5b {
    return address(storage_owner);
}

function position(bytes32 arg_0, address arg_1) view // selector 0x93c52062 {
    var_0 = arg_1;
    return (storage_2[arg_0][address(var_0)].m0, storage_2[arg_0][address(var_0)].m1_0, storage_2[arg_0][address(var_0)].m1_16);
}

function supply((address,address,address,address,uint256) arg_0, uint256 arg_1, uint256 arg_2, address arg_3, bytes arg_4) // selector 0xa99aad89 {
    // var_24 has no stack value on this path
    var_24 = unknown;
    // var_25 has no stack value on this path
    var_25 = unknown;
    require(!msg.value);
    (var_0, var_1, var_2, var_3, var_4, var_5) = internal_16(msg.data.length, 0);
    var_6 = keccak256(mem[var_0..var_0 + 160] /* slice not recovered */);
    var_7 = free_mem;
    require(!var_7 ^ !var_6);
    var_9 = free_mem;
    internal_21(var_1, var_5);
    if (var_9 != 0) {
        var_10 = keccak256(mem[var_4..var_4 + 64] /* slice not recovered */);
        internal_22(storage[var_10] >> 128, storage[var_10] & var_0, !var_7); // slot not recovered
        var_23 = 0xffffffffffffffffffffffffffffffff;
        var_24 = var_0;
        var_25 = var_6;
    } else {
        var_11 = var_10;
        var_12 = internal_14(storage[var_11] >> 128, storage[var_11] & var_0, 32, var_1, var_2); // slot not recovered
        var_23 = var_1;
        var_24 = 32;
        var_25 = var_12;
    }
    var_13 = var_10;
    var_14 = (storage_3[var_13].m0_0) + (var_25);
    storage_3[var_13].m0_0 = var_14;
    var_15 = uint128((var_25));
    var_16 = var_10;
    var_17 = uint128((storage[var_16] >> 128)) + uint128((var_15)); // slot not recovered
    var_18 = uint128((var_25));
    var_19 = keccak256(mem[var_2..var_2 + 64] /* slice not recovered */);
    var_20 = uint128((storage[var_19] & var_17)) + uint128((var_18)); // slot not recovered
    storage[var_19] = storage[var_19] | var_20 & var_17; // slot not recovered
    emit Supply(indexed: var_0, indexed: msg.sender, indexed: var_23);
    if (address(var_1) != 0) {
        require(extcodesize(msg.sender) != 0);
        var_21 = ((free_mem + 4) + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (free_mem + 4) + 96;
        var_22 = msg.sender.call.onMorphoSupply(...); // args not recovered
        require(var_22 != 0);
        if (var_22 != 0) {
            if (var_2 != 0) {
                revert();
            } else {
            }
        } else {
            internal_29(var_25, address(this), msg.sender, var_23 & var_24);
            return mem[free_mem..free_mem + 64]; // return data not recovered
        }
        internal_29(var_25, address(this), msg.sender, var_23 & var_24);
    } else {
        internal_29(var_25, address(this), msg.sender, var_23 & var_24);
        return mem[free_mem..free_mem + 64]; // return data not recovered
    }
    return mem[free_mem..free_mem + 64]; // return data not recovered
}

function isLltvEnabled(uint256 arg_0) view // selector 0xb485f3b8 {
    return uint8(storage_isLltvEnabled[arg_0]) != 0;
}

function liquidate((address,address,address,address,uint256) arg_0, address arg_1, uint256 arg_2, uint256 arg_3, bytes arg_4) // selector 0xd8eabcb8 {
    (var_1, var_2) = internal_17(msg.data.length, 4 + arg_4);
    var_3 = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4));
    var_4 = free_mem;
    require(!var_3 ^ !var_4);
    internal_21(0, arg_2);
    var_6 = unknown.staticcall.price();
    require(var_6 != 0);
    var_8 = var_2;
    if (var_6 != 0) {
        var_9 = 32;
        if (32 > returndatasize()) {
            var_9 = returndatasize();
        }
        if (var_9 < 32) {
            revert();
        } else {
            var_8 = abi.decode(returndata, (uint256));
            label_0x617:
            internal_39(var_8, arg_1, 0, arg_2);
        }
    } else {
        goto label_0x617;
    }
    if (true) {
        var_7 = 0;
        while (var_7 < 0x8c379a000000000000000000000000000000000000000000000000000000000) {
            var_7 = 32 + phi_2fc6_14;
        }
        revert(Error(string));
    } else {
        goto var_8; // unresolved dynamic jump
    }
    // unresolved phi origins: phi_2fc6_14
    // unstructured: unresolved dynamic jump at block 0x2f47 to var_2
    // unstructured: unresolved dynamic jump at block 0x2f47 to phi_2f47_8
}

function flashLoan(address arg_0, uint256 arg_1, bytes arg_2) // selector 0xe0232b42 {
    var_0 = arg_0;
    (var_1, var_2) = internal_17(msg.data.length, 4 + arg_2);
    require(arg_1 != 0);
    emit FlashLoan(indexed: msg.sender, indexed: address(var_0), arg_1);
    internal_42(arg_1, msg.sender, address(var_0));
    require(extcodesize(msg.sender) != 0);
    var_4 = ((free_mem + 4) + 31 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (free_mem + 4) + 96;
    var_5 = msg.sender.call.onMorphoFlashLoan(...); // args not recovered
    require(var_5 != 0);
    if (var_5 != 0) {
        if (false) {
            revert();
        } else {
            internal_29(arg_1, address(this), msg.sender, address(var_0));
        }
    } else {
        internal_29(arg_1, address(this), msg.sender, address(var_0));
        return;
    }
    return;
}

function setFeeRecipient(address arg_0) // selector 0xe74b981b {
    var_0 = arg_0;
    var_1 = free_mem;
    require(var_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 != storage_feeRecipient);
    storage_feeRecipient = 0 | unknown;
    emit SetFeeRecipient(indexed: unknown);
    return mem[unknown..unknown + unknown]; // return data not recovered
    // unstructured: 3 line(s) read operands lost in analysis, rendered unknown
}

function setAuthorization(address arg_0, bool arg_1) // selector 0xeecea000 {
    var_0 = arg_0;
    require(!(arg_1 - (arg_1 != 0)));
    require(arg_1 != 0 != uint8(storage_isAuthorized[msg.sender][address(var_0)]) != 0);
    storage_isAuthorized[msg.sender][address(var_0)] = uint8(arg_1 != 0) | storage_isAuthorized[msg.sender][address(var_0)];
    emit SetAuthorization(indexed: msg.sender, indexed: msg.sender, indexed: address(var_0), arg_1 != 0);
    return;
}

function isIrmEnabled(address arg_0) view // selector 0xf2b863ce {
    var_0 = arg_0;
    return uint8(storage_isIrmEnabled[address(var_0)]) != 0;
}

// internal function at 0x384e
function internal_15(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 != 0, Panic(18));
    return (unknown / unknown);
}

// internal function at 0x3be8
function internal_14(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal returns (uint256) {
    require(param_4 <= param_0 + 1e6, Panic(17));
    if (param_3 > param_3 + 1) {
        revert(Panic(17));
    } else {
        if (!((unknown * (param_0 + 1e6) / unknown == param_0 + 1e6) | !unknown)) {
            revert(Panic(17));
        } else {
            var_0 = internal_15(param_3 + 1, unknown * (param_0 + 1e6));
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
function internal_16(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256, uint256, uint256, uint256) {
    require(param_0 - 4 >= 288);
    var_0 = free_mem;
    // var_0 is the abi-decoded arg_0.0, arg_0.1, arg_0.2, arg_0.3
    if (arg_3 - address(arg_3) != 0) {
        revert();
    } else {
        if (arg_4 > 18446744073709551615) {
            revert();
        } else {
            (var_1, var_2) = internal_17(unknown, 4 + arg_4);
            return (var_0, arg_1, arg_2, arg_3, var_1, var_2);
        }
    }
}

// internal function at 0x336e
function internal_21(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_0 = (block.timestamp) - (storage_3[param_2].m2_0);
    if (!var_0) {
        return;
    } else {
        var_20 = 64;
        if (address(mload(param_3 + 96)) != 0) {
            var_1 = (free_mem + 4) + 352;
            var_2 = unknown.call.borrowRate(...); // args not recovered
            require(var_2 != 0);
            var_21 = 0;
            if (var_2 != 0) {
                var_22 = 32;
                if (32 > returndatasize()) {
                    var_22 = returndatasize();
                }
                require(var_22 >= 32);
                var_21 = abi.decode(returndata, (uint256));
                label_0x345f:
                var_3 = (var_21) * (var_0);
            } else {
                goto label_0x345f;
            }
            var_4 = ((var_3)) * ((var_3));
            var_5 = ((var_4) / 2e18) * ((phi_34b0_22));
            var_6 = ((phi_34c7_20)) + ((phi_34c7_25 / 2e18));
            var_7 = ((var_6)) + (((var_5) / 3e18));
            var_8 = (storage_3[param_2].m1_0) * ((var_7));
            var_9 = uint128(((var_8) / 1e18));
            var_10 = uint128((storage_3[param_2].m1_0)) + uint128(((var_9)));
            storage_3[param_2].m1_0 = uint128(var_10);
            var_11 = uint128((((phi_34fb_21 / 1e18))));
            var_12 = uint128((storage_3[param_2].m0_0)) + uint128(((var_11)));
            storage_3[param_2].m0_0 = uint128(var_12);
            if (storage_3[param_2].m2_16 != 0) {
                var_13 = ((((phi_3521_14)))) * (storage_3[param_2].m2_16);
                var_14 = (storage_3[param_2].m0_0) - ((var_13) / 1e18);
                var_15 = internal_14(storage_3[param_2].m0_16, var_14, phi_35bf_23 / 1e18, phi_35aa_14, 0xffffffffffffffffffffffffffffffffffffffff);
                var_16 = (storage_2[param_2][address(storage_feeRecipient)].m0) + ((var_15));
                storage_2[param_2][address(storage_feeRecipient)].m0 = var_16;
                var_17 = uint128(((phi_35e1_14)));
                var_18 = storage_3[param_2].m0_16 + uint128(((var_17)));
            }
            emit AccrueInterest(...); // event data not recovered
            var_20 = 2;
            label_0x33cf:
            var_19 = keccak256(mem[3..3 + 0] /* slice not recovered */);
            storage[var_19].m2 = storage[var_19].m2 | block.timestamp & var_20; // slot not recovered
        } else {
            goto label_0x33cf;
        }
    }
    // unresolved phi origins: phi_34b0_22, phi_34c7_20, phi_34c7_25, phi_34fb_21
    // unresolved phi origins: phi_3521_14, phi_35aa_14, phi_35bf_23, phi_35e1_14
}

// internal function at 0x7d4
function internal_23(uint256 param_0, uint256 param_1) internal returns (uint256) {
    require(param_0 != 0, Panic(18));
    return (unknown / unknown);
}

// internal function at 0x3c55
function internal_22(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_1 <= param_1 + 1, Panic(17));
    if (param_0 > param_0 + 1e6) {
        revert(Panic(17));
    } else {
        var_0 = (param_2) * (param_1 + 1);
        if (param_0 + 1e6 - 1 > param_0 + 1e6) {
            revert(Panic(17));
        } else {
            if (var_0 > var_0 + param_0 + 1e6 - 1) {
                revert(Panic(17));
            } else {
                var_1 = internal_23(param_0 + 1e6, var_0 + param_0 + 1e6 - 1);
                var_2 = 14109;
                var_2 = var_1;
                goto var_2; // unresolved dynamic jump
            }
        }
    }
}

// internal function at 0x2f85
function internal_31(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6, uint256 param_7, uint256 param_8) internal {
    while (param_7 + phi_2f85_3 < param_6) {
    }
    revert();
    // unresolved phi origins: phi_2f85_3
}

// internal function at 0x3ab9
function internal_29(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_1 = param_2.call.transferFrom(...); // args not recovered
    var_2 = (!returndatasize()) ? (96) : (free_mem);
    require(var_1);
    var_4 = !mload(var_2);
    if (mload(var_2) != 0) {
        var_3 = mload((var_2 + 32));
        var_4 = var_3;
    }
    if (!var_4) {
        require(0 < 0x8c379a000000000000000000000000000000000000000000000000000000000, Error(string));
        internal_31(0, free_mem, 0x8c379a000000000000000000000000000000000000000000000000000000000, free_mem, 32, free_mem, 32, unknown, unknown);
        return;
    } else {
        goto 0; // unresolved dynamic jump
    }
}

// internal function at 0x2e98
function internal_34(uint256 param_0, uint256 param_1) internal returns (uint256, uint256, uint256, uint256, uint256) {
    require(param_0 - 4 >= 288);
    var_0 = free_mem;
    // var_0 is the abi-decoded arg_0.0, arg_0.1, arg_0.2, arg_0.3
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

// internal function at 0x3c0d
function internal_36(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal returns (uint256) {
    require(param_1 + 1 >= unknown, Panic(17));
    if (param_3 > param_3 + 1e6) {
        revert(Panic(17));
    } else {
        if (!((param_0 * (param_1 + 1) / param_0 == param_1 + 1) | !param_0)) {
            revert(Panic(17));
        } else {
            var_0 = internal_15(param_3 + 1e6, param_0 * (param_1 + 1));
            return (var_0);
        }
    }
}

// internal function at 0x3c33
function internal_37(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_0 <= param_0 + 1e6, Panic(17));
    if (param_1 > param_1 + 1) {
        revert(Panic(17));
    } else {
        var_0 = (param_2) * (param_0 + 1e6);
        if (param_1 > param_1 + 1) {
            revert(Panic(17));
        } else {
            if (var_0 > var_0 + param_1) {
                revert(Panic(17));
            } else {
                var_1 = internal_23(param_1 + 1, var_0 + param_1);
                var_2 = 14109;
                var_2 = var_1;
                goto var_2; // unresolved dynamic jump
            }
        }
    }
}

// internal function at 0x376d
function internal_39(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    internal_22(storage_3[param_2].m1_16, storage_3[param_2].m1_0, storage_2[param_2][address(param_1)].m1_0);
    var_0 = keccak256(mem[64..64 + 1] /* slice not recovered */);
    var_1 = var_0;
    var_2 = (storage[var_1 + param_0] >> param_3) * (1e36); // slot not recovered
    var_3 = (var_2 / 1e36) * (mload((var_2 / 1e36) + 128));
    goto address(param_1); // unresolved dynamic jump
}

// internal function at 0x367c
function internal_38(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    if (!storage_2[param_1][address(param_0)].m1_0) {
        return (1);
    } else {
        var_0 = unknown.staticcall.price();
        require(var_0 != 0);
        var_1 = 0;
        if (var_0 != 0) {
            var_2 = 32;
            if (32 > returndatasize()) {
                var_2 = returndatasize();
            }
            require(var_2 >= 32);
            var_1 = abi.decode(returndata, (uint256));
            internal_39(var_1, param_0, param_1, param_2);
        } else {
            internal_39(var_1, param_0, param_1, param_2);
            return (unknown);
        }
        return (unknown);
    }
}

// internal function at 0x3a06
function internal_43(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4) internal {
    var_0 = param_0.call(param_1, mload(param_3));
    var_1 = (!returndatasize()) ? (96) : (free_mem);
    require(var_0);
    var_4 = !mload(var_1);
    if (mload(var_1) != 0) {
        var_2 = mload((var_1 + 32));
        var_4 = var_2;
    }
    if (!var_4) {
        var_3 = 0;
        while (var_3 < 0x8c379a000000000000000000000000000000000000000000000000000000000) {
            var_3 = 32 + phi_2fc6_5;
        }
        revert(Error(string));
    } else {
        return;
    }
    // unresolved phi origins: phi_2fc6_5
}

// internal function at 0x394a
function internal_42(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    internal_43(free_mem, param_0, free_mem, free_mem + 36 + 64, free_mem + 32);
    return;
}

// internal function at 0x3823
function internal_45(uint256 param_0) internal returns (uint256) {
    return (32 + (unknown << 5));
}

