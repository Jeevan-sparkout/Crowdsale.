const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying contract with address:", deployer.address);

  const Token = await ethers.getContractFactory("usdt");
  const token = await Token.deploy(deployer.address);  // 👈 pass initialOwner

 const _token= await token.waitForDeployment();
  console.log("Token deployed to:", _token.target);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
