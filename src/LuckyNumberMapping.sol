// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LuckyNumber {
    mapping(address user => uint256 luckyNumber) luckyNumbers;

    function getLuckyNumber(address _addr) public view returns (uint256) {
        return luckyNumbers[_addr];
    }

    function getMyLuckyNumber() public view returns (uint256) {
        return luckyNumbers[msg.sender];
    }

    function setLuckyNumberOwner(uint256 _luckyNumber) external {
        address user = msg.sender;
        luckyNumbers[user] = _luckyNumber;
    }
}
