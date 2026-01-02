// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract Call{
    // 定义response事件，输出call返回的结果success 和 data
    event Response(bool success, bytes data);

    function callSetX(address _addr, uint256 x) public payable {
        // call setX()同时可以发送ETH
        (bool success, bytes memory data) = _addr.call{value: msg.value}(
            abi.encodeWithSignature("setX(uint256)", x)
        );

        emit Response(success, data);
    }

    function callNonExist(address _addr) external {
        (bool success, bytes memory data) = _addr.call(abi.encodeWithSignature("foo(uint256)"));
        emit Response(success, data);
    }
}