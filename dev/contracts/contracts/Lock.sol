// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

/// @dev Baseline contract for Hardhat compile/test smoke; replace with Spot3 custody logic.
contract Lock {
    uint256 public immutable unlockTime;
    address payable public owner;

    event Withdrawal(uint256 amount, uint256 when);

    error Unauthorized();
    error NotYetUnlocked();

    constructor(uint256 _unlockTime) payable {
        require(block.timestamp < _unlockTime, "Unlock time must be in future");
        unlockTime = _unlockTime;
        owner = payable(msg.sender);
    }

    function withdraw() external {
        if (msg.sender != owner) revert Unauthorized();
        if (block.timestamp < unlockTime) revert NotYetUnlocked();

        emit Withdrawal(address(this).balance, block.timestamp);
        owner.transfer(address(this).balance);
    }
}
