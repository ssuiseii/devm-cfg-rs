// decompiled by cfg-decompiler (CFG structuring pilot)

// storage:

function func_02751cec(address arg_0, uint256 arg_1, uint256 arg_2, uint256 arg_3, address arg_4, uint256 arg_5) // selector 0x02751cec {
    (var_0, var_1) = internal_0(address(arg_0), arg_1, arg_2, arg_3, address(arg_4), arg_5);
    return (var_0, var_1);
}

function func_054d50d4(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0x054d50d4 {
    var_0 = internal_6(arg_0, arg_1, arg_2);
    return var_0;
}

function swapExactTokensForETH(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) view // selector 0x18cbafe5 {
    require(arg_2 <= 4294967296);
    var_0 = internal_8(arg_0, arg_1, 32 + 4 + arg_2, calldataload(4 + arg_2), address(arg_3), arg_4);
    var_1 = 0;
    while (var_1 < mload(var_0) * 32) {
        var_1 = 32 + phi_36d_10;
    }
    return mem[free_mem..free_mem + mload(var_0) * 32 + free_mem + 64 - free_mem]; // return data not recovered
    // unresolved phi origins: phi_36d_10
}

function getAmountsIn(uint256 arg_0, address[] arg_1) view // selector 0x1f00ca74 {
    require(arg_1 <= 4294967296);
    var_0 = internal_13(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, arg_0, free_mem);
    var_1 = 0;
    while (var_1 < mload(var_0) * 32) {
        var_1 = 32 + phi_36d_10;
    }
    return mem[free_mem + 32 + 32 * calldataload(4 + arg_1)..free_mem + 32 + 32 * calldataload(4 + arg_1) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_1) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_1))]; // return data not recovered
    // unresolved phi origins: phi_36d_10
}

function removeLiquidityWithPermit(address arg_0, address arg_1, uint256 arg_2, uint256 arg_3, uint256 arg_4, address arg_5, uint256 arg_6, bool arg_7, uint8 arg_8, bytes32 arg_9, bytes32 arg_10) // selector 0x2195995c {
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(arg_0), address(arg_1));
    if (arg_7 != 0) {
        var_4 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    } else {
        var_4 = arg_2;
    }
    require(extcodesize(address(var_0)) != 0);
    var_1 = address(var_0).call.permit(msg.sender, address(this), var_4, arg_6, uint8(uint8(arg_8)), arg_9, arg_10);
    require(var_1 != 0);
    (var_2, var_3) = internal_1(address(arg_0), address(arg_1), arg_2, arg_3, arg_4, address(arg_5), arg_6);
    return (var_2, var_3);
}

function swapExactTokensForTokens(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) view // selector 0x38ed1739 {
    require(arg_2 <= 4294967296);
    require(arg_4 >= block.timestamp, "PancakeRouter: EXPIRED");
    var_0 = internal_9(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, arg_0, free_mem);
    require(mload(var_0) - 1 < mload(var_0));
    require(mload(32 + 32 * (mload(var_0) - 1) + var_0) >= arg_1, Error(string));
    require(0 < calldataload(4 + arg_2));
    require(0 < calldataload(4 + arg_2));
    require(1 < calldataload(4 + arg_2));
    var_1 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_2)), address(calldataload(32 + 32 + 4 + arg_2)));
    require(0 < mload(var_0));
    internal_11(address(calldataload(32 + 4 + arg_2)), msg.sender, var_1, mload(32 + var_0));
    var_8 = 0;
    while (true) {
        if (var_8 >= calldataload(4 + arg_2) - 1) {
        } else {
            require(var_8 < calldataload(4 + arg_2));
            require(1 + phi_4390_14 < calldataload(4 + arg_2));
            (var_2, var_3) = internal_3(mload(32 + 32 * phi_4390_14 + free_mem + 32 + 32 * calldataload(4 + arg_2)), mload(32 + 32 * (1 + phi_439e_14) + free_mem + 32 + 32 * calldataload(4 + arg_2)));
            require(1 + phi_439e_14 < mload(var_0));
            if (address(phi_43b5_17) == address(var_2)) {
                var_9 = phi_4429_14;
                var_10 = phi_4429_16;
                var_11 = 0;
            } else {
                var_9 = phi_4422_14;
                var_10 = phi_4422_16;
                var_11 = phi_4422_18;
            }
            if (var_9 < calldataload(4 + arg_2) - 2) {
                require(2 + var_9 < calldataload(4 + arg_2));
                var_4 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_10, mload(32 + 32 * (2 + phi_4444_14) + free_mem + 32 + 32 * calldataload(4 + arg_2)));
                var_12 = phi_4478_15;
                var_13 = phi_4478_16;
            } else {
                var_12 = phi_443f_15;
                var_13 = phi_443f_16;
            }
            var_5 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_12, var_13);
            if (false) {
            }
            var_14 = 0;
            while (var_14 < 0) {
                var_14 = 32 + phi_4578_36;
            }
            var_15 = phi_4587_22;
            if (false) {
                var_15 = phi_459b_22;
            }
            require(extcodesize(var_15) != 0);
            var_6 = unknown.call.swap(var_11, ...); // args not recovered
            require(var_6 != 0);
            var_8 = phi_45ea_14 + 1;
            continue;
        }
        var_7 = 0;
        while (var_7 < mload(var_0) * 32) {
            var_7 = 32 + phi_36d_10;
        }
        return mem[free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2)..free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2))]; // return data not recovered
    }
    revert();
    // unresolved phi origins: phi_36d_10, phi_4390_14, phi_439e_14, phi_43b5_17
    // unresolved phi origins: phi_4422_14, phi_4422_16, phi_4422_18, phi_4429_14
    // unresolved phi origins: phi_4429_16, phi_443f_15, phi_443f_16, phi_4444_14
    // unresolved phi origins: phi_4478_15, phi_4478_16, phi_4578_36, phi_4587_22
    // unresolved phi origins: phi_459b_22, phi_45ea_14
}

