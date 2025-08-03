// const hre = require("hardhat");

// async function main() {
//   const tectumAddress = "0xa977D3D2A03AE79621eedcf58DDA20ab069a7591";
//   const crowdsaleAddress = "0xYourCrowdsaleAddress";

//   const tectumToken = await hre.ethers.getContractAt("Tectum", tectumAddress);
//   const tx = await tectumToken.transferOwnership(crowdsaleAddress);
//   await tx.wait();

//   console.log("✅ Ownership transferred to Crowdsale:", crowdsaleAddress);
// }

// main().catch((error) => {
//   console.error(error);
//   process.exitCode = 1;
// });
const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();

  const usdtAddress = "0x1502cdA99D09Ca3036052509C7d722d9B0303eA0"; // Replace with actual USDT token address
  const tokenAddress = "0xfAe8a40BD32cD5C2300E4238EB7a2b0F46C0A6c0"; // Replace with your Tectum token address
  const rate = 10; // 1 USDT = 100 TET

  const Crowdsale = await ethers.getContractFactory("MyCrowdsale");
  const crowdsale = await Crowdsale.deploy(usdtAddress, tokenAddress, rate);

  const _crowdsale=await crowdsale.waitForDeployment();

  console.log("Crowdsale deployed to:", _crowdsale.target);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
