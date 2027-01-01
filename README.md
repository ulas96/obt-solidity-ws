# Lucky Number: Solidity Workshop

Four small smart contracts that all store a "lucky number". Each one adds a new
Solidity idea on top of the previous one, so read them in this order:

| # | File | What it teaches |
|---|------|-----------------|
| 1 | [`src/LuckyNumberSimple.sol`](src/LuckyNumberSimple.sol) | State variables, reading and writing data |
| 2 | [`src/LuckyNumberOwnable.sol`](src/LuckyNumberOwnable.sol) | Constructors, `msg.sender`, modifiers, `payable` functions |
| 3 | [`src/LuckyNumberMapping.sol`](src/LuckyNumberMapping.sol) | Mappings: one number per user, looked up directly |
| 4 | [`src/LuckyNumberArray.sol`](src/LuckyNumberArray.sol) | Structs, arrays, loops and `require`, and why loops get expensive |

Every contract is called `LuckyNumber`; only the file name differs.

## Setup

1. Install Foundry:

   ```shell
   curl -L https://foundry.paradigm.xyz | bash
   foundryup
   ```

2. Clone this repository together with its library:

   ```shell
   git clone --recurse-submodules <repository-url>
   cd obt-solidity-ws
   ```

   Already cloned without `--recurse-submodules`? Run `git submodule update --init`.

## Usage

Compile the contracts:

```shell
forge build
```

Run the tests in [`test/LuckyNumber.t.sol`](test/LuckyNumber.t.sol):

```shell
forge test
```

Add `-vvvv` to see every call a test makes.

Format the code:

```shell
forge fmt
```

## Deploy to a local blockchain

1. Start a local blockchain in one terminal. It prints test accounts and their private keys:

   ```shell
   anvil
   ```

2. In a second terminal, deploy with one of those private keys:

   ```shell
   forge script script/Deploy.s.sol --rpc-url http://127.0.0.1:8545 --private-key <private_key> --broadcast
   ```

3. Talk to the deployed contract with `cast`, using the address the script printed:

   ```shell
   cast send <contract_address> "setLuckyNumber(uint256)" 7 --rpc-url http://127.0.0.1:8545 --private-key <private_key>
   cast call <contract_address> "getLuckyNumber()(uint256)" --rpc-url http://127.0.0.1:8545
   ```

The script deploys the simple contract. To deploy another one, change the import in
[`script/Deploy.s.sol`](script/Deploy.s.sol).
`LuckyNumberOwnable.sol` also needs a minimum payment, so change `new LuckyNumber()` to
something like `new LuckyNumber(0.01 ether)`.

## Learn more

- Foundry Book: https://book.getfoundry.sh/
- Solidity documentation: https://docs.soliditylang.org/
