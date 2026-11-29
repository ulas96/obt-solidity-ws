// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {LuckyNumber} from "../src/LuckyNumberSimple.sol";

// ponytail: deploys the Simple variant only; swap the import for another variant.
contract Deploy is Script {
    function run() public returns (LuckyNumber c) {
        vm.startBroadcast();
        c = new LuckyNumber();
        vm.stopBroadcast();
    }
}
