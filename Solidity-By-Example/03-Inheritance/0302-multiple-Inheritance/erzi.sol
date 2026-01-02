// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

import "./yeye.sol";
import "./baba.sol";

contract Erzi is Yeye, Baba{

    function hip() public virtual override(Yeye, Baba){
        emit Log("erzi3");
    }

    function pop() public virtual override(Yeye, Baba) {
        emit Log("erzi3");
    }

    function erzi() public virtual{
        emit Log("erzi3");
    }

    function sayHi() public virtual override(Yeye) {
        emit Log("erzi hi");
    }
}