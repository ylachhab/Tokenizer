# Basic Ylachhab42 Token Usage Guide

This document provides instructions on how to interact with the basic version of the Ylachhab42 Token using Remix IDE.

## Contract Information

**Token Name**: Ylachhab42  
**Token Symbol**: YL42  
**Decimals**: 18  
**Network**: Sepolia Testnet  
**Contract Address**: `0x177A0ADDDc92a88AAfCb291dF93C62b8E3CDCdDC`  
**Block Explorer**: https://sepolia.etherscan.io/address/0x177A0ADDDc92a88AAfCb291dF93C62b8E3CDCdDC  

## Reading Token Information

### Basic Token Details

1. In the deployed contract interface, click the following read functions:
   - `name()` - Returns "Ylachhab42"
   - `symbol()` - Returns "YL42"
   - `decimals()` - Returns 18
   - `totalSupply()` - Returns your initial supply with 18 decimals (e.g., 1000000000000000000000000 for 1M tokens)

### Checking Balances

1. Find the `balanceOf` function in the contract interface
2. Enter an address to check (e.g., your wallet address)
3. Click "call"
4. The result shows the balance in wei (divide by 10^18 to get the token amount)

**Example**:
- If result is `1000000000000000000000000`, that equals 1,000,000 YL42 tokens

## Transferring Tokens

### Simple Transfer

1. Find the `transfer` function
2. Enter the following parameters:
   - `to`: The recipient's address (e.g., `0x1234...5678`)
   - `amount`: The number of tokens to send (in wei)
     - Example: To send 10 tokens, enter: `10000000000000000000`
3. Click "transact"
4. Confirm the transaction in MetaMask

**Important**: Always use 18 decimals!
- 1 token = 1000000000000000000 wei

### Checking Transfer Results

1. After the transaction is confirmed, use `balanceOf` to verify:
   - Your new balance (should be reduced by the transferred amount)
   - The recipient's balance (should be increased by the transferred amount)

## Approvals and Delegated Transfers

### Approving Another Address to Spend Tokens

1. Find the `approve` function
2. Enter the following parameters:
   - `spender`: The address you want to authorize (e.g., a DEX contract)
   - `amount`: The maximum amount they can spend (in wei)
3. Click "transact"
4. Confirm the transaction in MetaMask

**Example**: To approve 50 tokens:
```
spender: 0xSpenderAddress
amount: 50000000000000000000
```

### Checking Allowances

1. Find the `allowance` function
2. Enter:
   - `owner`: Your address
   - `spender`: The address you approved
3. Click "call"
4. The result shows how many tokens the spender can transfer on your behalf

### Using TransferFrom (for approved spenders)

To use this function, the caller must be previously approved by the token owner:

1. Connect MetaMask with the spender's account
2. Find the `transferFrom` function
3. Enter:
   - `from`: The token owner's address
   - `to`: The recipient's address
   - `amount`: The number of tokens to transfer (in wei)
4. Click "transact"
5. Confirm the transaction in MetaMask

## Interacting with Events

### Viewing Transfer Events

After making transfers, you can view the events:

1. Go to the "Remix Transactions" panel at the bottom
2. Click on your transaction
3. Expand the "logs" section
4. You should see the `Transfer` event with:
   - `from`: Sender address (indexed)
   - `to`: Recipient address (indexed)
   - `value`: Amount transferred

### Viewing Approval Events

Similarly for approvals:

1. Find your approval transaction
2. Expand the "logs" section
3. View the `Approval` event with:
   - `owner`: Your address (indexed)
   - `spender`: Approved address (indexed)
   - `value`: Approved amount

## Adding Token to MetaMask

### Import Token

1. Open MetaMask
2. Make sure you're on Sepolia network
3. Scroll down and click "Import tokens"
4. Click "Custom token" tab
5. Enter:
   - Token contract address: Your deployed contract address
   - Token symbol: YL42 (auto-fills)
   - Token decimal: 18 (auto-fills)
6. Click "Add Custom Token"
7. Click "Import Tokens"

### View Balance in MetaMask

After importing, your token balance will display in MetaMask automatically!

## Common Issues and Troubleshooting

### Transaction Fails

If your transaction fails, check for these common issues:

- **Insufficient Token Balance**: Ensure you have enough tokens to transfer
  - Check with `balanceOf(yourAddress)`
- **Insufficient ETH**: You need ETH to pay for transaction gas
  - Keep at least 0.001 ETH in your wallet
- **Incorrect Amount Format**: Remember to use the correct number of decimals (18)
  - 1 token = 1000000000000000000 wei (with 18 zeros)
- **Approval Issues**: For `transferFrom`, make sure the allowance is sufficient
  - Check with `allowance(owner, spender)`

### Gas Settings

If transactions are stuck:

1. In MetaMask, check your gas settings
2. You may need to increase the gas price for faster confirmation
3. For large transfers or complex operations, you may need to increase the gas limit
4. On testnets, gas is usually not an issue - just wait a bit longer

## Contract Interaction Example

Here's a step-by-step example of a typical interaction flow:

### Example 1: Basic Transfer

1. **Deploy the contract** with initial supply 1,000,000
   - All tokens are minted to your address
2. **Check your balance** using `balanceOf(yourAddress)`
   - Should show 1000000000000000000000000 (1M tokens in wei)
3. **Transfer 100 tokens to a friend**:
   ```
   transfer("0xFriendAddress", 100000000000000000000)
   ```
4. **Verify the transfer**:
   - Check your balance: Should be 999,900 tokens
   - Check friend's balance: Should be 100 tokens

### Example 2: Using Approvals

1. **Approve an exchange to spend up to 200 tokens**:
   ```
   approve("0xExchangeAddress", 200000000000000000000)
   ```
2. **Check the allowance**:
   ```
   allowance(yourAddress, "0xExchangeAddress")
   ```
   - Should return 200000000000000000000
3. **The exchange can now transfer tokens from your account**:
   - Exchange calls: `transferFrom(yourAddress, recipientAddress, amount)`

### Example 3: Revoking Approval

If you want to remove approval:
```
approve("0xExchangeAddress", 0)
```
This sets allowance back to zero.

## Quick Reference

### Function Summary

| Function | Parameters | Action | Gas Required |
|----------|-----------|--------|--------------|
| `transfer` | to, amount | Send tokens | Low |
| `approve` | spender, amount | Allow spending | Low |
| `transferFrom` | from, to, amount | Transfer on behalf | Medium |
| `balanceOf` | account | Check balance | Free (read) |
| `allowance` | owner, spender | Check approval | Free (read) |
