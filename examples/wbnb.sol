// decompiled by cfg-decompiler (CFG structuring pilot)

// storage:
string storage_0; // slot 0, offset 0
string storage_1; // slot 1, offset 0
uint8 storage_2; // slot 2, offset 0
mapping(address => uint256) storage_3; // slot 3, offset 0
mapping(address => mapping(address => uint256)) storage_4; // slot 4, offset 0
uint256 storage; // inferred from use

// events:
event Approval(address,address,uint256);
event Deposit(address,uint256);
event Transfer(address,address,uint256);
event Withdrawal(address,uint256);

function name() view // selector 0x06fdde03 {
    var_0 = internal_0();
    var_2 = 0;
    while (var_2 < mload(var_0)) {
        var_2 = phi_fa_10 + 32;
    }
    var_1 = mload(var_0) + 32 + 32 + free_mem;
    if (mload(var_0) & 31 != 0) {
        var_1 = 32 + mload(var_0) + 32 + 32 + free_mem - (mload(var_0) & 31);
    }
    return mem[free_mem..free_mem + var_1 - free_mem]; // return data not recovered
    // unresolved phi origins: phi_fa_10
}

function approve(address arg_0, uint256 arg_1) // selector 0x095ea7b3 {
    var_0 = internal_1(address(arg_0), arg_1);
    return var_0 != 0;
}

function totalSupply() view // selector 0x18160ddd {
    var_0 = balance(address(address(this)));
    return var_0;
}

function transferFrom(address arg_0, address arg_1, uint256 arg_2) // selector 0x23b872dd {
    var_0 = internal_3(address(arg_0), address(arg_1), arg_2);
    return var_0 != 0;
}

function withdraw(uint256 arg_0) // selector 0x2e1a7d4d {
    internal_4(arg_0);
    return;
}

function decimals() view // selector 0x313ce567 {
    var_0 = uint8(storage_2 / 256 ** 0);
    return uint8(uint8(var_0));
}

function balanceOf(address arg_0) view // selector 0x70a08231 {
    var_0 = storage_3[(address(arg_0))];
    return var_0;
}

function symbol() view // selector 0x95d89b41 {
    var_0 = internal_7();
    var_1 = 0;
    while (var_1 < mload(var_0)) {
        var_1 = phi_323_10 + 32;
    }
    var_2 = mload(var_0) + 32 + 32 + free_mem;
    if (mload(var_0) & 31 != 0) {
        var_2 = 32 + mload(var_0) + 32 + 32 + free_mem - (mload(var_0) & 31);
    }
    return mem[free_mem..free_mem + var_2 - free_mem]; // return data not recovered
    // unresolved phi origins: phi_323_10
}

function transfer(address arg_0, uint256 arg_1) // selector 0xa9059cbb {
    var_0 = internal_8(address(arg_0), arg_1);
    return var_0 != 0;
}

function deposit() payable // selector 0xd0e30db0 {
    internal_9();
    return;
}

function allowance(address arg_0, address arg_1) view // selector 0xdd62ed3e {
    var_0 = storage_4[(address(arg_0))][(address(arg_1))];
    return var_0;
}

// internal function at 0x4dd
function internal_0() internal returns (uint256) {
    if ((256 * !(storage_0 & 1) - 1 & storage_0) / 2 != 0) {
        if (31 < (256 * !(storage_0 & 1) - 1 & storage_0) / 2) {
            var_0 = keccak256(0);
            var_1 = 32 + free_mem;
            label_0x556:
            var_2 = 32 + var_1;
            var_1 = var_2;
            if (32 + free_mem + (256 * !(storage_0 & 1) - 1 & storage_0) / 2 > 32 + var_1) {
                goto label_0x556;
            }
        } else {
        }
    }
    return (free_mem);
}

// internal function at 0x57b
function internal_1(uint256 param_0, uint256 param_1) internal returns (uint256) {
    storage_4[msg.sender][address(param_0)] = param_1;
    emit Approval(indexed: msg.sender, indexed: address(param_0), param_1);
    return (1);
}

// internal function at 0x68c
function internal_3(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(storage_3[address(param_0)] >= param_2);
    var_0 = address(param_0) != msg.sender;
    if (address(param_0) != msg.sender) {
        var_0 = storage_4[address(param_0)][msg.sender] != 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    }
    if (!var_0) {
        storage_3[address(param_0)] = storage_3[address(param_0)] - param_2;
        storage_3[address(param_1)] = storage_3[address(param_1)] + param_2;
        emit Transfer(indexed: address(param_0), indexed: address(param_1), param_2);
        return (1);
    } else {
        require(storage_4[address(param_0)][msg.sender] >= param_2);
        storage_4[address(param_0)][msg.sender] = storage_4[address(param_0)][msg.sender] - param_2;
        storage_3[address(param_0)] = storage_3[address(param_0)] - param_2;
        storage_3[address(param_1)] = storage_3[address(param_1)] + param_2;
        emit Transfer(indexed: address(param_0), indexed: address(param_1), param_2);
        return (1);
    }
}

// internal function at 0x9d9
function internal_4(uint256 param_0) internal {
    require(storage_3[msg.sender] >= param_0);
    storage_3[msg.sender] = storage_3[msg.sender] - param_0;
    var_0 = msg.sender.call{value: param_0}();
    require(var_0 != 0);
    emit Withdrawal(indexed: msg.sender, param_0);
    return;
}

// internal function at 0xb30
function internal_7() internal returns (uint256) {
    if ((256 * !(storage_1 & 1) - 1 & storage_1) / 2 != 0) {
        if (31 < (256 * !(storage_1 & 1) - 1 & storage_1) / 2) {
            var_0 = keccak256(1);
            var_1 = 32 + free_mem;
            label_0xba9:
            var_2 = 32 + var_1;
            var_1 = var_2;
            if (32 + free_mem + (256 * !(storage_1 & 1) - 1 & storage_1) / 2 > 32 + var_1) {
                goto label_0xba9;
            }
        } else {
        }
    }
    return (free_mem);
}

// internal function at 0xbce
function internal_8(uint256 param_0, uint256 param_1) internal returns (uint256) {
    var_0 = internal_3(msg.sender, param_0, param_1);
    return (var_0);
}

// internal function at 0x440
function internal_9() internal {
    storage_3[msg.sender] = storage_3[msg.sender] + msg.value;
    emit Deposit(indexed: msg.sender, msg.value);
    return;
}

