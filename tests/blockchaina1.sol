// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EthPayment {
    address public contractOwner;

    constructor() {
        contractOwner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == contractOwner, "Access denied: not owner");
        _;
    }

    function sendEth(address payable _to, uint256 _amount) external onlyOwner {
        require(address(this).balance >= _amount, "Not enough balance");
        (bool sent, ) = _to.call{value: _amount}("");
        require(sent, "ETH transfer failed");
    }

    // Fallback to receive Ether
    receive() external payable {}
}