function swapTokensForExactETH(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) view // selector 0x4a25d94a {
    require(arg_2 <= 4294967296);
    require(arg_4 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(calldataload(4 + arg_2) - 1 < calldataload(4 + arg_2));
    require(address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2)) == address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c), "PancakeRouter: INVALID_PATH");
    var_0 = internal_13(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, arg_0, free_mem);
    require(0 < mload(var_0));
    require(mload(32 + var_0) <= arg_1, Error(string));
    require(0 < calldataload(4 + arg_2));
    require(0 < calldataload(4 + arg_2));
    require(1 < calldataload(4 + arg_2));
    var_1 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_2)), address(calldataload(32 + 32 + 4 + arg_2)));
    require(0 < mload(var_0));
    internal_11(address(calldataload(32 + 4 + arg_2)), msg.sender, var_1, mload(32 + var_0));
    internal_12(var_0, free_mem + 32 + 32 * calldataload(4 + arg_2), address(this));
    require(mload(var_0) - 1 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(mload(32 + 32 * (mload(var_0) - 1) + var_0));
    require(var_2 != 0);
    require(mload(var_0) - 1 < mload(var_0));
    internal_5(address(arg_3), mload(32 + 32 * (mload(var_0) - 1) + var_0));
    var_3 = 0;
    while (var_3 < mload(var_0) * 32) {
        var_3 = 32 + phi_36d_10;
    }
    return mem[free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2)..free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2))]; // return data not recovered
    // unresolved phi origins: phi_36d_10
}

function removeLiquidityETHWithPermitSupportingFeeOnTransferTokens(address arg_0, uint256 arg_1, uint256 arg_2, uint256 arg_3, address arg_4, uint256 arg_5, bool arg_6, uint8 arg_7, bytes32 arg_8, bytes32 arg_9) // selector 0x5b0d5984 {
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(arg_0), 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c);
    if (arg_6 != 0) {
        var_3 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    } else {
        var_3 = arg_1;
    }
    require(extcodesize(address(var_0)) != 0);
    var_1 = address(var_0).call.permit(msg.sender, address(this), var_3, arg_5, uint8(uint8(arg_7)), arg_8, arg_9);
    require(var_1 != 0);
    var_2 = internal_15(address(arg_0), arg_1, arg_2, arg_3, address(arg_4), arg_5);
    return var_2;
}

function swapExactTokensForTokensSupportingFeeOnTransferTokens(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) // selector 0x5c11d795 {
    require(arg_2 <= 4294967296);
    require(arg_4 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(0 < calldataload(4 + arg_2));
    require(0 < calldataload(4 + arg_2));
    require(1 < calldataload(4 + arg_2));
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_2)), address(calldataload(32 + 32 + 4 + arg_2)));
    internal_11(address(calldataload(32 + 4 + arg_2)), msg.sender, var_0, arg_0);
    require(calldataload(4 + arg_2) - 1 < calldataload(4 + arg_2));
    require(extcodesize(address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2))) != 0);
    var_1 = address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2)).staticcall.balanceOf(address(arg_3));
    require(var_1 != 0);
    require(returndatasize() >= 32);
    internal_16(free_mem, address(arg_3));
    require(calldataload(4 + arg_2) - 1 < calldataload(4 + arg_2));
    require(extcodesize(address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2))) != 0);
    var_2 = address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2)).staticcall.balanceOf(address(arg_3));
    require(var_2 != 0);
    require(returndatasize() >= 32);
    goto uint32(19240); // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x1d28 to uint32(19240)
}

function swapExactTokensForETHSupportingFeeOnTransferTokens(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) // selector 0x791ac947 {
    require(arg_2 <= 4294967296);
    require(arg_4 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(calldataload(4 + arg_2) - 1 < calldataload(4 + arg_2));
    require(address(calldataload(32 * (calldataload(4 + arg_2) - 1) + 32 + 4 + arg_2)) == address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c), "PancakeRouter: INVALID_PATH");
    require(0 < calldataload(4 + arg_2));
    require(0 < calldataload(4 + arg_2));
    require(1 < calldataload(4 + arg_2));
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_2)), address(calldataload(32 + 32 + 4 + arg_2)));
    internal_11(address(calldataload(32 + 4 + arg_2)), msg.sender, var_0, arg_0);
    internal_16(free_mem, address(this));
    require(extcodesize(address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c)) != 0);
    var_1 = address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c).staticcall.balanceOf(address(this));
    require(var_1 != 0);
    require(returndatasize() >= 32);
    require(abi.decode(returndata, (uint256)) >= arg_1, Error(string));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(abi.decode(returndata, (uint256)));
    require(var_2 != 0);
    var_4 = 0;
    while (var_4 >= 32) {
        var_4 = phi_3d42_21 - 32;
    }
    var_3 = address(arg_3).call{value: abi.decode(returndata, (uint256))}();
    if (returndatasize() == 0) {
        var_5 = phi_3dd8_14;
    } else {
        var_5 = phi_3db7_14;
    }
    require(var_5 != 0, Error(string));
    return;
    // unresolved phi origins: phi_3d42_21, phi_3db7_14, phi_3dd8_14
}

