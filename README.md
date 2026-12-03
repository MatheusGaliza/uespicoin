# UESPICoin (UESPI) — Token ERC-20 na Rede Ethereum Sepolia

Projeto prático desenvolvido para a disciplina de **Blockchain, Smart Contracts e Web3**, consistindo na criação, implantação e integração Web3 de um token universitário padrão **ERC-20**.

## Sobre o Token
A **UESPICoin (`UESPI`)** é um token digital voltado para o ecossistema universitário, projetado para recompensar a participação em eventos acadêmicos, uso da biblioteca e premiações estudantis.

- **Nome:** UESPICoin
- **Símbolo:** UESPI
- **Padrão:** ERC-20 (OpenZeppelin)
- **Supply Inicial:** 1.000.000 UESPI (18 decimais)
- **Funcionalidades Extras:** `Mint` (emissão pelo proprietário), `Burn` (queima de tokens) e `Blacklist` (bloqueio/desbloqueio de endereços).

## Deploy na Testnet (Ethereum Sepolia)
- **Endereço do Contrato:** `0xDA393e9a6a53e9b7547B4E2f72b99d08d89B1b43`
- **Hash do Deploy:** `0x6344a805a812f15df9b525b01f3f4db25531197576dd9e16898a9a526e96f12f`
- **Gas do Deploy:** `5874901`
- **Etherscan:** https://sepolia.etherscan.io/address/0xDA393e9a6a53e9b7547B4E2f72b99d08d89B1b43

## Estrutura do Projeto
```text
uespicoin/
├── contracts/
│   └── UESPICoin.sol      # Smart contract ERC-20 com Mint, Burn e Blacklist
├── frontend/
│   └── index.html         # Dashboard Web3 (HTML/JS + Ethers.js + MetaMask)
├── scripts/
│   └── deploy.js          # Script de deploy via Hardhat
├── hardhat.config.js      # Configuração do Hardhat e rede Sepolia
├── relatorio.pdf          # Relatório técnico completo
└── README.md