// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract tectum is ERC20, Ownable {
    constructor(address initialOwner) ERC20("Tectum", "TET") Ownable(initialOwner) {
        _mint(initialOwner, 1_000_000 * 10 ** decimals()); // Initial supply to owner
    }

    function decimals() public pure override returns (uint8) {
        return 18;
    }

    // ✅ Mint function for crowdsale to call
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