function swapExactETHForTokens(uint256 arg_0, address[] arg_1, address arg_2, uint256 arg_3) payable // selector 0x7ff36ab5 {
    require(arg_1 <= 4294967296);
    require(arg_3 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(0 < calldataload(4 + arg_1));
    require(address(calldataload(32 + 4 + arg_1)) == 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, "PancakeRouter: INVALID_PATH");
    var_0 = internal_9(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, msg.value, free_mem);
    require(mload(var_0) - 1 < mload(var_0));
    require(mload(32 + 32 * (mload(var_0) - 1) + var_0) >= arg_0, Error(string));
    require(0 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_1 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
    require(var_1 != 0);
    require(0 < calldataload(4 + arg_1));
    require(1 < calldataload(4 + arg_1));
    var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_1)), address(calldataload(32 + 32 + 4 + arg_1)));
    require(0 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(var_2), ...); // args not recovered
    require(var_3 != 0);
    require(returndatasize() >= 32);
    require(abi.decode(returndata, (uint256)) != 0);
    internal_12(var_0, free_mem + 32 + 32 * calldataload(4 + arg_1), address(arg_2));
    var_4 = 0;
    while (var_4 < mload(var_0) * 32) {
        var_4 = 32 + phi_36d_10;
    }
    return mem[free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1)..free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1))]; // return data not recovered
    // unresolved phi origins: phi_36d_10
}

function func_85f8c259(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0x85f8c259 {
    require(arg_0 > 0, Error(string));
    var_0 = arg_1 > 0;
    if (arg_1 > 0) {
        var_0 = arg_2 > 0;
    }
    require(var_0 != 0, Error(string));
    goto uint32(20978); // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x4c59 to uint32(20978)
}

function swapTokensForExactTokens(uint256 arg_0, uint256 arg_1, address[] arg_2, address arg_3, uint256 arg_4) view // selector 0x8803dbee {
    require(arg_2 <= 4294967296);
    require(arg_4 >= block.timestamp, "PancakeRouter: EXPIRED");
    var_0 = internal_13(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, arg_0, free_mem);
    require(0 < mload(var_0));
    require(mload(32 + var_0) <= arg_1, Error(string));
    require(0 < calldataload(4 + arg_2));
    require(0 < calldataload(4 + arg_2));
    require(1 < calldataload(4 + arg_2));
    var_1 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_2)), address(calldataload(32 + 32 + 4 + arg_2)));
    require(0 < mload(var_0));
    internal_11(address(calldataload(32 + 4 + arg_2)), msg.sender, var_1, mload(32 + var_0));
    var_8 = 0;
    while (true) {
        if (var_8 >= calldataload(4 + arg_2) - 1) {
        } else {
            require(var_8 < calldataload(4 + arg_2));
            require(1 + phi_4390_14 < calldataload(4 + arg_2));
            (var_2, var_3) = internal_3(mload(32 + 32 * phi_4390_14 + free_mem + 32 + 32 * calldataload(4 + arg_2)), mload(32 + 32 * (1 + phi_439e_14) + free_mem + 32 + 32 * calldataload(4 + arg_2)));
            require(1 + phi_439e_14 < mload(var_0));
            if (address(phi_43b5_17) == address(var_2)) {
                var_9 = phi_4429_14;
                var_10 = phi_4429_16;
                var_11 = 0;
            } else {
                var_9 = phi_4422_14;
                var_10 = phi_4422_16;
                var_11 = phi_4422_18;
            }
            if (var_9 < calldataload(4 + arg_2) - 2) {
                require(2 + var_9 < calldataload(4 + arg_2));
                var_4 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_10, mload(32 + 32 * (2 + phi_4444_14) + free_mem + 32 + 32 * calldataload(4 + arg_2)));
                var_12 = phi_4478_15;
                var_13 = phi_4478_16;
            } else {
                var_12 = phi_443f_15;
                var_13 = phi_443f_16;
            }
            var_5 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_12, var_13);
            if (false) {
            }
            var_14 = 0;
            while (var_14 < 0) {
                var_14 = 32 + phi_4578_36;
            }
            var_15 = phi_4587_22;
            if (false) {
                var_15 = phi_459b_22;
            }
            require(extcodesize(var_15) != 0);
            var_6 = unknown.call.swap(var_11, ...); // args not recovered
            require(var_6 != 0);
            var_8 = phi_45ea_14 + 1;
            continue;
        }
        var_7 = 0;
        while (var_7 < mload(var_0) * 32) {
            var_7 = 32 + phi_36d_10;
        }
        return mem[free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2)..free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_2) + 32 + 32 * calldataload(4 + arg_2))]; // return data not recovered
    }
    revert();
    // unresolved phi origins: phi_36d_10, phi_4390_14, phi_439e_14, phi_43b5_17
    // unresolved phi origins: phi_4422_14, phi_4422_16, phi_4422_18, phi_4429_14
    // unresolved phi origins: phi_4429_16, phi_443f_15, phi_443f_16, phi_4444_14
    // unresolved phi origins: phi_4478_15, phi_4478_16, phi_4578_36, phi_4587_22
    // unresolved phi origins: phi_459b_22, phi_45ea_14
}

function WETH() view // selector 0xad5c4648 {
    var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c;
    return address(var_0);
}

