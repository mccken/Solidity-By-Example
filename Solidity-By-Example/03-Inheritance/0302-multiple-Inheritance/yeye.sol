// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract Yeye {
    event Log(string msg);

    function hip() public virtual{
        emit Log("yeye");
    }

    function pop() public virtual {
        emit Log("yeye");
    }

    function yeye() public virtual{
        emit Log("yeye");
    }

    function sayHi() public virtual {
        emit Log("hi");
    }

}