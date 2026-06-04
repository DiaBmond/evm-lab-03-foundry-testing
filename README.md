# EVM Lab 03: Foundry Setup & Smart Contract Testing

Welcome to my deep dive into the Foundry development toolchain. This repository serves as a personal sandbox and portfolio demonstrating my transition from JavaScript-based testing frameworks (like Hardhat) to writing high-performance native Solidity unit tests and deployment scripts using Foundry.

By utilizing `forge` and `anvil`, this project explores how to manipulate the EVM state directly for testing, profile gas consumption at a granular level, and execute local network deployments entirely in Solidity.

## Repository Structure

This project is divided into three main operational directories inherent to the Foundry architecture:

### 1. `src/` (Target Contracts)
Contains the core logic and smart contracts to be tested.
* **`SimpleVault.sol`**: A basic vault contract demonstrating fundamental state changes (`mapping(address => uint256)`), receiving native ETH via `msg.value`, and executing external calls to withdraw funds securely using the Checks-Effects-Interactions pattern.

### 2. `test/` (Testing & Cheatcodes Mastery)
Explores Foundry's `forge-std` library to write unit tests in Solidity and manipulate the local EVM environment.
* **`SimpleVault.t.sol`**: The primary test suite for the vault.
* *Developer Note (State Isolation):* The `setUp()` function is strictly utilized to deploy a fresh instance of the `SimpleVault` contract before every single test case, ensuring zero state contamination between tests.
* *Developer Note (EVM Manipulation):* This test suite heavily utilizes Cheatcodes. `vm.deal()` is used to directly alter the State Trie and assign ETH balances to arbitrary addresses without mining. `vm.prank()` is used to override the `CALLER` opcode (`msg.sender`) for the exact next call, simulating multi-user interactions. Finally, `vm.expectRevert()` intercepts EVM errors, allowing tests to pass when a transaction successfully fails as intended.

### 3. `script/` (Deployment Automation)
Explores utilizing Solidity for on-chain execution and deployment.
* **`SimpleVaultScript.s.sol`**: The deployment script targeting a local or live network.
* *Developer Note (The Broadcast Mechanism):* The `vm.startBroadcast()` cheatcode acts as a toggle. Commands executed after this cheatcode are no longer simulated in memory; instead, the EVM bundles them into raw transactions, signs them with the provided private key, and prepares them for on-chain broadcast, completely bypassing the need for Ethers.js or Web3.js deployment scripts.

## Core Concepts Mastered

Through this lab, I have established a solid foundation in Foundry operations:
* **Project Initialization:** Configuring `foundry.toml` to enforce specific `solc` versions (0.8.20) and activating the Yul Optimizer (`optimizer_runs = 200`) for deterministic bytecode generation.
* **Gas Profiling:** Generating and analyzing granular gas reports to establish a baseline for execution costs (e.g., observing the massive `SSTORE` cost differences between initializing a storage slot vs. modifying it).
* **Local Node Execution:** Spinning up `anvil` as an in-memory blockchain to simulate realistic network conditions and executing contract creation transactions natively.

## How to Run the Experiments

To replicate this environment, ensure you have [Foundry](https://getfoundry.sh/) installed.

**1. Run the Test Suite:**
```bash
# Execute tests with level 2 verbosity to see standard logs
forge test -vv
```

**2. Generate a Gas Report:**

```bash
# Analyze deployment and function execution costs
forge test --gas-report
```

**3. Simulate Local Deployment:**
Open a new terminal window and start the local node:

```bash
anvil
```

In your main terminal, execute the deployment script using one of Anvil's pre-funded private keys:

```bash
forge script script/SimpleVaultScript.s.sol:SimpleVaultScript --rpc-url [http://127.0.0.1:8545](http://127.0.0.1:8545) --private-key <key> --broadcast
```

---

## Appendix: Foundry Framework Reference

*The following is the standard boilerplate documentation provided by the Foundry toolkit for quick command-line reference.*

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

* **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
* **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
* **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
* **Chisel**: Fast, utilitarian, and verbose solidity REPL.

### Quick Usage Commands

**Build:**

```shell
$ forge build
```

**Format Code:**

```shell
$ forge fmt

```

**Gas Snapshots:**

```shell
$ forge snapshot
```

**Help:**

```shell
$forge --help$ anvil --help
$ cast --help
```

## References & Documentation

* [Foundry Book](https://book.getfoundry.sh/) - The official, comprehensive guide.
* [Forge Standard Library (forge-std)](https://github.com/foundry-rs/forge-std) - Cheatcodes and testing utilities.
