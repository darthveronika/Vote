import { expect } from "chai";
import { ethers } from "hardhat";

describe("Vote Contract", function () {
  let vote, owner, addr1;

  beforeEach(async function () {
    [owner, addr1] = await ethers.getSigners();
    const Vote = await ethers.getContractFactory("Vote");
    vote = await Vote.deploy();
    await vote.waitForDeployment();
  });

  it("Should create proposal (write function test)", async function () {
    await vote.connect(owner).createProposal("Test proposal");
    const proposal = await vote.getProposal(0);
    expect(proposal[1]).to.equal("Test proposal");
  });

  it("Should emit VoteCast event", async function () {
    await vote.connect(owner).createProposal("Test");
    await expect(vote.connect(addr1).vote(0, true))
      .to.emit(vote, "VoteCast")
      .withArgs(0, addr1.address, true);
  });

  it("Should revert on double vote (require check)", async function () {
    await vote.connect(owner).createProposal("Test");
    await vote.connect(addr1).vote(0, true);
    await expect(vote.connect(addr1).vote(0, false))
      .to.be.revertedWith("Already voted");
  });
});