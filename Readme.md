# ⛓ LandChain — Blockchain Land Registry

> *"We prevent land fraud by creating a transparent, tamper-proof ownership history on blockchain."*

![Ethereum](https://img.shields.io/badge/Ethereum-Sepolia_Testnet-3C3C3D?style=flat&logo=ethereum)
![Solidity](https://img.shields.io/badge/Solidity-0.8.19-363636?style=flat&logo=solidity)
![License](https://img.shields.io/badge/License-MIT-green?style=flat)

---

## 🎯 Problem

Land fraud is one of India's most persistent legal issues:

- Same land sold to multiple buyers simultaneously
- Fake ownership documents created and used fraudulently
- No single tamper-proof source of truth for land records
- Citizens forced to trust intermediaries with no way to verify independently

## 🔗 Why Blockchain?

| Traditional System | LandChain |
|---|---|
| Centralized database — can be tampered | Immutable on-chain records |
| Paper documents — easy to fake | Cryptographic ownership proof |
| Requires middlemen to verify | Anyone can verify instantly |
| Data can be deleted | Permanent — lives on blockchain forever |
| Trust in authority required | Trustless — math enforces the rules |

---

## ✨ Features

- **⛓ On-Chain Registration** — Every land parcel gets a unique ID stored permanently on Ethereum Sepolia
- **🔄 Ownership Transfer** — Simulate real property sales with cryptographic signatures via MetaMask
- **🚨 Fraud Detection** — Smart contract blocks duplicate registrations and fake ownership transfers automatically
- **🔍 Verify Ownership** — Anyone can look up any land ID and see the full ownership history
- **📲 QR Code** — Each parcel gets a scannable QR code containing verified ownership data
- **🗺 Map View** — Visual India map showing all registered parcels with animated pins
- **🌙☀️ Dark / Light Theme** — Fully responsive, works on mobile and desktop
- **🔗 Etherscan Links** — Every transaction links to the real Sepolia blockchain explorer

---

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| Smart Contract | Solidity 0.8.19 |
| Blockchain Network | Ethereum Sepolia Testnet |
| Frontend | HTML, CSS, Vanilla JavaScript |
| Blockchain Library | ethers.js v6 |
| Wallet | MetaMask |
| QR Code | qrcode.js |
| IDE for Deploy | Remix IDE |

---

## 🚀 Quick Start

### Prerequisites
- [MetaMask](https://metamask.io) browser extension installed
- Chrome or Brave browser
- Free Sepolia ETH from a faucet (for gas fees)

### Step 1 — Get Free Sepolia ETH
Visit [sepoliafaucet.com](https://sepoliafaucet.com) → paste your MetaMask wallet address → receive test ETH.

### Step 2 — Deploy the Smart Contract
1. Open [remix.ethereum.org](https://remix.ethereum.org)
2. Create a new file → paste contents of `LandRegistry.sol`
3. Compiler tab → select version `0.8.19` → click **Compile**
4. Deploy tab → Environment: **Injected Provider - MetaMask**
5. Switch MetaMask to **Sepolia** testnet
6. Click **Deploy** → confirm in MetaMask
7. Copy the deployed contract address

### Step 3 — Run the Frontend
1. Open `index.html` using **VS Code Live Server** (not directly from file — MetaMask requires `http://`)
2. Go to the **⚙ Setup tab**
3. Paste your contract address → click **Save**
4. Click **Connect MetaMask** → approve

You're live on the blockchain. ✅

---

## 📋 How to Use

### Register a Land Parcel
1. Go to **Registry tab**
2. Fill in Land ID, your name, location, area
3. Click **Register on Blockchain**
4. Approve the MetaMask transaction
5. Wait ~15 seconds for block confirmation

### Transfer Ownership
1. Go to **Registry tab** → Transfer section
2. Enter Land ID, new owner's wallet address and name
3. Click **Transfer Ownership**
4. You must be the current owner — MetaMask signs the transaction

### Verify Ownership
1. Go to **Verify tab**
2. Enter any Land ID
3. See current owner, full history, and QR code
4. No MetaMask needed — this is a free read operation

### Trigger Fraud Detection (Demo)
1. Register a land parcel e.g. `MH-PUNE-2024-001`
2. Try registering the same ID again
3. Smart contract blocks it → **FRAUD BLOCKED** message appears
4. Check **Fraud Alerts tab** for the logged attempt

---

## 📁 Project Structure

```
LandChain/
├── index.html          # Full frontend — UI + ethers.js blockchain integration
└── LandRegistry.sol    # Solidity smart contract — deploy this on Remix
```

---

## 📜 Smart Contract

**Contract:** `LandRegistry.sol`  
**Network:** Ethereum Sepolia Testnet  
**Compiler:** Solidity `^0.8.19`

### Key Functions

| Function | Type | Description |
|---|---|---|
| `registerLand()` | Write | Register a new land parcel on-chain |
| `transferOwnership()` | Write | Transfer land to a new wallet |
| `getLand()` | Read (free) | Get full details of a parcel |
| `getHistory()` | Read (free) | Get full ownership transfer history |
| `getFraudLogs()` | Read (free) | Get all blocked fraud attempts |
| `getStats()` | Read (free) | Get total parcels, transfers, fraud count |

### Events Emitted

```solidity
event LandRegistered(string landId, address owner, string ownerName, ...)
event OwnershipTransferred(string landId, address from, address to, ...)
event FraudAttempted(string landId, address attacker, string reason, ...)
```

---

## 🔒 Fraud Prevention

The smart contract automatically blocks:

1. **Duplicate Registration** — If a Land ID already exists, the transaction reverts with `FRAUD BLOCKED: Land already registered`. The attempt is logged on-chain permanently.

2. **Fake Ownership Transfer** — If the caller's wallet doesn't match the registered owner, the transaction reverts with `FRAUD BLOCKED: You are not the owner`. Even the contract developer cannot override this.

---

## 🌐 Deploying to GitHub Pages

To share with judges or teammates:

1. Create a new GitHub repository e.g. `LandChain`
2. Upload `index.html` to the root
3. Go to **Settings → Pages → Source → Deploy from branch → main → / (root)**
4. Wait 2–3 minutes
5. Share your URL: `https://yourusername.github.io/LandChain/`

> **Tip:** Before uploading, hardcode your contract address in `index.html` so visitors see live data immediately without any setup.

---

## ⚠️ Important Notes

- This uses **Sepolia testnet** — all ETH is fake test money, not real cryptocurrency
- Data on Sepolia is permanent but this is a test network used for development
- For production use, deploy on Ethereum Mainnet or Polygon with a proper audit
- MetaMask is only required for write operations (Register / Transfer) — read operations are free and public

---

## 🏆 Hackathon Pitch

> *"LandChain prevents land fraud by creating a transparent, tamper-proof ownership history on blockchain. Every registration is a cryptographically signed, immutable transaction. Fraud is blocked not by an if-statement — but by smart contract law running on thousands of nodes worldwide. Even the developer cannot override it."*

---

## 👥 Team

Built for the **Land Related Scams** problem statement.

---

## 📄 License

MIT License — free to use, modify, and distribute.
