// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {console2} from "forge-std/console2.sol";
import {FundMe} from "../src/FundMe.sol";

contract DeployFundMe is Script {
    function run() external returns (address fundMe) {
        uint256 deployerPrivateKey = uint256(vm.envBytes32("PRIVATE_KEY"));
        address deployer = vm.addr(deployerPrivateKey);

        vm.startBroadcast(deployerPrivateKey);

        FundMe deployed = new FundMe(deployer);
        deployed.fund{value: 0.001 ether}();

        vm.stopBroadcast();

        fundMe = address(deployed);
        console2.log("FUNDME_ADDRESS=%s", fundMe);
        console2.log("OWNER=%s", deployer);
    }
}
