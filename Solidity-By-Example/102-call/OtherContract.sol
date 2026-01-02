// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract OtherContract {
    // 状态变量
    uint256 private _x = 0; 

    // 收到eth事件，记录amount 和 gas
    event Log(uint amount, uint gas);

    // 返回合约ETH余额
    function getBalance() view public returns(uint) {
        return address(this).balance;
    }

    // 可以调整状态变量_x的函数，并且可以往合约转ETH（payable）
    function setX(uint256 x) external payable{
        _x = x;
        if(msg.value > 0) {
            emit Log(msg.value, gasleft());
        }
    }


    function getX() external view returns(uint x) {
        x = _x;
        // 要返回的这个x已经在returns中了
    }
}