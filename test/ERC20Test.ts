import { expect } from "chai";
import { ethers } from "hardhat";

describe("ERC20Token", function () {
  let token: any;
  let owner: any;
  let addr1: any;

  beforeEach(async function () {
    [owner, addr1] = await ethers.getSigners();

    const Token = await ethers.getContractFactory("ERC20Token");
    token = await Token.deploy("FindyToken", "FND", 1000000);
  });

  it("should set the correct name and symbol", async function () {
    expect(await token.name()).to.equal("FindyToken");
    expect(await token.symbol()).to.equal("FND");
  });

  it("should set the total supply correctly", async function () {
    expect(await token.totalSupply()).to.equal(1000000);
  });

  it("should assign total supply to deployer", async function () {
    const deployerBalance = await token.balanceOf(owner.address);
    expect(deployerBalance).to.equal(1000000);
  });

  it("should transfer tokens correctly", async function () {
    await token.transfer(addr1.address, 1000);
    const addr1Balance = await token.balanceOf(addr1.address);
    expect(addr1Balance).to.equal(1000);
  });
});