// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {FundMe} from "../src/FundMe.sol";
interface Vm {
    function prank(address) external;
    function deal(address, uint256) external;
    function expectRevert() external;
}
contract FundMeTest {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    address alice = address(0xA11CE);
    address bob = address(0xB0B);
    receive() external payable {}
    function testFundAndWithdraw() public {
        FundMe f = new FundMe();
        vm.deal(alice, 2 ether);
        vm.deal(bob, 2 ether);
        vm.prank(alice);
        f.fund{value: 1 ether}();
        vm.prank(bob);
        f.fund{value: 0.5 ether}();
        require(f.contributions(alice) == 1 ether, "alice record");
        require(f.getBalance() == 1.5 ether, "balance");
        vm.prank(alice);
        vm.expectRevert();
        f.withdraw();
        f.withdraw();
        require(f.getBalance() == 0, "emptied");
    }
}
