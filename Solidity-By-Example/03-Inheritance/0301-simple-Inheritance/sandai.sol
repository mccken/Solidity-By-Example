// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract Yeye1{
    event Log(string msg);

    function pop() public virtual {
        emit Log("yeye");
    }

    function yeye() public virtual{
        emit Log("yeye");
    }
}

contract Baba1 is Yeye1{
    function baba() public virtual {
        emit Log("baba");
    } 

    function pop() public virtual override {
        emit Log("baba");
    } 
}

contract Erzi1 is Baba1{
    function erzi() public virtual {
        emit Log("erzi");
    }

    function pop() public override {
        emit Log("erzi");
    }
}
