pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";
import "./YourToken.sol";

contract Vendor is Ownable {
    YourToken public yourToken;
    uint256 public constant tokensPerEth = 100; // Tỷ giá: 1 ETH đổi 100 Token

    event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);
    event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

    constructor(address tokenAddress) Ownable(msg.sender) {
        yourToken = YourToken(tokenAddress);
    }

    // HÀM MUA TOKEN (Người dùng gửi ETH -> Nhận Token)
    function buyTokens() public payable {
        require(msg.value > 0, "Send ETH to buy some tokens");

        uint256 amountToBuy = msg.value * tokensPerEth;

        // Kiểm tra xem Vendor có đủ token để bán không
        uint256 vendorBalance = yourToken.balanceOf(address(this));
        require(vendorBalance >= amountToBuy, "Vendor has not enough tokens");

        // Gửi token cho người mua
        (bool sent) = yourToken.transfer(msg.sender, amountToBuy);
        require(sent, "Failed to transfer token to user");

        emit BuyTokens(msg.sender, msg.value, amountToBuy);
    }

    // HÀM BÁN TOKEN (Người dùng gửi Token -> Nhận lại ETH)
    function sellTokens(uint256 _amount) public {
        require(_amount > 0, "Specify an amount of token to sell");

        // Kiểm tra user có cho phép Vendor rút số token này không (Approve pattern)
        uint256 allowance = yourToken.allowance(msg.sender, address(this));
        require(allowance >= _amount, "Check the token allowance");

        // Tính số ETH phải trả lại
        uint256 amountOfETHToTransfer = _amount / tokensPerEth;
        
        // Kiểm tra Vendor có đủ ETH để trả không
        uint256 ownerETHBalance = address(this).balance;
        require(ownerETHBalance >= amountOfETHToTransfer, "Vendor has not enough funds");

        // 1. Rút token từ ví người dùng về ví Vendor
        (bool sent) = yourToken.transferFrom(msg.sender, address(this), _amount);
        require(sent, "Failed to transfer tokens from user to vendor");

        // 2. Trả ETH cho người dùng
        (bool success,) = msg.sender.call{value: amountOfETHToTransfer}("");
        require(success, "Failed to send ETH to the user");

        emit SellTokens(msg.sender, _amount, amountOfETHToTransfer);
    }

    // HÀM RÚT TIỀN (Chỉ chủ sở hữu được rút ETH doanh thu)
    function withdraw() public onlyOwner {
        uint256 ownerBalance = address(this).balance;
        require(ownerBalance > 0, "Owner has not balance to withdraw");

        (bool sent,) = msg.sender.call{value: address(this).balance}("");
        require(sent, "Failed to send user balance");
    }
}