function func_ad615dec(uint256 arg_0, uint256 arg_1, uint256 arg_2) view // selector 0xad615dec {
    require(arg_0 > 0, Error(string));
    var_0 = arg_1 > 0;
    if (arg_1 > 0) {
        var_0 = arg_2 > 0;
    }
    require(var_0 != 0, Error(string));
    goto uint32(20978); // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x4d7d to uint32(20978)
}

function func_af2979eb(address arg_0, uint256 arg_1, uint256 arg_2, uint256 arg_3, address arg_4, uint256 arg_5) // selector 0xaf2979eb {
    require(arg_5 >= block.timestamp, "PancakeRouter: EXPIRED");
    (var_0, var_1) = internal_1(address(arg_0), 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, arg_1, arg_2, arg_3, address(this), arg_5);
    require(extcodesize(address(arg_0)) != 0);
    var_2 = address(arg_0).staticcall.balanceOf(address(this));
    require(var_2 != 0);
    require(returndatasize() >= 32);
    internal_4(address(arg_0), address(arg_4), abi.decode(returndata, (uint256)));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(var_1);
    require(var_3 != 0);
    var_5 = 0;
    while (var_5 >= 32) {
        var_5 = phi_3d42_21 - 32;
    }
    var_4 = address(arg_4).call{value: var_1}();
    if (returndatasize() == 0) {
        var_6 = phi_3dd8_14;
    } else {
        var_6 = phi_3db7_14;
    }
    require(var_6 != 0, Error(string));
    return var_1;
    // unresolved phi origins: phi_3d42_21, phi_3db7_14, phi_3dd8_14
}

function swapExactETHForTokensSupportingFeeOnTransferTokens(uint256 arg_0, address[] arg_1, address arg_2, uint256 arg_3) payable // selector 0xb6f9de95 {
    require(arg_1 <= 4294967296);
    require(arg_3 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(0 < calldataload(4 + arg_1));
    require(address(calldataload(32 + 4 + arg_1)) == 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, "PancakeRouter: INVALID_PATH");
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_0 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
    require(var_0 != 0);
    require(0 < calldataload(4 + arg_1));
    require(1 < calldataload(4 + arg_1));
    var_1 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_1)), address(calldataload(32 + 32 + 4 + arg_1)));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(var_1), ...); // args not recovered
    require(var_2 != 0);
    require(returndatasize() >= 32);
    require(abi.decode(returndata, (uint256)) != 0);
    require(calldataload(4 + arg_1) - 1 < calldataload(4 + arg_1));
    require(extcodesize(address(calldataload(32 * (calldataload(4 + arg_1) - 1) + 32 + 4 + arg_1))) != 0);
    var_3 = address(calldataload(32 * (calldataload(4 + arg_1) - 1) + 32 + 4 + arg_1)).staticcall.balanceOf(address(arg_2));
    require(var_3 != 0);
    require(returndatasize() >= 32);
    internal_16(free_mem, address(arg_2));
    require(calldataload(4 + arg_1) - 1 < calldataload(4 + arg_1));
    require(extcodesize(address(calldataload(32 * (calldataload(4 + arg_1) - 1) + 32 + 4 + arg_1))) != 0);
    var_4 = address(calldataload(32 * (calldataload(4 + arg_1) - 1) + 32 + 4 + arg_1)).staticcall.balanceOf(address(arg_2));
    require(var_4 != 0);
    require(returndatasize() >= 32);
    goto uint32(19240); // unresolved dynamic jump
    // unstructured: unresolved dynamic jump at block 0x1d28 to uint32(19240)
}

function removeLiquidity(address arg_0, address arg_1, uint256 arg_2, uint256 arg_3, uint256 arg_4, address arg_5, uint256 arg_6) // selector 0xbaa2abde {
    require(arg_6 >= block.timestamp, "PancakeRouter: EXPIRED");
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(arg_0), address(arg_1));
    require(extcodesize(address(var_0)) != 0);
    var_1 = address(var_0).call.transferFrom(msg.sender, address(var_0), arg_2);
    require(var_1 != 0);
    require(returndatasize() >= 32);
    require(extcodesize(address(var_0)) != 0);
    var_2 = address(var_0).call.burn(address(arg_5));
    require(var_2 != 0);
    require(returndatasize() >= 64);
    (var_3, var_4) = internal_3(address(arg_0), address(arg_1));
    if (address(arg_0) == address(var_3)) {
        var_5 = abi.decode(returndata, (uint256));
        var_6 = mload(free_mem + 32);
    } else {
        var_5 = mload(free_mem + 32);
        var_6 = abi.decode(returndata, (uint256));
    }
    require(var_5 >= arg_3, Error(string));
    require(var_6 >= arg_4, Error(string));
    return (var_5, var_6);
}

function factory() view // selector 0xc45a0155 {
    return address(0xca143ce32fe78f1f7019d7d551a6402fc5350c73);
}

function getAmountsOut(uint256 arg_0, address[] arg_1) view // selector 0xd06ca61f {
    require(arg_1 <= 4294967296);
    require(calldataload(4 + arg_1) >= 2, "PancakeLibrary: INVALID_PATH");
    if (calldataload(4 + arg_1) != 0) {
    }
    require(0 < calldataload(4 + arg_1));
    var_5 = free_mem + 32 + 32 * calldataload(4 + arg_1);
    while (true) {
        if (0 >= calldataload(4 + arg_1) - 1) {
        } else {
            require(0 < calldataload(4 + arg_1));
            require(1 < calldataload(4 + arg_1));
            (var_0, var_1) = internal_10(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, mload(32 + free_mem), mload(64 + free_mem));
            require(0 < mload(var_5));
            internal_7(mload(32 + phi_4078_9), var_0, var_1);
            require(1 + phi_4078_9 < calldataload(4 + arg_1));
            var_5 = 1 + phi_40a9_9;
            continue;
        }
        var_2 = 0;
        var_3 = mload(phi_340_1) * 32;
        var_4 = mload(phi_340_1) * 32;
        while (var_2 < var_4) {
            var_2 = 32 + phi_36d_10;
            var_3 = phi_36d_6;
            var_4 = phi_36d_7;
        }
        return mem[free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1)..free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + var_3 + free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1))]; // return data not recovered
    }
    revert();
    // unresolved phi origins: phi_340_1, phi_36d_10, phi_36d_6, phi_36d_7
    // unresolved phi origins: phi_4078_9, phi_40a9_9
}

