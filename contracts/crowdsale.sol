// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function approve(address from ,address to, uint amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to,uint  amount) external returns (bool);
}

interface IMintableToken {
    function mint(address to, uint256 amount) external;
    function transferOwnership(address newOwner) external;
}

contract MyCrowdsale {
    IERC20 public usdt;
    IMintableToken public token;
    address public owner;
    uint256 public rate; // e.g., 100 = 1 USDT = 100 TET

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address _usdt, address _token, uint256 _rate) {
        require(_usdt != address(0) && _token != address(0), "Zero address");
        require(_rate > 0, "Rate must be > 0");

        usdt = IERC20(_usdt);
        token = IMintableToken(_token);
        rate = _rate;
        owner = msg.sender;
    }

   function buyTokens(uint256 usdtAmount) external {
    require(usdtAmount > 0, "Amount must be > 0");
    usdt.transferFrom(msg.sender,address(this),usdtAmount);
    require(usdt.transferFrom(msg.sender, address(this), usdtAmount), "transferFrom failed");
    uint256 amountToMint = usdtAmount * rate * 1e12;
    token.mint(msg.sender, amountToMint);
}


    function withdrawUSDT(address to, uint256 amount) external onlyOwner {
        require(usdt.transfer(to, amount), "Withdraw failed");
    }

    function transferTokenOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Zero address");
        token.transferOwnership(newOwner);
    }

    receive() external payable {
        revert("Send USDT, not ETH");
    }

    fallback() external payable {
        revert("Invalid call");
    }
}
