ZKOFT
A bridgeable ERC-20 token built with Foundry, using LayerZero's Omnichain Fungible Token (OFT) standard and Polyhedra's zkBridge for zero-knowledge-secured cross-chain transfers.
Setup

Install Foundry: curl -L https://foundry.paradigm.xyz | bash
Install dependencies:forge install OpenZeppelin/openzeppelin-contracts@v5.0.1
forge install LayerZero-Labs/LayerZero-v2


Compile: forge build
Test: forge test
Deploy: Update script/DeployZKOFT.s.sol with chain-specific LayerZero endpoint and run:forge script script/DeployZKOFT.s.sol --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast


Configure zkBridge DVN: Update script/ConfigureDVN.s.sol with Polyhedra DVN address and run per chain pair.

Contracts

src/ZKOFT.sol: The main ERC-20 token contract with integrated bridging.

License
UNLICENSED