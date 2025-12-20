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

1. **Install Dependencies**
   ```bash
   yarn install