// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract Yeye{
    event Log(string msg);

    function pop(string memory _msg) public virtual{
        emit Log(_msg);
    }
}

contract Baba is Yeye{
    function a(string memory _msg) public {
        super.pop(_msg);
    }

    function b(string memory _msg) public {
        Yeye.pop(_msg);
    }

}