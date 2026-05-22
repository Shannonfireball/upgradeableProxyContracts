// SPDX-License-Identifier: MIT

pragma solidity  ^0.8.18;

import { Script } from "forge-std/Script.sol";
import { BoxV1 } from '../src/BoxV1.sol';
import { ERC1967Proxy } from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import { DevOpsTools } from "../lib/foundry-devops/src/DevOpsTools.sol";
import { BoxV2 } from '../src/BoxV2.sol';


contract UpgradeBox is Script {
    
    function run() external returns(address) {
        address recentDeployment = DevOpsTools.get_most_recent_deployment("ERC1967Proxy", block.chainid );
        vm.startBroadcast();
        BoxV2 boxV2 = new BoxV2();
        vm.stopBroadcast();
        
        address proxy = upgrageBox(recentDeployment, address(boxV2));

        return proxy;
    }

    function upgrageBox( address proxyAddress, address implementationAddress ) public returns(address) {
        vm.startBroadcast();
        BoxV1 proxy = BoxV1(proxyAddress);
        proxy.upgradeToAndCall(address(implementationAddress), "");
        vm.stopBroadcast();
        
        return address(proxy);
    }
}