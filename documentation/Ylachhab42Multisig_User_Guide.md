# Ylachhab42Multisig Token Usage Guide

This document provides instructions on how to interact with the multisig version of the Ylachhab42 Token using Remix IDE.

## Contract Information

**Token Name**: Ylachhab42  
**Token Symbol**: YL42  
**Decimals**: 18  
**Total Supply**: 100,000 YL42  
**Network**: Sepolia Testnet  
**Contract Address**: `0xE93228002C7d4906e460b9078Dc4b533434584c7`  
**Block Explorer**: https://sepolia.etherscan.io/address/0xE93228002C7d4906e460b9078Dc4b533434584c7  
**Number of Owners**: [e.g., 3]  
**Required Confirmations**: [e.g., 2]  

## Understanding the Multisig System

This token requires **multiple owners to approve** before tokens can be transferred. 

**Example Configuration**: 2-of-3 Multisig
- 3 owners total
- 2 must approve each transfer
- Any owner can submit proposals
- Any owner can execute approved proposals

## Reading Token Information

### Basic Token Details

1. In the deployed contract interface, click the following read functions:
   - `name()` - Returns "Ylachhab42"
   - `symbol()` - Returns "YL42"
   - `decimals()` - Returns 18
   - `totalSupply()` - Returns 100000000000000000000000 (100,000 tokens with 18 decimals)
   - `INITIAL_SUPPLY()` - Returns the same (constant)

### Checking Multisig Configuration

1. **View all owners**:
   - Click `getOwners()`
   - Returns array of owner addresses
   
2. **Check confirmation requirement**:
   - Click `numConfirmationsRequired`
   - Shows how many confirmations needed (e.g., 2 for 2-of-3)

3. **Verify owner status**:
   - Find `isOwner` function
   - Enter an address
   - Click "call"
   - Returns `true` if address is an owner

### Checking Balances

1. Find the `balanceOf` function
2. Enter an address to check
3. Click "call"
4. The result shows balance in wei

**Check contract's own balance**:
- Use `balanceOf(contractAddress)`
- Initially shows 100,000 tokens (all tokens start in contract)

## Multisig Workflow: Submitting Transfers

### Step 1: Submit a Transfer Proposal

**Requirements**: You must be an owner

1. Find the `submitTransfer` function
2. Enter parameters:
   - `to`: Recipient's address
   - `amount`: Amount in wei (e.g., `1000000000000000000` for 1 token)
3. Click "transact"
4. Confirm in MetaMask
5. **Note the transaction index** (will be 0 for first, 1 for second, etc.)

**Example**:
```
to: 0x1234567890123456789012345678901234567890
amount: 10000000000000000000
```
This creates transaction #0 to send 10 tokens.

### Step 2: View Pending Transaction

1. Find `getTransactionCount` function
2. Click "call" to see total number of transactions
3. Use `getTransaction` function:
   - Enter `_txIndex`: 0 (or your transaction number)
   - Click "call"
4. You'll see:
   - `to`: Recipient address
   - `amount`: Transfer amount
   - `executed`: `false` (not executed yet)
   - `numConfirmations`: Number of confirmations so far

## Confirming Transactions

### Step 3: Confirm as First Owner

**Requirements**: You must be an owner who hasn't confirmed yet

1. Find `confirmTransaction` function
2. Enter `_txIndex`: 0 (or your transaction number)
3. Click "transact"
4. Confirm in MetaMask
5. Transaction is now confirmed by you

**Verify confirmation**:
- Call `getTransaction(0)` again
- `numConfirmations` should increase by 1

### Step 4: Confirm as Second Owner

**Important**: Switch to a different owner account!

1. In MetaMask, **switch to another owner's account**
2. Make sure you're connected to the same contract
3. Find `confirmTransaction` function
4. Enter `_txIndex`: 0
5. Click "transact"
6. Confirm in MetaMask

**Check status**:
- Call `getTransaction(0)`
- If you have 2-of-3 multisig and 2 confirmations, you can now execute!

### Checking Confirmation Status

1. Use `isConfirmed` function:
   - Enter `_txIndex`: 0
   - Enter owner address
   - Click "call"
   - Returns `true` if that owner confirmed

## Executing Approved Transactions

### Step 5: Execute the Transaction

**Requirements**: 
- Transaction has enough confirmations (≥ `numConfirmationsRequired`)
- Transaction not already executed
- You must be an owner (any owner can execute)

