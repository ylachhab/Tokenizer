// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Ylachhab42 is ERC20 {
    constructor(uint256 initialSupply) ERC20("Ylachhab42", "YL4") {
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }
}