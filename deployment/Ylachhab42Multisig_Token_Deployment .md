# Ylachhab42Multisig Token Deployment (Bonus Part)

> **Prerequisites**: Complete all steps in [COMMON_DEPLOYMENT.md](COMMON_DEPLOYMENT.md) first!

## Contract Information

- **File**: `Ylachhab42Multisig.sol`
- **Type**: ERC20 token with multisignature control
- **Token Name**: Ylachhab42
- **Token Symbol**: YL42
- **Decimals**: 18
- **Fixed Supply**: 100,000 YL42 (minted to contract)

## What You'll Need

### Multiple Wallet Addresses
You need 2-5 addresses to act as multisig owners:
- Your own MetaMask address
- 2+ additional addresses (can create new MetaMask accounts or use friends' addresses)

**Example setup for 3 owners**:
```
Owner 1: 0x1 (You)
Owner 2: 0x2 (Second account)
Owner 3: 0x3 (Third account)
```

## Deployment Steps (After Common Setup)

### Step 1: Prepare Constructor Parameters

You'll need to provide **two parameters**:

#### Parameter 1: _owners (address[])
Array of owner addresses in this **exact format**:
```
["0x1","0x2","0x3"]
```

**Important formatting rules**:
- Square brackets `[ ]`
- Each address in quotes `"0x..."`
- All addresses must be valid checksummed addresses

#### Parameter 2: _numConfirmationsRequired (uint256)
Number of confirmations required to execute transactions.

**Examples**:
- For 2-of-3 multisig: Enter `2`
- For 3-of-5 multisig: Enter `3`
- For 2-of-2 multisig: Enter `2`

**Rule**: Must be > 0 and ≤ number of owners

### Step 2: Enter Parameters in Remix

1. In the Deploy & Run Transactions tab, expand the deployment section
2. You'll see two input fields:

**_OWNERS field**:
```
["0xYourAddress1","0xYourAddress2","0xYourAddress3"]
```
*(Replace with your actual addresses)*

**_NUMCONFIRMATIONSREQUIRED field**:
```
2
```
*(For 2-of-3 multisig)*

### Step 3: Deploy the Contract

1. Make sure you're connected to Sepolia Testnet
2. Double-check your owner addresses are correct
3. Double-check confirmation number is appropriate
4. Click the orange **Deploy** button
5. MetaMask popup appears - click **Confirm**
6. Wait for deployment (10-30 seconds)

### Step 4: Verify Deployment

Once deployed, verify everything is correct:

1. **Check owners**:
   - Find `getOwners` function
   - Click "call"
   - Should return your array of owners
   
2. **Check confirmation threshold**:
   - Find `numConfirmationsRequired`
   - Click to view
   - Should match what you entered

3. **Check token supply**:
   - Find `totalSupply`
   - Should show 100000000000000000000000 (100k tokens with 18 decimals)

4. **Check contract balance**:
   - Find `balanceOf`
   - Enter the contract's own address
   - Should show 100k tokens (contract holds all tokens initially)

## Common Issues

### Issue: "At least 1 owner required"
**Cause**: Owner array is empty or malformed
**Solution**: Check format: `["0xAddr1","0xAddr2"]` with quotes and no spaces

### Issue: "Invalid confirmations requirement"
**Cause**: Confirmation number is 0 or > number of owners
**Solution**: Set to value between 1 and number of owners

### Issue: "Duplicate owner detected"
**Cause**: Same address appears twice in owners array
**Solution**: Remove duplicate address

### Issue: "Not an owner"
**Cause**: Current MetaMask account is not in the owners list
**Solution**: Switch to an owner account in MetaMask

### Issue: "Insufficient confirmations"
**Cause**: Trying to execute before threshold reached
**Solution**: Get more owners to confirm first

### Issue: "Transaction already executed"
**Cause**: Trying to execute or confirm already-executed transaction
**Solution**: This transaction is done, create a new one

## Gas Costs

Estimated costs on Sepolia testnet:
- **Deployment**: ~0.002-0.004 testnet ETH (larger than basic)
- **Submit transfer**: ~0.0001 testnet ETH
- **Confirm**: ~0.00005 testnet ETH
- **Execute**: ~0.0001 testnet ETH
- **Full workflow (2-of-3)**: ~0.00025 testnet ETH

Keep at least **0.02 testnet ETH** for thorough testing.

## Understanding Multisig Configurations

| Configuration | Owners | Required | Use Case |
|---------------|--------|----------|----------|
| 2-of-2 | 2 | 2 | Partners, couples (both must agree) |
| 2-of-3 | 3 | 2 | Small team (majority) |
| 3-of-5 | 5 | 3 | Board of directors |
| 4-of-7 | 7 | 4 | Large committee |


## Security Reminders

⚠️ **Important Security Notes**:
- **Keep all owner private keys secure**
- If you lose access to too many owner accounts, funds are locked forever!
- Example: 2-of-3 multisig - if 2 owners lose keys, remaining 1 owner cannot execute
- **Test thoroughly on testnet before using on mainnet**
- Never share private keys, even with other owners

## Next Steps

Now that your basic Ylachhab42Multisig is deployed, refer to [Ylachhab42Multisig_User_Guide.md](../documentation/Ylachhab42Multisig_User_Guide.md) for instructions on how to use your token.