function removeLiquidityETHWithPermit(address arg_0, uint256 arg_1, uint256 arg_2, uint256 arg_3, address arg_4, uint256 arg_5, bool arg_6, uint8 arg_7, bytes32 arg_8, bytes32 arg_9) // selector 0xded9382a {
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(arg_0), 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c);
    if (arg_6 != 0) {
        var_4 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    } else {
        var_4 = arg_1;
    }
    require(extcodesize(address(var_0)) != 0);
    var_1 = address(var_0).call.permit(msg.sender, address(this), var_4, arg_5, uint8(uint8(arg_7)), arg_8, arg_9);
    require(var_1 != 0);
    (var_2, var_3) = internal_0(address(arg_0), arg_1, arg_2, arg_3, address(arg_4), arg_5);
    return (var_2, var_3);
}

function addLiquidity(address arg_0, address arg_1, uint256 arg_2, uint256 arg_3, uint256 arg_4, uint256 arg_5, address arg_6, uint256 arg_7) // selector 0xe8e33700 {
    (var_0, var_1, var_2) = internal_18(address(arg_0), address(arg_1), arg_2, arg_3, arg_4, arg_5, address(arg_6), arg_7);
    return (var_0, var_1, var_2);
}

function func_f305d719(address arg_0, uint256 arg_1, uint256 arg_2, uint256 arg_3, address arg_4, uint256 arg_5) payable // selector 0xf305d719 {
    require(arg_5 >= block.timestamp, "PancakeRouter: EXPIRED");
    (var_0, var_1) = internal_19(address(arg_0), 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, arg_1, msg.value, arg_2, arg_3, arg_5);
    var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(arg_0), 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c);
    internal_11(address(arg_0), msg.sender, var_2, var_0);
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
    require(var_3 != 0);
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_4 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(var_2), ...); // args not recovered
    require(var_4 != 0);
    require(returndatasize() >= 32);
    require(abi.decode(returndata, (uint256)) != 0);
    require(extcodesize(address(var_2)) != 0);
    var_5 = address(var_2).call.mint(address(arg_4));
    require(var_5 != 0);
    require(returndatasize() >= 32);
    if (var_1 < msg.value) {
        internal_5(msg.sender, msg.value - var_1);
    }
    return (var_0, var_1, abi.decode(returndata, (uint256)));
}

function swapETHForExactTokens(uint256 arg_0, address[] arg_1, address arg_2, uint256 arg_3) payable // selector 0xfb3bdb41 {
    require(arg_1 <= 4294967296);
    require(arg_3 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(0 < calldataload(4 + arg_1));
    require(address(calldataload(32 + 4 + arg_1)) == 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, "PancakeRouter: INVALID_PATH");
    var_0 = internal_13(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, arg_0, free_mem);
    require(0 < mload(var_0));
    require(mload(32 + var_0) <= msg.value, Error(string));
    require(0 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_1 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.deposit();
    require(var_1 != 0);
    require(0 < calldataload(4 + arg_1));
    require(1 < calldataload(4 + arg_1));
    var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(32 + 4 + arg_1)), address(calldataload(32 + 32 + 4 + arg_1)));
    require(0 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.transfer(address(var_2), ...); // args not recovered
    require(var_3 != 0);
    require(returndatasize() >= 32);
    require(abi.decode(returndata, (uint256)) != 0);
    internal_12(var_0, free_mem + 32 + 32 * calldataload(4 + arg_1), address(arg_2));
    require(0 < mload(var_0));
    if (msg.value <= mload(32 + var_0)) {
        label_0x251b:
    } else {
        require(0 < mload(var_0));
        var_6 = 0;
        while (var_6 >= 32) {
            var_6 = phi_3d42_20 - 32;
        }
        var_4 = msg.sender.call{value: msg.value - mload(32 + var_0)}();
        if (returndatasize() == 0) {
            var_7 = phi_3dd8_13;
        } else {
            var_7 = phi_3db7_13;
        }
        require(var_7 != 0, Error(string));
        goto label_0x251b;
    }
    var_5 = 0;
    while (var_5 < mload(var_0) * 32) {
        var_5 = 32 + phi_36d_10;
    }
    return mem[free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1)..free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + mload(var_0) * 32 + free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1) + 64 - (free_mem + 32 + 32 * calldataload(4 + arg_1) + 32 + 32 * calldataload(4 + arg_1))]; // return data not recovered
    // unresolved phi origins: phi_36d_10, phi_3d42_20, phi_3db7_13, phi_3dd8_13
}

// internal function at 0x4d9e
function internal_3(uint256 param_0, uint256 param_1) internal returns (uint256, uint256) {
    require(address(param_0) != address(param_1), Error(string));
    if (address(param_0) < address(param_1)) {
        var_0 = param_0;
        var_1 = param_1;
    } else {
        var_0 = param_1;
        var_1 = param_0;
    }
    require(address(var_0) != 0, "PancakeLibrary: ZERO_ADDRESS");
    return (var_0, var_1);
}

