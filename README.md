# Tokenizer

A Solidity learning project for the 42 Network. It contains a standard
token contract and a second implementation with a multisignature
workflow.

| Implementation | Source | Usage |
| --- | --- | --- |
| Standard | [Ylachhab42.sol](code/Ylachhab42.sol) | [Token user guide](documentation/Ylachhab42_Token_User_Guide.md) |
| Multisignature | [Ylachhab42Multisig.sol](code/Ylachhab42Multisig.sol) | [Multisignature user guide](documentation/Ylachhab42Multisig_User_Guide.md) |

Follow the [common deployment guide](deployment/Common_Deployment.md)
using a dedicated test network and wallet. Compile the chosen contract
with its declared Solidity version and resolve its OpenZeppelin imports.
For the multisignature version, the user guide documents the approval
flow and the distinct signer roles.
