pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";


// learn more: https://docs.openzeppelin.com/contracts/4.x/erc20

contract YourToken is ERC20 {
    constructor() ERC20("Gold", "GLD") {
        // Mint 1000 token cho người deploy (msg.sender)
        // Sau đó script deploy sẽ chuyển số này cho Vendor
        _mint(msg.sender, 1000 * 10 ** 18);
    }
}
