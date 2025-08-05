// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Script} from "forge-std/Script.sol";
import {ZKOFT} from "../src/ZKOFT.sol";
import { SetConfigParam } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/IMessageLibManager.sol";
import { ExecutorConfig } from "@layerzerolabs/lz-evm-messagelib-v2/contracts/SendLibBase.sol";
import { UlnConfig } from "@layerzerolabs/lz-evm-messagelib-v2/contracts/uln/UlnBase.sol";
import { ILayerZeroEndpointV2 } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/ILayerZeroEndpointV2.sol";

contract ConfigureDVN is Script {
    function run(address _zkoftAddress, uint32 _dstEid, address _polyhedraDVN) external {
        ZKOFT token = ZKOFT(_zkoftAddress);
        address endpoint = address(token.endpoint());
        vm.startBroadcast();

        // Step 1: Get default libraries
        address sendLib = ILayerZeroEndpointV2(endpoint).defaultSendLibrary(_dstEid);
        address receiveLib = ILayerZeroEndpointV2(endpoint).defaultReceiveLibrary(_dstEid);

        // Step 2: Configure Send Library
        SetConfigParam[] memory sendConfigs = new SetConfigParam[](1);
        ExecutorConfig memory executorConfig = ExecutorConfig(1000000, address(0)); // Max gas, default executor
        sendConfigs[0] = SetConfigParam(_dstEid, 1, abi.encode(executorConfig));
        ILayerZeroEndpointV2(endpoint).setSendLibrary(address(token), _dstEid, sendLib);
        ILayerZeroEndpointV2(endpoint).setConfig(address(token), sendLib, sendConfigs);

        // Step 3: Configure Receive Library with Polyhedra zkBridge DVN
        SetConfigParam[] memory receiveConfigs = new SetConfigParam[](1);
        address[] memory requiredDVNs = new address[](1);
        requiredDVNs[0] = _polyhedraDVN; // Polyhedra DVN address
        address[] memory optionalDVNs = new address[](0); // Empty for optional
        UlnConfig memory ulnConfig = UlnConfig(
            1,               // confirmations
            1,               // required DVN count
            0,               // optional DVN count
            0,               // optional DVN threshold
            requiredDVNs,    // required DVNs (Polyhedra)
            optionalDVNs     // optional DVNs
        );
        receiveConfigs[0] = SetConfigParam(_dstEid, 2, abi.encode(ulnConfig));
        ILayerZeroEndpointV2(endpoint).setReceiveLibrary(address(token), _dstEid, receiveLib, 0);
        ILayerZeroEndpointV2(endpoint).setConfig(address(token), receiveLib, receiveConfigs);

        vm.stopBroadcast();
    }
}