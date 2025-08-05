// SPDX-License-License: MIT
pragma solidity ^0.8.22;

import {Script} from "forge-std/Script.sol";
import {ZKOFT} from "../src/ZKOFT.sol";

contract DeployZKOFT is Script {
    function run() external {
        vm.startBroadcast();
        // Chain-specific LayerZero Endpoint (e.g., Sepolia: 0x6EDCE65403992e310A5672966b212B60535b457B)
        address lzEndpoint = 0x0000000000000000000000000000000000000000; // Update per chain
        // Deploy with fixed supply of 1,000,000 tokens (18 decimals)
        ZKOFT token = new ZKOFT(
            "ZK Omni Fungible Token",
            "ZKOFT",
            lzEndpoint,
            msg.sender, // Delegate for LayerZero configuration
            msg.sender, // Initial supply recipient
            1_000_000 * 10**18 // Fixed supply
        );
        vm.stopBroadcast();
    }
}