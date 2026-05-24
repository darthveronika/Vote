import { ethers } from "hardhat";

async function main() {
  const Vote = await ethers.getContractFactory("Vote");
  const vote = await Vote.deploy();
  await vote.waitForDeployment();
  const address = await vote.getAddress();
  console.log("Vote deployed to:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});