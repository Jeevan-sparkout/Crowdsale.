const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();

  const Token = await hre.ethers.getContractFactory("tectum");
  const token = await Token.deploy(deployer.address); // Pass deployer address here
 const _token= await token.waitForDeployment();

  console.log("Tectum token deployed to:", _token.target);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
