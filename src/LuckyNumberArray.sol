// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LuckyNumber {
    struct LuckyNumberCard {
        address user;
        uint256 number;
    }

    LuckyNumberCard[] public luckyNumbers;

    function addLuckyNumber(uint256 _luckyNumber) public {
        address user = msg.sender;
        require(!hasLuckyNumber(user), "Already registered!");
        LuckyNumberCard memory userCard = LuckyNumberCard(user, _luckyNumber);

        luckyNumbers.push(userCard);
    }

    function getLuckyNumber(address _user) public view returns (uint256 luckyNumber) {
        require(hasLuckyNumber(_user), "Not registered!");
        for (uint256 i = 0; i < luckyNumbers.length; i++) {
            if (luckyNumbers[i].user == _user) {
                return luckyNumbers[i].number;
            }
        }
    }

    function getMyLuckyNumber() public view returns (uint256 luckyNumber) {
        return getLuckyNumber(msg.sender);
    }

    function setLuckyNumber(uint256 _luckyNumber) external {
        address user = msg.sender;
        require(hasLuckyNumber(user), "Not registered!");
        for (uint256 i = 0; i < luckyNumbers.length; i++) {
            if (luckyNumbers[i].user == user) {
                luckyNumbers[i].number = _luckyNumber;
                break;
            }
        }
    }

    function hasLuckyNumber(address _addr) private view returns (bool) {
        for (uint256 i = 0; i < luckyNumbers.length; i++) {
            if (luckyNumbers[i].user == _addr) {
                return true;
            }
        }
        return false;
    }
}
