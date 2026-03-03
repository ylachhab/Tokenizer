# Ylachhab42 Token Project

## Project Overview
This project implements an ERC20 token on the Ethereum blockchain with the name "Ylachhab42" (ticker: YL42), fulfilling the requirement to include "42" in the token name.

## Technical Choices

### Platform Selection Rationale

**Why Ethereum over BNB Chain?**
- More mature ecosystem and documentation
- Better educational resources for learning
- Stronger community support for troubleshooting
- Sepolia testnet is reliable and well-documented
- OpenZeppelin contracts are primarily designed for Ethereum
- Industry standard for token development

**Why ERC20 over other standards?**
- Most widely adopted token standard
- Maximum compatibility with wallets and exchanges
- Extensive security audits and battle-tested
- Clear and simple standard to implement and understand

### Smart Contract Language
- **Language**: Solidity ^0.8.20
- **Reason**: Industry standard for Ethereum smart contracts with built-in overflow protection and extensive documentation.

### Framework & Tools
- **OpenZeppelin Contracts**: Used for secure, audited ERC20 implementation
- **Development Tools**: Compatible with Remix, Hardhat, or Truffle

## Project Structure

```
.
├── README.md
├── code/
│   ├── Ylachhab42.sol (Mandatory)
│   └── Ylachhab42Multisig.sol (Bonus)
├── deployment/
│   └── deployment-guide.md
└── documentation/
    ├── user-guide.md
```

## Implementations

### Mandatory Part: Ylachhab42.sol
- Simple ERC20 token
- Initial supply minted to deployer
- Standard transfer, approve, and allowance functions
- Token Name: "Ylachhab42"
- Token Symbol: "YL42"

### Bonus Part: Ylachhab42Multisig.sol
- ERC20 token with multisignature control
- Requires multiple owner approvals for transfers
- Enhanced security for high-value transactions
- Reentrancy protection
- Features:
  - Multiple owners
  - Configurable confirmation threshold
  - Transaction proposal system
  - Confirmation/revocation mechanism

## Deployment Information

### Basic Token (Mandatory Part)
**Token Name**: Ylachhab42  
**Token Symbol**: YL42  
**Decimals**: 18  
**Network**: Sepolia Testnet  
**Chain ID**: 11155111  
**Contract Address**: `0x177A0ADDDc92a88AAfCb291dF93C62b8E3CDCdDC`  
**Block Explorer**: https://sepolia.etherscan.io/address/0x177A0ADDDc92a88AAfCb291dF93C62b8E3CDCdDC  

### Multisig Token (Bonus Part)
**Token Name**: Ylachhab42  
**Token Symbol**: YL42  
**Decimals**: 18  
**Network**: Sepolia Testnet  
**Chain ID**: 11155111  
**Contract Address**: `0xE93228002C7d4906e460b9078Dc4b533434584c7`  
**Block Explorer**: https://sepolia.etherscan.io/address/0xE93228002C7d4906e460b9078Dc4b533434584c7 
**Number of Owners**: [e.g., 3]  
**Required Confirmations**: [e.g., 2]  

## Security Architecture

### Basic Token (Ylachhab42.sol)
- **No special ownership**: Standard ERC20 with no admin functions
- **Immutable supply**: Total supply is fixed at deployment
- **No minting/burning**: Once deployed, supply cannot be changed
- **Standard privileges**: Any token holder can transfer their own tokens
- **OpenZeppelin base**: Uses audited, secure implementation

### Multisig Token (Ylachhab42Multisig.sol)
- **Distributed ownership**: Multiple owners share control
- **Threshold signatures**: Requires M-of-N confirmations
- **No single point of failure**: One compromised key cannot drain funds
- **Proposal system**: All transfers require approval workflow
- **Privileges**:
  - Only owners can: submit, confirm, revoke, execute transfers
  - Anyone can: read transaction state, check balances
  - Contract holds all tokens initially (cannot be stolen by single owner)

## Security Considerations

1. **No real money used**: Only testnet deployments (Sepolia)
2. **No private keys in repository**: Never commit wallet keys or API credentials
3. **Ownership control**: Clear ownership structure with explicit privileges
4. **Multisig protection**: Bonus implementation requires multiple approvals
5. **Audited base**: Uses OpenZeppelin contracts (industry-standard security)
6. **Reentrancy guard**: Protection against reentrancy attacks in multisig version
7. **Overflow protection**: Solidity 0.8.x built-in SafeMath

## License
MIT License