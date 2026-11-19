# Charity Donation Tracking System

A blockchain-based charity donation tracking system built with Solidity, Hardhat, Web3.js, and a single-page HTML frontend.

## Features

- MetaMask wallet connection
- Single-page login flow
- Donor donation screen
- Admin institution registration and approval
- Public transparency dashboard
- Institution-wise donation totals
- Recent donation history
- Fund usage reporting by admin or institution wallet
- Hardhat tests for core smart contract behavior

## Login

- Admin: username `admin`, password `admin`
- Donor: use any other username/password
- Public dashboard: click `View Public Dashboard`

## Run Locally

Install dependencies first if needed:

```bash
npm install
```

Compile the contract:

```bash
npm run compile
```

Run tests:

```bash
npm test
```

Start a local Hardhat blockchain:

```bash
npm run node  ,npx hardhat node
```

In another terminal, deploy and seed sample institutions:

```bash
npm run deploy:local  ,npx hardhat run scripts/deploy.js --network localhost
```

The deploy script writes the deployed address and ABI to:

```text
charity-donation-frontend/contract-config.js
```

Then open:

```text
charity-donation-frontend/index.html
```

Make sure MetaMask is connected to the local Hardhat network at `http://127.0.0.1:8545`.

## Important Files

- `contracts/charityDonation.sol` - smart contract
- `scripts/deploy.js` - deployment and frontend config generation
- `charity-donation-frontend/index.html` - single-page frontend
- `charity-donation-frontend/contract-config.js` - generated contract address and ABI
- `test/CharityDonation.js` - contract tests