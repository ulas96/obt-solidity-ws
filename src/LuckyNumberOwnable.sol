// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LuckyNumber {
    uint256 luckyNumber;
    address public owner;
    uint256 minPay;

    constructor(uint256 _minPay) {
        owner = msg.sender;
        minPay = _minPay;
    }

    function getLuckyNumber() public view returns (uint256) {
        return luckyNumber;
    }

    function setLuckyNumberOwner(uint256 _luckyNumber) external onlyOwner {
        luckyNumber = _luckyNumber;
    }

    function setLuckyNumber(uint256 _luckyNumber) external payable {
        require(msg.value >= minPay);
        luckyNumber = _luckyNumber;
    }

    function withdraw() external onlyOwner {
        (bool ok,) = owner.call{value: address(this).balance}("");
        require(ok);
    }

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }
}
