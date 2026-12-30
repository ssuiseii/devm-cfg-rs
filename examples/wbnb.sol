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
    require(!msg.value);
    var_0 = internal_0();
    while (phi_f1_9 < mload(var_0)) {
    }
    if (mload(var_0) & 31 != 0) {
    }
    return mem[mload(64)..mload(64) + phi_139_3 - mload(64)]; // return data not recovered
}

function approve(address arg_0, uint256 arg_1) // selector 0x095ea7b3 {
    require(!msg.value);
    var_0 = internal_1(address(arg_0), arg_1);
    return var_0 != 0;
}

function totalSupply() view // selector 0x18160ddd {
    require(!msg.value);
    var_0 = internal_2();
    return var_0;
}

function transferFrom(address arg_0, address arg_1, uint256 arg_2) // selector 0x23b872dd {
    require(!msg.value);
    var_0 = internal_3(address(arg_0), address(arg_1), arg_2);
    return var_0 != 0;
}

function withdraw(uint256 arg_0) // selector 0x2e1a7d4d {
    require(!msg.value);
    internal_4(arg_0);
    return;
}

function decimals() view // selector 0x313ce567 {
    require(!msg.value);
    var_0 = internal_5();
    return uint8(uint8(var_0));
}

function balanceOf(address arg_0) view // selector 0x70a08231 {
    require(!msg.value);
    var_0 = internal_6(address(arg_0));
    return var_0;
}

function symbol() view // selector 0x95d89b41 {
    require(!msg.value);
    var_0 = internal_7();
    while (phi_31a_9 < mload(var_0)) {
    }
    if (mload(var_0) & 31 != 0) {
    }
    return mem[mload(64)..mload(64) + phi_362_3 - mload(64)]; // return data not recovered
}

function transfer(address arg_0, uint256 arg_1) // selector 0xa9059cbb {
    require(!msg.value);
    var_0 = internal_8(address(arg_0), arg_1);
    return var_0 != 0;
}

function deposit() payable // selector 0xd0e30db0 {
    internal_9();
    return;
}

function allowance(address arg_0, address arg_1) view // selector 0xdd62ed3e {
    require(!msg.value);
    var_0 = internal_10(address(arg_0), address(arg_1));
    return var_0;
}

// internal function at 0x4dd
function internal_0() internal returns (uint256) {
    if ((256 * !(storage_0 & 1) - 1 & storage_0) / 2 != 0) {
        if (31 < (256 * !(storage_0 & 1) - 1 & storage_0) / 2) {
            var_0 = keccak256(0);
            label_0x556:
            if (32 + mload(64) + (256 * !(storage_0 & 1) - 1 & storage_0) / 2 > 32 + phi_556_5) {
                goto label_0x556;
            }
        } else {
        }
    }
    return (mload(64));
}

// internal function at 0x57b
function internal_1(uint256 param_0, uint256 param_1) internal returns (uint256) {
    storage_4[msg.sender][address(param_0)] = param_1;
    emit Approval(indexed: msg.sender, indexed: address(param_0), param_1);
    return (1);
}

// internal function at 0x66d
function internal_2() internal returns (uint256) {
    return (balance(address(address(this))));
}

// internal function at 0x68c
function internal_3(uint256 param_0, uint256 param_1, uint256 param_2) internal returns (uint256) {
    require(storage_3[address(param_0)] >= param_2);
    if (address(param_0) != msg.sender) {
    }
    if (!phi_7b4_1) {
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

// internal function at 0xb05
function internal_5() internal returns (uint256) {
    return (uint8(storage_2 / 256 ** 0));
}

// internal function at 0xb18
function internal_6(uint256 param_0) internal returns (uint256) {
    return (storage_3[param_0]);
}

// internal function at 0xb30
function internal_7() internal returns (uint256) {
    if ((256 * !(storage_1 & 1) - 1 & storage_1) / 2 != 0) {
        if (31 < (256 * !(storage_1 & 1) - 1 & storage_1) / 2) {
            var_0 = keccak256(1);
            label_0xba9:
            if (32 + mload(64) + (256 * !(storage_1 & 1) - 1 & storage_1) / 2 > 32 + phi_ba9_5) {
                goto label_0xba9;
            }
        } else {
        }
    }
    return (mload(64));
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

// internal function at 0xbe3
function internal_10(uint256 param_0, uint256 param_1) internal returns (uint256) {
    return (storage_4[param_0][param_1]);
}

