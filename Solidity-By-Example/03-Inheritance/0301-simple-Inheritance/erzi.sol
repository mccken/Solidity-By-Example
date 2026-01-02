// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

import "./baba.sol";

contract Erzi is Baba{

    function pop() public override{
        emit Log("erzi");
    }

    function erzi() public {
        emit Log("erzi");
    }

}