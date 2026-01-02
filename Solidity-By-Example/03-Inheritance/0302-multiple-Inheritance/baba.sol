// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

import "./yeye.sol";
contract Baba is Yeye{

    function hip() public virtual override{
        emit Log("baba");
    }

    function pop() public virtual override {
        emit Log("baba");
    }

    function baba() public virtual{
        emit Log("baba");
    }
}