// internal function at 0x40c6
function internal_2(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    (var_0, var_1) = internal_3(param_1, param_2);
    return (keccak256(mem[32 + free_mem + 72..32 + free_mem + 72 + 157 + free_mem - (free_mem + 72)] /* slice not recovered */));
}

// internal function at 0x2d65
function internal_1(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6) internal returns (uint256, uint256) {
    require(param_6 >= block.timestamp, "PancakeRouter: EXPIRED");
    var_0 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, param_0, param_1);
    require(extcodesize(address(var_0)) != 0);
    var_1 = address(var_0).call.transferFrom(msg.sender, address(var_0), param_2);
    require(var_1 != 0);
    require(returndatasize() >= 32);
    require(extcodesize(address(var_0)) != 0);
    var_2 = address(var_0).call.burn(address(param_5));
    require(var_2 != 0);
    require(returndatasize() >= 64);
    (var_3, var_4) = internal_3(param_0, param_1);
    if (address(param_0) == address(var_3)) {
        var_5 = abi.decode(returndata, (uint256));
        var_6 = mload(free_mem + 32);
    } else {
        var_5 = mload(free_mem + 32);
        var_6 = abi.decode(returndata, (uint256));
    }
    require(var_5 >= param_3, Error(string));
    require(var_6 >= param_4, Error(string));
    return (var_5, var_6);
}

// internal function at 0x3b22
function internal_4(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_1 = 68;
    while (var_1 >= 32) {
        var_1 = phi_3bc4_8 - 32;
    }
    var_0 = address(param_0).call(free_mem + 100, 68);
    if (returndatasize() == 0) {
        var_2 = phi_3c5a_2;
        var_3 = 96;
    } else {
        var_2 = phi_3c39_2;
        var_3 = free_mem + 100;
    }
    var_4 = var_2;
    if (!var_2) {
        label_0x3c8d:
        require(var_4 != 0, "TransferHelper: TRANSFER_FAILED");
        return;
    } else {
        var_4 = !mload(var_3);
        if (!mload(var_3)) {
            goto label_0x3c8d;
        } else {
            require(mload(var_3) >= 32);
            var_4 = mload(32 + var_3);
            goto label_0x3c8d;
        }
    }
    revert("TransferHelper: TRANSFER_FAILED");
    // unresolved phi origins: phi_3bc4_8, phi_3c39_2, phi_3c5a_2
}

// internal function at 0x3cff
function internal_5(uint256 param_0, uint256 param_1) internal {
    var_1 = 0;
    while (var_1 >= 32) {
        var_1 = phi_3d42_8 - 32;
    }
    var_0 = address(param_0).call{value: param_1}();
    if (returndatasize() == 0) {
        var_2 = phi_3dd8_1;
    } else {
        var_2 = phi_3db7_1;
    }
    require(var_2 != 0, Error(string));
    return;
    // unresolved phi origins: phi_3d42_8, phi_3db7_1, phi_3dd8_1
}

// internal function at 0xde4
function internal_0(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5) internal returns (uint256, uint256) {
    require(param_5 >= block.timestamp, "PancakeRouter: EXPIRED");
    (var_0, var_1) = internal_1(param_0, 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, param_1, param_2, param_3, address(this), param_5);
    internal_4(param_0, param_4, var_0);
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(var_1);
    require(var_2 != 0);
    internal_5(param_4, var_1);
    return (var_0, var_1);
}

// internal function at 0x3e3c
function internal_7(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_0 > 0, Error(string));
    var_0 = param_1 > 0;
    if (param_1 > 0) {
        var_0 = param_2 > 0;
    }
    require(var_0 != 0, Error(string));
    goto uint32(20978); // unresolved dynamic jump
}

// internal function at 0xf37
function internal_6(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    internal_7(param_0, param_1, param_2);
    return (0);
}

// internal function at 0x52ea
function internal_10(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256, uint256) {
    (var_0, var_1) = internal_3(param_1, param_2);
    var_2 = internal_2(param_0, param_1, param_2);
    var_3 = internal_2(param_0, param_1, param_2);
    require(extcodesize(address(var_3)) != 0);
    var_4 = address(var_3).staticcall.getReserves();
    require(var_4 != 0);
    require(returndatasize() >= 96);
    if (address(var_0) == address(param_1)) {
        var_5 = uint112(abi.decode(returndata, (uint256)));
        var_6 = uint112(mload(free_mem + 32));
    } else {
        var_5 = uint112(mload(free_mem + 32));
        var_6 = uint112(abi.decode(returndata, (uint256)));
    }
    return (var_5, var_6);
}

// internal function at 0x3f60
function internal_9(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(mload(param_2) >= 2, "PancakeLibrary: INVALID_PATH");
    if (mload(param_2) != 0) {
    }
    require(0 < mload(param_2));
    var_2 = free_mem;
    while (true) {
        if (0 >= mload(param_2) - 1) {
            return (var_2);
        } else {
            require(0 < mload(param_2));
            require(1 < mload(param_2));
            (var_0, var_1) = internal_10(param_0, mload(32 + param_2), mload(64 + param_2));
            require(0 < mload(var_2));
            internal_7(mload(32 + phi_4078_0), var_0, var_1);
            require(1 + phi_4078_0 < mload(param_2));
            var_2 = 1 + phi_40a9_0;
            continue;
        }
    }
    revert();
    // unresolved phi origins: phi_4078_0, phi_40a9_0
}

