# Common Deployment Instructions

These instructions apply to both Basic and Multisig versions of Ylachhab42 Token.

## Prerequisites

### 1. Web Browser
- Chrome or Firefox recommended

### 2. Wallet Setup
- **Install MetaMask** or similar Ethereum wallet extension
- **Add Sepolia Testnet**:
  - Network Name: Sepolia
  - RPC URL: https://rpc.sepolia.org
  - Chain ID: 11155111
  - Currency Symbol: ETH
  - Block Explorer: https://sepolia.etherscan.io

### 3. Test ETH
- Get free Sepolia ETH for gas fees:
  - [Sepolia Faucet 1](https://sepolia-faucet.pk910.de/#/)
  - [Sepolia Faucet 2](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)

## Common Steps

### 1. Access Remix IDE
1. Open your web browser and navigate to [Remix Ethereum IDE](https://remix.ethereum.org/)
2. You'll see the default workspace with some example files

### 2. Create Contract File
1. In the File Explorer panel (left side), click on the "contracts" folder
2. Create a new file:
   - For Basic Token: `Ylachhab42.sol`
   - For Multisig Token: `Ylachhab42Multisig.sol`

### 3. Add the Contract Code
1. Open your newly created `.sol` file
2. Copy and paste the token contract code from the `code/` folder in your repository

### 4. Compile the Contract
1. Click on the "Solidity Compiler" tab in the left sidebar (icon looks like "S")
2. Set compiler version:
   - For `Ylachhab42.sol`: Select **0.8.28**
   - For `Ylachhab42Multisig.sol`: Select **0.8.20** or higher
3. Click "Compile [YourContract].sol"
4. Check for the green checkmark ✓ indicating successful compilation
5. If there are errors, check the output panel and fix them

### 5. Connect Your Wallet
1. Click on the "Deploy & Run Transactions" tab (icon looks like an Ethereum logo)
2. In the "Environment" dropdown, select **Injected Provider - MetaMask**
3. MetaMask popup will appear - click "Connect"
4. Select the account you want to use for deployment
5. **Make sure you're connected to Sepolia Testnet** in MetaMask (check top of MetaMask window)

## Next Steps

Now continue with the specific deployment instructions for your chosen version:

- **For Basic Token (Mandatory)**: Proceed with [Ylachhab42_Token_Deployment.md](Ylachhab42_Token_Deployment.md)
- **For Multisig Token (Bonus)**: Proceed with [Ylachhab42Multisig_Token_Deployment .md](Ylachhab42Multisig_Token_Deployment%20.md)

## Verification (After Deployment)

### Method 1: Remix Etherscan Plugin (Recommended)

**Benefits**:
- Handles constructor arguments automatically
- Directly connects to your deployed contract
- No manual file uploads required

**Steps**:
1. In Remix, click on the "Plugin Manager" icon
2. Search for "Etherscan - Contract Verification"
3. Click "Activate"
4. Go to the Etherscan plugin tab
5. Enter your contract address
6. Click "Verify" - it will handle everything automatically!

### Method 2: Manual Etherscan Verification

**Steps**:
1. Note your contract address after deployment
2. Go to [Sepolia Etherscan](https://sepolia.etherscan.io/)
3. Search for your contract address
4. Click the "Contract" tab → "Verify and Publish"
5. Select:
   - Compiler type: Solidity (Single file)
   - Compiler version (must match exactly what you used in Remix!)
   - License: MIT
6. Copy and paste your contract code
7. For constructor arguments (if needed):
   - Click "Add Constructor Arguments"
   - Enter the ABI-encoded arguments
8. Complete the CAPTCHA
9. Click "Verify and Publish"

### After Verification

Once verified, you'll see:
- ✓ Green checkmark next to contract
- "Read Contract" and "Write Contract" tabs available
- Source code visible to everyone
- Contract is more trustworthy

## Important Notes

⚠️ **Never use real ETH (mainnet) for this project!**
✅ Always use testnets (Sepolia, Goerli, etc.)
📝 Save your contract address immediately after deployment
🔐 Keep your private key/seed phrase secure