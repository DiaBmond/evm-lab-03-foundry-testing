// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Test} from "forge-std/Test.sol";
import {SimpleVault} from "../src/SimpleVault.sol";

contract SimpleVaultTest is Test {
    SimpleVault vault;

    function setUp() public {
        vault = new SimpleVault();
    }

    function test_Deposit() public {
        address alice = address(1);
        vm.deal(alice, 10 ether);
        vm.prank(alice);
        vault.deposit{value: 1 ether}();

        assertEq(address(vault).balance, 1 ether);
        assertEq(vault.balances(alice), 1 ether);
    }

    function test_Withdraw() public {
        address alice = address(1);
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        vault.deposit{value: 1 ether}();
        vm.prank(alice);
        vault.withdraw(0.5 ether);
        assertEq(vault.balances(alice), 0.5 ether);

        assertEq(address(alice).balance, 9.5 ether);
    }

    function test_RevertWhen_WithdrawMoreThanBalance() public {
        address alice = address(1);
        vm.deal(alice, 10 ether);
        vm.prank(alice);
        vault.deposit{value: 1 ether}();
        vm.prank(alice);
        vm.expectRevert("Insufficient balance");
        vault.withdraw(2 ether);
    }
}