// internal function at 0x41b0
function internal_11(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3) internal {
    var_1 = 100;
    while (var_1 >= 32) {
        var_1 = phi_425a_8 - 32;
    }
    var_0 = address(param_0).call(free_mem + 132, 100);
    if (returndatasize() == 0) {
        var_2 = phi_42f0_2;
        var_3 = 96;
    } else {
        var_2 = phi_42cf_2;
        var_3 = free_mem + 132;
    }
    var_4 = var_2;
    if (!var_2) {
        label_0x4323:
        require(var_4 != 0, Error(string));
        return;
    } else {
        var_4 = !mload(var_3);
        if (!mload(var_3)) {
            goto label_0x4323;
        } else {
            require(mload(var_3) >= 32);
            var_4 = mload(32 + var_3);
            goto label_0x4323;
        }
    }
    revert(Error(string));
    // unresolved phi origins: phi_425a_8, phi_42cf_2, phi_42f0_2
}

// internal function at 0x4380
function internal_12(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    var_5 = 0;
    while (true) {
        if (var_5 >= mload(param_1) - 1) {
            return;
        } else {
            require(var_5 < mload(param_1));
            require(1 + phi_4390_0 < mload(param_1));
            (var_0, var_1) = internal_3(mload(32 + 32 * phi_4390_0 + param_1), mload(32 + 32 * (1 + phi_439e_0) + param_1));
            require(1 + phi_439e_0 < mload(param_0));
            if (address(phi_43b5_3) == address(var_0)) {
                var_6 = phi_4429_0;
                var_7 = phi_4429_2;
            } else {
                var_6 = phi_4422_0;
                var_7 = phi_4422_2;
            }
            if (var_6 < mload(param_1) - 2) {
                require(2 + var_6 < mload(param_1));
                var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_7, mload(32 + 32 * (2 + phi_4444_0) + param_1));
                var_8 = phi_4478_1;
                var_9 = phi_4478_2;
            } else {
                var_8 = phi_443f_1;
                var_9 = phi_443f_2;
            }
            var_3 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, var_8, var_9);
            if (false) {
            }
            var_10 = mload(phi_44fc_13);
            var_11 = mload(phi_44fc_13);
            var_12 = 0;
            while (var_12 < var_11) {
                var_10 = phi_4578_18;
                var_11 = phi_4578_19;
                var_12 = 32 + phi_4578_22;
            }
            var_13 = phi_4587_18 + phi_4587_16;
            var_14 = phi_4587_8;
            if (var_10 & 31 != 0) {
                var_13 = 32 + phi_459b_16 - phi_459b_17;
                var_14 = phi_459b_8;
            }
            require(extcodesize(var_14) != 0);
            var_4 = unknown.call(free_mem, var_13 - free_mem);
            require(var_4 != 0);
            var_5 = phi_45ea_0 + 1;
            continue;
        }
    }
    revert();
    // unresolved phi origins: phi_4390_0, phi_439e_0, phi_43b5_3, phi_4422_0
    // unresolved phi origins: phi_4422_2, phi_4429_0, phi_4429_2, phi_443f_1
    // unresolved phi origins: phi_443f_2, phi_4444_0, phi_4478_1, phi_4478_2
    // unresolved phi origins: phi_44fc_13, phi_4578_18, phi_4578_19, phi_4578_22
    // unresolved phi origins: phi_4587_16, phi_4587_18, phi_4587_8, phi_459b_16
    // unresolved phi origins: phi_459b_17, phi_459b_8, phi_45ea_0
}

// internal function at 0xf4c
function internal_8(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5) internal returns (uint256) {
    require(param_5 >= block.timestamp, "PancakeRouter: EXPIRED");
    require(param_3 - 1 < param_3);
    require(address(calldataload(32 * (param_3 - 1) + param_2)) == address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c), "PancakeRouter: INVALID_PATH");
    var_0 = internal_9(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, param_0, free_mem);
    require(mload(var_0) - 1 < mload(var_0));
    require(mload(32 + 32 * (mload(var_0) - 1) + var_0) >= param_1, Error(string));
    require(0 < param_3);
    require(0 < param_3);
    require(1 < param_3);
    var_1 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, address(calldataload(param_2)), address(calldataload(32 + param_2)));
    require(0 < mload(var_0));
    internal_11(address(calldataload(param_2)), msg.sender, var_1, mload(32 + var_0));
    internal_12(var_0, free_mem + 32 + 32 * param_3, address(this));
    require(mload(var_0) - 1 < mload(var_0));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_2 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(mload(32 + 32 * (mload(var_0) - 1) + var_0));
    require(var_2 != 0);
    require(mload(var_0) - 1 < mload(var_0));
    internal_5(param_4, mload(32 + 32 * (mload(var_0) - 1) + var_0));
    return (var_0);
}

// internal function at 0x4b9a
function internal_14(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_0 > 0, Error(string));
    var_0 = param_1 > 0;
    if (param_1 > 0) {
        var_0 = param_2 > 0;
    }
    require(var_0 != 0, Error(string));
    goto uint32(20978); // unresolved dynamic jump
}

