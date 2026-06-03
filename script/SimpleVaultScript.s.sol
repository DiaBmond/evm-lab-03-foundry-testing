// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Script} from "forge-std/Script.sol";

import {SimpleVault} from "../src/SimpleVault.sol";

contract SimpleVaultScript is Script {
    SimpleVault public simpleVault;

    function setUp() public {}

    function run() external {
        vm.startBroadcast();
        simpleVault = new SimpleVault();
        vm.stopBroadcast();
    }
}
