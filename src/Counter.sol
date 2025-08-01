// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;


library LibCounter {
    function dummy() external returns (uint) {
        return 1;
    }
}

contract Counter {
    uint256 public number;

    constructor() {
        LibCounter.dummy();
    }

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }

    function dummy() external returns (uint) {
        return LibCounter.dummy();
    }
}