// internal function at 0x4607
function internal_13(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(mload(param_2) >= 2, "PancakeLibrary: INVALID_PATH");
    if (mload(param_2) != 0) {
    }
    require(mload(param_2) - 1 < mload(param_2));
    var_2 = free_mem;
    while (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2) != 0) {
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2) - 1 < mload(param_2));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2) < mload(param_2));
        (var_0, var_1) = internal_10(param_0, mload(32 + 32 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2) - 1) + param_2), mload(32 + 32 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2)) + param_2));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2) < mload(var_2));
        internal_14(mload(32 + 32 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + mload(param_2)) + phi_4730_0), var_0, var_1);
        require(phi_4730_0 - 1 < mload(param_2));
        var_2 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + phi_4761_0;
    }
    return (var_2);
    // unresolved phi origins: phi_4730_0, phi_4761_0
}

// internal function at 0x26a2
function internal_15(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5) internal returns (uint256) {
    require(param_5 >= block.timestamp, "PancakeRouter: EXPIRED");
    (var_0, var_1) = internal_1(param_0, 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, param_1, param_2, param_3, address(this), param_5);
    require(extcodesize(address(param_0)) != 0);
    var_2 = address(param_0).staticcall.balanceOf(address(this));
    require(var_2 != 0);
    require(returndatasize() >= 32);
    internal_4(param_0, param_4, abi.decode(returndata, (uint256)));
    require(extcodesize(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c) != 0);
    var_3 = 0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c.call.withdraw(var_1);
    require(var_3 != 0);
    var_5 = 0;
    while (var_5 >= 32) {
        var_5 = phi_3d42_13 - 32;
    }
    var_4 = address(param_4).call{value: var_1}();
    if (returndatasize() == 0) {
        var_6 = phi_3dd8_6;
    } else {
        var_6 = phi_3db7_6;
    }
    require(var_6 != 0, Error(string));
    return (var_1);
    // unresolved phi origins: phi_3d42_13, phi_3db7_6, phi_3dd8_6
}

// internal function at 0x4795
function internal_16(uint256 param_0, uint256 param_1) internal {
    if (0 >= mload(param_0) - 1) {
        return;
    } else {
        require(0 < mload(param_0));
        require(1 < mload(param_0));
        (var_0, var_1) = internal_3(mload(32 + param_0), mload(64 + param_0));
        var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, mload(32 + param_0), mload(64 + param_0));
        require(extcodesize(address(var_2)) != 0);
        var_3 = address(var_2).staticcall.getReserves();
        require(var_3 != 0);
        require(returndatasize() >= 96);
        if (address(var_0) == address(mload(32 + param_0))) {
        } else {
        }
        require(extcodesize(address(mload(32 + param_0))) != 0);
        var_4 = unknown.staticcall.balanceOf(address(var_2));
        require(var_4 != 0);
        require(returndatasize() >= 32);
        goto uint32(19240); // unresolved dynamic jump
    }
}

// internal function at 0x4cbe
function internal_20(uint256 param_0, uint256 param_1, uint256 param_2) internal {
    require(param_0 > 0, Error(string));
    var_0 = param_1 > 0;
    if (param_1 > 0) {
        var_0 = param_2 > 0;
    }
    require(var_0 != 0, Error(string));
    goto uint32(20978); // unresolved dynamic jump
}

// internal function at 0x4ef1
function internal_19(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6) internal returns (uint256, uint256) {
    require(extcodesize(0xca143ce32fe78f1f7019d7d551a6402fc5350c73) != 0);
    var_0 = 0xca143ce32fe78f1f7019d7d551a6402fc5350c73.staticcall.getPair(address(param_0), address(param_1));
    require(var_0 != 0);
    require(returndatasize() >= 32);
    if (address(abi.decode(returndata, (uint256))) != 0) {
        label_0x50a1:
        (var_1, var_2) = internal_10(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, param_0, param_1);
    } else {
        require(extcodesize(0xca143ce32fe78f1f7019d7d551a6402fc5350c73) != 0);
        var_3 = 0xca143ce32fe78f1f7019d7d551a6402fc5350c73.call.createPair(address(param_0), address(param_1));
        require(var_3 != 0);
        require(returndatasize() >= 32);
        goto label_0x50a1;
    }
    var_4 = 0 == var_1;
    if (0 == var_1) {
        var_4 = !var_2;
    }
    if (!var_4) {
        internal_20(param_2, var_1, var_2);
        if (0 > param_2) {
            internal_20(param_2, var_1, 0);
            require(0 <= param_0);
            require(0 >= param_2, Error(string));
        } else {
            require(0 >= param_4, Error(string));
        }
        var_5 = phi_51e3_0;
        var_6 = phi_51e3_1;
    } else {
        var_5 = param_2;
        var_6 = param_3;
    }
    return (var_5, var_6);
    // unresolved phi origins: phi_51e3_0, phi_51e3_1
}

// internal function at 0x3218
function internal_18(uint256 param_0, uint256 param_1, uint256 param_2, uint256 param_3, uint256 param_4, uint256 param_5, uint256 param_6, uint256 param_7) internal returns (uint256, uint256, uint256) {
    require(param_7 >= block.timestamp, "PancakeRouter: EXPIRED");
    (var_0, var_1) = internal_19(param_0, param_1, param_2, param_3, param_4, param_5, param_7);
    var_2 = internal_2(0xca143ce32fe78f1f7019d7d551a6402fc5350c73, param_0, param_1);
    internal_11(param_0, msg.sender, var_2, var_0);
    internal_11(param_1, msg.sender, var_2, var_1);
    require(extcodesize(address(var_2)) != 0);
    var_3 = address(var_2).call.mint(address(param_6));
    require(var_3 != 0);
    require(returndatasize() >= 32);
    return (var_0, var_1, abi.decode(returndata, (uint256)));
}

