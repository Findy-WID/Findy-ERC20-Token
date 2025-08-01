import { ethers } from "hardhat";

async function main() {
  const Token = await ethers.getContractFactory("ERC20Token");
  const token = await Token.deploy("FindyToken", "FND", 1000000);
  await token.waitForDeployment();

  console.log(`Token deployed to: ${token.target}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});