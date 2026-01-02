// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract Base1{
    modifier exactDividedBy2And3(uint _a) virtual{
        require(_a % 2 == 0 && _a %3 == 0);
        _;
    }
}

contract Identifier is Base1{
    function getExactDividedBy2And3(uint _dividend) public exactDividedBy2And3(_dividend) pure returns (uint, uint){
        return getExactDovodedBy2And3WithoutModifier(_dividend);
    }

    function getExactDovodedBy2And3WithoutModifier(uint _dividend) private  pure returns(uint, uint){
        uint div2 = _dividend / 2;
        uint div3 = _dividend / 3;
        return (div2, div3);
    }
}