// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import { OFT } from "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol";

/// @notice ZKOFT is an ERC-20 token with built-in cross-chain bridging via LayerZero and Polyhedra zkBridge.
contract ZKOFT is OFT {
    constructor(
        string memory _name,      // e.g., "ZK Omni Fungible Token"
        string memory _symbol,    // e.g., "ZKOFT"
        address _lzEndpoint,      // LayerZero Endpoint on the chain
        address _delegate,        // Address for LayerZero configuration (e.g., msg.sender)
        address _initialSupplyRecipient, // Address to receive fixed supply
        uint256 _initialSupply    // Fixed supply to mint at construction
    ) OFT(_name, _symbol, _lzEndpoint, _delegate) {
        _mint(_initialSupplyRecipient, _initialSupply);
    }
}