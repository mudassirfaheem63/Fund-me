// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title FundMe — Assignment 03
/// @notice Log ETH contribute karte hain, har address ki contribution
///         record hoti hai, aur sirf owner saara fund withdraw kar sakta hai.
contract FundMe {
    address public immutable owner;

    // Har address ne kul kitna ETH diya.
    mapping(address => uint256) public contributions;

    address[] private contributors;
    mapping(address => bool) private hasContributed;

    event Funded(address indexed contributor, uint256 amount);
    event Withdrawn(address indexed owner, uint256 amount);

    error NotOwner();
    error NoEthSent();
    error WithdrawFailed();

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    /// @notice ETH contribute karo. Remix mein upar "Value" box mein
    ///         amount likh kar ye function call karna hai.
    function fund() public payable {
        if (msg.value == 0) revert NoEthSent();
        contributions[msg.sender] += msg.value;
        if (!hasContributed[msg.sender]) {
            hasContributed[msg.sender] = true;
            contributors.push(msg.sender);
        }
        emit Funded(msg.sender, msg.value);
    }

    // Seedha ETH bhejne par bhi fund() chal jayega.
    receive() external payable {
        fund();
    }

    /// @notice Sirf owner: saara balance owner ko bhej do aur
    ///         contributions ka record saaf kar do.
    function withdraw() public onlyOwner {
        uint256 amount = address(this).balance;
        for (uint256 i = 0; i < contributors.length; i++) {
            contributions[contributors[i]] = 0;
            hasContributed[contributors[i]] = false;
        }
        delete contributors;

        (bool success,) = payable(owner).call{value: amount}("");
        if (!success) revert WithdrawFailed();
        emit Withdrawn(owner, amount);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function getContributorCount() public view returns (uint256) {
        return contributors.length;
    }
}
