// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Forge cheatcodes ka minimal interface (forge-std dependency ke baghair).
interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
    function envAddress(string calldata) external view returns (address);
}

import {FundMe} from "../src/FundMe.sol";
contract DeployFundMe {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    function run() public returns (address) {
        vm.startBroadcast();
        FundMe f = new FundMe();
        f.fund{value: 0.001 ether}();
        vm.stopBroadcast();
        return address(f);
    }
}
