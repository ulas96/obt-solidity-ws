// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LuckyNumber {
    uint256 luckyNumber;

    function getLuckyNumber() public view returns (uint256) {
        return luckyNumber;
    }

    function setLuckyNumber(uint256 _luckyNumber) external {
        luckyNumber = _luckyNumber;
    }
}