1. Find `executeTransaction` function
2. Enter `_txIndex`: 0
3. Click "transact"
4. Confirm in MetaMask
5. Tokens are now transferred!

**Verify execution**:
- Call `getTransaction(0)`
- `executed` should now be `true`
- Check recipient's balance with `balanceOf(recipientAddress)`

## Advanced Operations

### Revoking Your Confirmation

If you change your mind before execution:

1. Find `revokeConfirmation` function
2. Enter `_txIndex`: 0
3. Click "transact"
4. Confirm in MetaMask
5. Your confirmation is removed

**Requirements**:
- You must have previously confirmed
- Transaction not yet executed

### Managing Multiple Pending Transactions

You can have multiple transactions pending at once:

**Transaction 0**: Send 10 tokens to Alice (1/2 confirmations)
**Transaction 1**: Send 20 tokens to Bob (0/2 confirmations)
**Transaction 2**: Send 5 tokens to Carol (2/2 confirmations, ready to execute)

Each transaction is independent and tracked by its index.

## Viewing Transaction History

### Get Total Transaction Count

```
getTransactionCount()
```
Returns total number of submitted transactions (including executed ones).

### View Specific Transaction

```
getTransaction(5)  // Replace 5 with your transaction index
```
Returns all details about transaction #5.


## Interacting with Events

### Transfer Events

When a transaction is executed:

1. Go to "Remix Transactions" panel
2. Find the `executeTransaction` transaction
3. Expand "logs"
4. You'll see:
   - `ExecuteTransaction` event (from multisig)
   - `Transfer` event (from ERC20)

### Confirmation Events

When confirming:
1. Find your `confirmTransaction` transaction
2. View the `ConfirmTransaction` event with:
   - `owner`: Your address
   - `txIndex`: Transaction number

### Submission Events

When submitting:
1. Find your `submitTransfer` transaction
2. View the `SubmitTransaction` event with:
   - `owner`: Submitter address
   - `txIndex`: New transaction number
   - `to`: Recipient
   - `amount`: Transfer amount

## Complete Workflow Example

### Scenario: Transfer 50 YL42 tokens to Alice

**Configuration**: 2-of-3 multisig
**Owners**: Bob, Carol, Dave

#### Step-by-Step

1. **Bob submits the transfer**:
   ```
   submitTransfer("0xAliceAddress", 50000000000000000000)
   ```
   - Transaction #0 created
   - Bob is auto-counted as first confirmation (in some implementations)

2. **Check pending status**:
   ```
   getTransaction(0)
   ```
   - Shows: to=Alice, amount=50 tokens, executed=false, confirmations=0 or 1

3. **Carol confirms**:
   ```
   // Switch MetaMask to Carol's account
   confirmTransaction(0)
   ```
   - Confirmation count increases

4. **Dave confirms** (if needed):
   ```
   // Switch MetaMask to Dave's account
   confirmTransaction(0)
   ```
   - Now have 2/2 confirmations (threshold met!)

5. **Any owner executes**:
   ```
   executeTransaction(0)
   ```
   - Tokens sent to Alice!
   - Transaction marked as executed

6. **Verify transfer**:
   ```
   balanceOf("0xAliceAddress")
   ```
   - Should show 50 tokens

## Quick Reference

### Multisig Functions

| Function | Parameters | Access | Action |
|----------|-----------|--------|--------|
| `submitTransfer` | to, amount | Owners only | Create proposal |
| `confirmTransaction` | txIndex | Owners only | Approve proposal |
| `revokeConfirmation` | txIndex | Owners only | Remove approval |
| `executeTransaction` | txIndex | Owners only | Execute approved |
| `getTransaction` | txIndex | Anyone | View details |
| `getTransactionCount` | - | Anyone | Count transactions |
| `getOwners` | - | Anyone | List owners |
| `isOwner` | address | Anyone | Check owner status |
| `isConfirmed` | txIndex, address | Anyone | Check if confirmed |

### Transaction States

| State | Confirmations | Can Confirm? | Can Execute? | Can Revoke? |
|-------|---------------|--------------|--------------|-------------|
| Pending | < required | ✓ Yes | ✗ No | ✓ Yes |
| Ready | ≥ required | ✓ Yes | ✓ Yes | ✓ Yes |
| Executed | Any | ✗ No | ✗ No | ✗ No |