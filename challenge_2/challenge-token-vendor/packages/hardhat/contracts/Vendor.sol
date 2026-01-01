    pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
    // SPDX-License-Identifier: MIT

    import "@openzeppelin/contracts/access/Ownable.sol";
    import "./YourToken.sol";

    contract Vendor is Ownable {
        event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);
        event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

        YourToken public yourToken;
        
        // Định giá: 1 ETH đổi được 100 Token
        uint256 public constant tokensPerEth = 100;

        constructor(address tokenAddress) Ownable(msg.sender) {
        yourToken = YourToken(tokenAddress);
        }

        // ToDo: create a payable buyTokens() function:
        function buyTokens() public payable {
            // Kiểm tra người dùng có gửi ETH không
            require(msg.value > 0, "Send ETH to buy tokens");

            // Tính lượng token người dùng nhận được
            uint256 amountToBuy = msg.value * tokensPerEth;

            // Kiểm tra Vendor có đủ token để bán không
            uint256 vendorBalance = yourToken.balanceOf(address(this));
            require(vendorBalance >= amountToBuy, "Vendor has not enough tokens");

            // Chuyển token cho người mua
            (bool sent) = yourToken.transfer(msg.sender, amountToBuy);
            require(sent, "Failed to transfer token to user");

            // Bắn event
            emit BuyTokens(msg.sender, msg.value, amountToBuy);
        }

        // ToDo: create a withdraw() function that lets the owner withdraw ETH
        // Chỉ chủ sở hữu (người deploy) mới được rút toàn bộ ETH trong máy bán hàng
        function withdraw() public onlyOwner {
            uint256 ownerBalance = address(this).balance;
            require(ownerBalance > 0, "No ETH to withdraw");

            // Chuyển toàn bộ ETH về cho chủ sở hữu
            (bool sent,) = msg.sender.call{value: address(this).balance}("");
            require(sent, "Failed to send user balance");
        }

        // ToDo: create a sellTokens(uint256 _amount) function:
        function sellTokens(uint256 _amount) public {
            require(_amount > 0, "Specify an amount of token to sell");

            // Tính lượng ETH phải trả lại cho người dùng
            uint256 amountOfETHToTransfer = _amount / tokensPerEth;
        
            // Kiểm tra Vendor có đủ ETH để trả không
            uint256 ownerETHBalance = address(this).balance;
            require(ownerETHBalance >= amountOfETHToTransfer, "Vendor has not enough funds");

            // QUAN TRỌNG: Dùng transferFrom để lấy token từ ví người dùng
            // (Người dùng phải Approve trước ở Frontend)
            (bool sent) = yourToken.transferFrom(msg.sender, address(this), _amount);
            require(sent, "Failed to transfer tokens from user to vendor");

            // Trả ETH cho người dùng
            (bool success,) = msg.sender.call{value: amountOfETHToTransfer}("");
            require(success, "Failed to send ETH to the user");

            emit SellTokens(msg.sender, _amount, amountOfETHToTransfer);
        }
    }
