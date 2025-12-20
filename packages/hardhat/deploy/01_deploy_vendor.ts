import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";
import { parseEther } from "ethers";

const deployVendor: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  const yourToken = await hre.ethers.getContract("YourToken", deployer);

  const vendor = await deploy("Vendor", {
    from: deployer,
    args: [await yourToken.getAddress()],
    log: true,
    autoMine: true,
  });

  const vendorContract = await hre.ethers.getContract("Vendor", deployer);

  console.log("\n Sending all 1000 tokens to the Vendor...\n");
  
  await yourToken.transfer(
    await vendorContract.getAddress(),
    parseEther("1000")
  );

  const frontendAddress = "0x8A5d6a69D94a13354A923f6C64e6B08081059fb6";
  
  // if (frontendAddress && frontendAddress !== deployer) {
  //      console.log("\n Transferring ownership to frontend address...\n");
  //      await vendorContract.transferOwnership(frontendAddress);
  // }
};

export default deployVendor;
deployVendor.tags = ["Vendor"];