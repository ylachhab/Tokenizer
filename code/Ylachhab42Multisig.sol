// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title Ylachhab42Multisig - An ERC20 token with multisignature control.
 * @dev This contract extends ERC20 and requires multiple approvals for token transfers.
 */
contract Ylachhab42Multisig is ERC20 {
    // ========== TOKEN CONFIGURATION ==========
    uint256 public constant INITIAL_SUPPLY = 100_000 * 10**18; // Initial supply: 100k tokens

    // ========== MULTISIG VARIABLES ==========
    address[] public owners;
    mapping(address => bool) public isOwner;
    uint256 public numConfirmationsRequired;

    // Transaction structure for pending transfers
    struct Transaction {
        address to;
        uint256 amount;
        bool executed;
        uint256 numConfirmations;
    }

    mapping(uint256 => mapping(address => bool)) public isConfirmed;
    Transaction[] public transactions;

    // ========== EVENTS ==========
    event SubmitTransaction(address indexed owner, uint256 indexed txIndex, address indexed to, uint256 amount);
    event ConfirmTransaction(address indexed owner, uint256 indexed txIndex);
    event RevokeConfirmation(address indexed owner, uint256 indexed txIndex);
    event ExecuteTransaction(address indexed owner, uint256 indexed txIndex);

    // ========== MODIFIERS ==========
    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not an owner");
        _;
    }

    modifier txExists(uint256 _txIndex) {
        require(_txIndex < transactions.length, "Transaction does not exist");
        _;
    }

    modifier notExecuted(uint256 _txIndex) {
        require(!transactions[_txIndex].executed, "Transaction already executed");
        _;
    }

    modifier notConfirmed(uint256 _txIndex) {
        require(!isConfirmed[_txIndex][msg.sender], "Transaction already confirmed");
        _;
    }

    // ========== CONSTRUCTOR ==========
    constructor(address[] memory _owners, uint256 _numConfirmationsRequired) 
        ERC20("Ylachhab42", "YL42") 
    {
        require(_owners.length > 0, "At least 1 owner required");
        require(
            _numConfirmationsRequired > 0 &&
            _numConfirmationsRequired <= _owners.length,
            "Invalid confirmations requirement"
        );

        for (uint256 i = 0; i < _owners.length; i++) {
            address owner = _owners[i];
            require(owner != address(0), "Invalid owner address");
            require(!isOwner[owner], "Duplicate owner detected");

            isOwner[owner] = true;
            owners.push(owner);
        }

        numConfirmationsRequired = _numConfirmationsRequired;
        
        // Mint initial supply to the contract
        _mint(address(this), INITIAL_SUPPLY);
    }

    // ========== MULTISIG FUNCTIONS ==========

    /**
     * @dev Submit a new transfer proposal
     */
    function submitTransfer(address to, uint256 amount) public onlyOwner {
        uint256 txIndex = transactions.length;
        transactions.push(Transaction({
            to: to,
            amount: amount,
            executed: false,
            numConfirmations: 0
        }));

        emit SubmitTransaction(msg.sender, txIndex, to, amount);
    }

    /**
     * @dev Confirm a pending transaction
     */
    function confirmTransaction(uint256 _txIndex) 
        public 
        onlyOwner 
        txExists(_txIndex) 
        notExecuted(_txIndex) 
        notConfirmed(_txIndex) 
    {
        Transaction storage transaction = transactions[_txIndex];
        transaction.numConfirmations += 1;
        isConfirmed[_txIndex][msg.sender] = true;

        emit ConfirmTransaction(msg.sender, _txIndex);
    }

    /**
     * @dev Revoke confirmation
     */
    function revokeConfirmation(uint256 _txIndex)
        public
        onlyOwner
        txExists(_txIndex)
        notExecuted(_txIndex)
    {
        require(isConfirmed[_txIndex][msg.sender], "Transaction not confirmed");
        
        Transaction storage transaction = transactions[_txIndex];
        transaction.numConfirmations -= 1;
        isConfirmed[_txIndex][msg.sender] = false;
        
        emit RevokeConfirmation(msg.sender, _txIndex);
    }

    /**
     * @dev Execute a transaction after enough confirmations
     */
    function executeTransaction(uint256 _txIndex) 
        public 
        onlyOwner 
        txExists(_txIndex) 
        notExecuted(_txIndex)
    {
        Transaction storage transaction = transactions[_txIndex];
        require(
            transaction.numConfirmations >= numConfirmationsRequired,
            "Insufficient confirmations"
        );

        transaction.executed = true;
        _transfer(address(this), transaction.to, transaction.amount);

        emit ExecuteTransaction(msg.sender, _txIndex);
    }

    // ========== VIEW FUNCTIONS ==========
    
    function getOwners() public view returns (address[] memory) {
        return owners;
    }
    
    function getTransactionCount() public view returns (uint256) {
        return transactions.length;
    }
    
    function getTransaction(uint256 _txIndex)
        public
        view
        returns (
            address to,
            uint256 amount,
            bool executed,
            uint256 numConfirmations
        )
    {
        Transaction storage transaction = transactions[_txIndex];
        return (
            transaction.to,
            transaction.amount,
            transaction.executed,
            transaction.numConfirmations
        );
    }

}