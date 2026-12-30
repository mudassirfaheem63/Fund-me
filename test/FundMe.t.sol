// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeTest is Test {
    FundMe public fundMe;
    address public owner = makeAddr("owner");
    address public alice = makeAddr("alice");
    address public bob = makeAddr("bob");

    function setUp() public {
        fundMe = new FundMe(owner);
        vm.deal(alice, 10 ether);
        vm.deal(bob, 10 ether);
    }

    function test_OwnerIsSet() public view {
        assertEq(fundMe.owner(), owner);
    }

    function test_FundRecordsContribution() public {
        vm.prank(alice);
        fundMe.fund{value: 1 ether}();

        assertEq(fundMe.contributions(alice), 1 ether);
        assertEq(fundMe.getBalance(), 1 ether);
        assertEq(fundMe.getContributorCount(), 1);
    }

    function test_FundTwiceAddsUpAndCountsOnce() public {
        vm.startPrank(alice);
        fundMe.fund{value: 1 ether}();
        fundMe.fund{value: 0.5 ether}();
        vm.stopPrank();

        assertEq(fundMe.contributions(alice), 1.5 ether);
        assertEq(fundMe.getContributorCount(), 1);
    }

    function test_TwoContributors() public {
        vm.prank(alice);
        fundMe.fund{value: 1 ether}();

        vm.prank(bob);
        fundMe.fund{value: 0.5 ether}();

        assertEq(fundMe.getBalance(), 1.5 ether);
        assertEq(fundMe.getContributorCount(), 2);
    }

    function test_FundWithNoEthReverts() public {
        vm.prank(alice);
        vm.expectRevert(FundMe.NoEthSent.selector);
        fundMe.fund{value: 0}();
    }

    function test_ReceiveAlsoFunds() public {
        vm.prank(alice);
        (bool success,) = address(fundMe).call{value: 0.25 ether}("");

        assertTrue(success);
        assertEq(fundMe.contributions(alice), 0.25 ether);
    }

    function test_OnlyOwnerCanWithdraw() public {
        vm.prank(alice);
        fundMe.fund{value: 1 ether}();

        vm.prank(alice);
        vm.expectRevert();
        fundMe.withdraw();
    }

    function test_OwnerWithdrawsEverythingAndClearsRecords() public {
        vm.prank(alice);
        fundMe.fund{value: 1 ether}();

        vm.prank(bob);
        fundMe.fund{value: 0.5 ether}();

        uint256 ownerBalanceBefore = owner.balance;

        vm.prank(owner);
        fundMe.withdraw();

        assertEq(owner.balance, ownerBalanceBefore + 1.5 ether);
        assertEq(fundMe.getBalance(), 0);
        assertEq(fundMe.contributions(alice), 0);
        assertEq(fundMe.contributions(bob), 0);
        assertEq(fundMe.getContributorCount(), 0);
    }

    function test_CanFundAgainAfterWithdraw() public {
        vm.prank(alice);
        fundMe.fund{value: 1 ether}();

        vm.prank(owner);
        fundMe.withdraw();

        vm.prank(alice);
        fundMe.fund{value: 0.2 ether}();

        assertEq(fundMe.contributions(alice), 0.2 ether);
        assertEq(fundMe.getContributorCount(), 1);
    }
}
