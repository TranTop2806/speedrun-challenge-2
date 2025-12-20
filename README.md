# 🚩 Challenge 2: Token Vendor

This project is a solution for Challenge 2 of SpeedRunEthereum. It demonstrates how to create an ERC20 token and a vending machine smart contract that allows users to buy and sell tokens using ETH.

## 🔗 Links
- **Live Demo (Frontend):** https://nextjs-mjzyv34pv-tranvananhthu280604-gmailcoms-projects.vercel.app
- **Vendor Contract (Sepolia):** https://sepolia.etherscan.io/address/0xD51163aFec2E290777bdCe85691a57814EA1B66E#code
- **Token Contract (Sepolia):** https://sepolia.etherscan.io/address/0xDC9887c1eE674ED2c081B0b146aDfdd7eb70815b#code

## 🛠 Tech Stack
- **Solidity** (Smart Contracts)
- **Scaffold-ETH 2** (React, NextJS, Wagmi, Hardhat)
- **OpenZeppelin** (ERC20, Ownable standards)

## 🧩 Key Features
1.  **YourToken (ERC20):**
    -   Symbol: GLD
    -   Initial Supply: 1000 Tokens (Minted directly to the Vendor).
2.  **Vendor Contract:**
    -   **Buy Tokens:** Users can send ETH to buy tokens (Rate: 1 ETH = 100 Tokens).
    -   **Sell Tokens:** Users can sell tokens back to the Vendor to retrieve ETH (Requires `Approve` pattern).
    -   **Withdraw:** The owner can withdraw accumulated ETH from the contract.

## 🏃‍♂️ How to Run Locally

Prerequisites: Node.js (>= v18.17), Yarn, Git.

### 1. Clone the repository & Install dependencies
```bash
git clone [https://github.com/TranTop2806/speedrun-challenge-2.git](https://github.com/TranTop2806/speedrun-challenge-2.git)
cd speedrun-challenge-2
yarn install
```
### 2. Start the Local Blockchain
Open a new terminal window and run:

```bash
yarn chain
```
> Keep this terminal running. It simulates a local Ethereum network.

### 3. Deploy Smart Contracts
Open a second terminal window and run:

```bash
yarn deploy
```
This command compiles the contracts and deploys them to the local network created in Step 2. It also funds the Vendor with tokens.

### 4. Start the Frontend
Open a third terminal window and run:
```bash
yarn start
```
Access the app at: http://localhost:3000

### How to Test (User Guide)
Once the app is running on localhost:

#### Get Funds:

Click the Faucet button in the top-right corner to grab some local test ETH.

Or click the wallet icon and select "Faucet" if using a Burner Wallet.

#### Buy Tokens:

Go to the "Token Vendor" tab.

Enter an amount of tokens to buy (e.g., 100).

Click Buy Tokens.

Observe: Your token balance increases, and ETH balance decreases.

#### Sell Tokens (The Approve Pattern):

Enter an amount of tokens to sell (e.g., 50).

Step 1: Click Approve (Allows the Vendor contract to access your tokens). Wait for the transaction to confirm.

Step 2: Click Sell Tokens.

Observe: Your token balance decreases, and you receive ETH back.

Withdraw (Owner Only):

Go to the Debug Contracts tab.

Select the Vendor contract.

Find the withdraw function and click Send.

Note: This only works if the caller is the owner of the contract.

⚠️ Troubleshooting
"Nonce too high" or Transaction stuck: If you restart yarn chain, you must reset your Metamask account (Settings > Advanced > Clear activity tab data) or simply run:

```bash
yarn deploy --reset
```
Approve/Sell fails: Make sure you have enough ETH for gas fees and that you clicked "Approve" before clicking "Sell".