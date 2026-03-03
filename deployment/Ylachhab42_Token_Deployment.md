# Ylachhab42 Token Deployment (Mandatory Part)

> **Prerequisites**: Complete all steps in [COMMON_DEPLOYMENT.md](COMMON_DEPLOYMENT.md) first!

## Contract Information

- **File**: `Ylachhab42.sol`
- **Type**: Standard ERC20 token
- **Token Name**: Ylachhab42
- **Token Symbol**: YL42
- **Decimals**: 18 (standard)

## Deployment Steps (After Common Setup)

### Step 1: Set Constructor Parameter

In the Deploy & Run Transactions tab, you'll see a field next to the orange "Deploy" button:

**INITIALSUPPLY** field:
- This is the total number of tokens to create
- The value will be automatically multiplied by 10^18 (wei)

**Important**: Don't add zeros manually! Just enter the human-readable number.

### Step 2: Deploy the Contract

1. Make sure you're still connected to Sepolia Testnet in MetaMask
2. Enter your desired initial supply (e.g., `1000000`)
3. Click the orange **Deploy** button
4. MetaMask popup will appear showing:
   - Gas fee estimate
   - Network: Sepolia
5. Review the details and click **Confirm**
6. Wait for the transaction to be mined (10-30 seconds)

### Step 3: Verify Deployment

Once deployed, you'll see your contract under "Deployed Contracts" section:

1. **Copy the contract address**: Click the copy icon next to the contract
2. **Check initial balance**: 
   - Expand your deployed contract
   - Find `balanceOf` function
   - Enter your wallet address
   - Click "call"
   - Should show your initial supply (with 18 zeros added)
3. **Check token info**:
   - Call `name()` → should return "Ylachhab42"
   - Call `symbol()` → should return "YL42"
   - Call `decimals()` → should return "18"
   - Call `totalSupply()` → should match your initial supply

### Step 4: Add Token to MetaMask

1. Open MetaMask
2. Make sure you're on Sepolia network
3. Scroll down and click "Import tokens"
4. Click "Custom token" tab
5. Paste your contract address
6. Token symbol (YL42) and decimals (18) will auto-fill
7. Click "Add Custom Token"
8. Click "Import Tokens"
9. You should now see your full token balance!

### Step 5: Test Basic Functionality

**Test a transfer**:
1. In Remix, under your deployed contract, find the `transfer` function
2. Enter:
   - `to`: Another address (can be a second MetaMask account)
   - `amount`: Small amount like `1000000000000000000` (1 token)
3. Click "transact"
4. Confirm in MetaMask
5. Check the recipient's balance using `balanceOf`

**Expected result**: Recipient should now have 1 token!


## Next Steps

Now that your basic YLachhab42 is deployed, refer to [Ylachhab42_Token_User_Guide.md](../documentation/Ylachhab42_Token_User_Guide.md) for instructions on how to use your token.
