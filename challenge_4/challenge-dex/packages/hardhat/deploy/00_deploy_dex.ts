import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";
import { DEX } from "../typechain-types/contracts/DEX";
import { Balloons } from "../typechain-types/contracts/Balloons";

/**
 * Deploys a contract named "YourContract" using the deployer account and
 * constructor arguments set to the deployer address
 *
 * @param hre HardhatRuntimeEnvironment object.
 */
const deployYourContract: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  /*
    On localhost, the deployer account is the one that comes with Hardhat, which is already funded.

    When deploying to live networks (e.g `yarn deploy --network sepolia`), the deployer account
    should have sufficient balance to pay for the gas fees for contract creation.

    You can generate a random account with `yarn generate` which will fill DEPLOYER_PRIVATE_KEY
    with a random private key in the .env file (then used on hardhat.config.ts)
    You can run the `yarn account` command to check your balance in every network.
  */
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  await deploy("Balloons", {
    from: deployer,
    // Contract constructor arguments
    //args: [deployer],
    log: true,
    // autoMine: can be passed to the deploy function to make the deployment process faster on local networks by
    // automatically mining the contract deployment transaction. There is no effect on live networks.
    autoMine: true,
  });
  // Get the deployed contract
  // const yourContract = await hre.ethers.getContract("YourContract", deployer);
  const balloons: Balloons = await hre.ethers.getContract("Balloons", deployer);
  const balloonsAddress = await balloons.getAddress();

  await deploy("DEX", {
    from: deployer,
    // Contract constructor arguments
    args: [balloonsAddress],
    log: true,
    // autoMine: can be passed to the deploy function to make the deployment process faster on local networks by
    // automatically mining the contract deployment transaction. There is no effect on live networks.
    autoMine: true,
  });

  const dex = (await hre.ethers.getContract("DEX", deployer)) as DEX;

  // paste in your front-end address here to get 10 balloons on deploy:
  // REPLACE "YOUR_FRONTEND_ADDRESS" with your actual burner wallet address from the frontend
  // Example: await balloons.transfer("0x1234567890123456789012345678901234567890", "" + 10 * 10 ** 18);
  // Uncomment the line below and add your address:
  // await balloons.transfer("YOUR_FRONTEND_ADDRESS", "" + 10 * 10 ** 18);

  // uncomment to init DEX on deploy:
  // const dexAddress = await dex.getAddress();
  // console.log("Approving DEX (" + dexAddress + ") to take Balloons from main account...");
  // // If you are going to the testnet make sure your deployer account has enough ETH
  // await balloons.approve(dexAddress, hre.ethers.parseEther("100"));
  // console.log("INIT exchange...");
  // await dex.init(hre.ethers.parseEther("0.01"), {
  //   value: hre.ethers.parseEther("0.01"),
  //   gasLimit: 200000,
  // });

  const INIT_LIQUIDITY = "0.01";

  const dexAddress = await dex.getAddress();
  console.log(`\n Checking deployer balance...`);

  const balance = await hre.ethers.provider.getBalance(deployer);
  console.log(` Deployer balance: ${hre.ethers.formatEther(balance)} ETH`);

  const requiredEth = hre.ethers.parseEther(INIT_LIQUIDITY);

  if (balance < requiredEth * 2n) { // 2x for safety (gas + value)
    console.log(`\n  WARNING: You may not have enough ETH to initialize`);
    console.log(`   Required: ~${hre.ethers.formatEther(requiredEth * 2n)} ETH`);
    console.log(`   Available: ${hre.ethers.formatEther(balance)} ETH`);
    console.log(`\n Options:`);
    console.log(`   1. Get more testnet ETH from faucet`);
    console.log(`   2. Initialize manually from frontend later`);
    console.log(`   3. Reduce INIT_LIQUIDITY value in deploy script\n`);

    console.log(`ℹ  Skipping auto-initialization...`);
    console.log(`   You can initialize manually using Debug Contracts tab\n`);
    return;
  }

  console.log(`\n Sufficient balance detected`);
  console.log(` Initializing DEX with ${INIT_LIQUIDITY} ETH...\n`);

  console.log(`Approving DEX (${dexAddress}) to take Balloons...`);
  await balloons.approve(dexAddress, hre.ethers.parseEther("100"));

  console.log(`Calling init() with ${INIT_LIQUIDITY} ETH and ${INIT_LIQUIDITY} BAL...`);
  await dex.init(hre.ethers.parseEther(INIT_LIQUIDITY), {
    value: hre.ethers.parseEther(INIT_LIQUIDITY),
    gasLimit: 200000,
  });

  const totalLiquidity = await dex.totalLiquidity();
  console.log(`\n DEX initialized successfully!`);
  console.log(` Total Liquidity: ${hre.ethers.formatEther(totalLiquidity)} ETH`);
  console.log(` DEX now has ${INIT_LIQUIDITY} ETH and ${INIT_LIQUIDITY} BAL\n`);

};

export default deployYourContract;

// Tags are useful if you have multiple deploy files and only want to run one of them.
// e.g. yarn deploy --tags YourContract
deployYourContract.tags = ["Balloons", "DEX"];