// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {LuckyNumber as Simple} from "../src/LuckyNumberSimple.sol";
import {LuckyNumber as Ownable} from "../src/LuckyNumberOwnable.sol";
import {LuckyNumber as Mapping} from "../src/LuckyNumberMapping.sol";
import {LuckyNumber as Arr} from "../src/LuckyNumberArray.sol";

contract LuckyNumberTest is Test {
    address alice = makeAddr("alice");

    function testFuzz_Simple(uint256 n) public {
        Simple c = new Simple();
        c.setLuckyNumber(n);
        assertEq(c.getLuckyNumber(), n);
    }

    function test_Ownable() public {
        Ownable c = new Ownable(1 ether);
        c.setLuckyNumberOwner(7);
        assertEq(c.getLuckyNumber(), 7);

        hoax(alice, 1 ether);
        c.setLuckyNumber{value: 1 ether}(8);
        assertEq(c.getLuckyNumber(), 8);

        vm.prank(alice);
        vm.expectRevert();
        c.setLuckyNumberOwner(9);

        hoax(alice, 1 ether);
        vm.expectRevert();
        c.setLuckyNumber{value: 0.5 ether}(9);
    }

    function test_OwnableWithdraw() public {
        address bob = makeAddr("bob");
        vm.prank(bob);
        Ownable c = new Ownable(1 ether);
        hoax(alice, 1 ether);
        c.setLuckyNumber{value: 1 ether}(8);

        vm.prank(alice);
        vm.expectRevert();
        c.withdraw();

        vm.prank(bob);
        c.withdraw();
        assertEq(bob.balance, 1 ether);
        assertEq(address(c).balance, 0);
    }

    function test_OwnableWithdrawRevertsIfTransferFails() public {
        // This test contract is the owner and has no receive(), so it rejects ETH.
        Ownable c = new Ownable(1 ether);
        hoax(alice, 1 ether);
        c.setLuckyNumber{value: 1 ether}(8);

        vm.expectRevert();
        c.withdraw();
        assertEq(address(c).balance, 1 ether);
    }

    function test_Mapping() public {
        Mapping c = new Mapping();
        vm.prank(alice);
        c.setLuckyNumberOwner(42);
        assertEq(c.getLuckyNumber(alice), 42);
        assertEq(c.getMyLuckyNumber(), 0);
    }

    function test_Array() public {
        Arr c = new Arr();
        vm.expectRevert("Not registered!");
        c.getLuckyNumber(alice);

        vm.startPrank(alice);
        c.addLuckyNumber(1);
        vm.expectRevert("Already registered!");
        c.addLuckyNumber(2);
        c.setLuckyNumber(3);
        assertEq(c.getMyLuckyNumber(), 3);
        vm.stopPrank();
    }
}
