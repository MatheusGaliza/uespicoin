const hre = require("hardhat");

async function main() {
  const initialSupply = 1000000; // 1.000.000 UESPI
  console.log("Iniciando deploy da UESPICoin na rede Sepolia...");

  const UESPICoin = await hre.ethers.getContractFactory("UESPICoin");
  const token = await UESPICoin.deploy(initialSupply);

  await token.waitForDeployment();

  const contractAddress = await token.getAddress();
  const tx = token.deploymentTransaction();
  const receipt = await tx.wait();

  console.log("========================================");
  console.log("UESPICoin implantado com sucesso!");
  console.log("Endereco do Contrato:", contractAddress);
  console.log("Hash do Deploy:      ", tx.hash);
  console.log("Gas Usado:           ", receipt.gasUsed.toString());
  console.log("Etherscan:           ", `https://sepolia.etherscan.io/address/${contractAddress}`);
  console.log("========================================");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});