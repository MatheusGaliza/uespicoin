// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract UESPICoin is ERC20, ERC20Burnable, Ownable {
    mapping(address => bool) public blacklisted;

    event AddressBlacklisted(address indexed account);
    event AddressWhitelisted(address indexed account);

    constructor(uint256 initialSupply) ERC20("UESPICoin", "UESPI") Ownable(msg.sender) {
        require(initialSupply > 0, "Supply inicial deve ser maior que zero");
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }

    function mint(address to, uint256 amount) public onlyOwner {
        require(to != address(0), "Endereco invalido");
        require(!blacklisted[to], "Destinatario bloqueado");
        _mint(to, amount);
    }

    function addToBlacklist(address account) public onlyOwner {
        require(account != address(0), "Endereco invalido");
        require(account != owner(), "Nao pode bloquear o dono");
        blacklisted[account] = true;
        emit AddressBlacklisted(account);
    }

    function removeFromBlacklist(address account) public onlyOwner {
        blacklisted[account] = false;
        emit AddressWhitelisted(account);
    }

    function _update(address from, address to, uint256 value) internal override {
        require(!blacklisted[from], "Remetente bloqueado na blacklist");
        require(!blacklisted[to], "Destinatario bloqueado na blacklist");
        super._update(from, to, value);
    }
}