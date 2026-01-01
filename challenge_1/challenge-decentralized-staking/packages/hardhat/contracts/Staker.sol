// SPDX-License-Identifier: MIT
pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading

import "hardhat/console.sol";
import "./ExampleExternalContract.sol";

contract Staker {
    ExampleExternalContract public exampleExternalContract;

    // 1. Khai báo các biến trạng thái (State Variables)
    mapping(address => uint256) public balances; // Theo dõi số dư từng người
    uint256 public constant threshold = 1 ether; // Ngưỡng mục tiêu: 1 ETH
    uint256 public deadline = block.timestamp + 72 hours;// Thời hạn: 72 giờ từ lúc deploy
    bool public openForWithdraw = false; // Cờ cho phép rút tiền

    // 2. Khai báo Event
    event Stake(address indexed sender, uint256 amount);

    constructor(address exampleExternalContractAddress) {
        exampleExternalContract = ExampleExternalContract(exampleExternalContractAddress);
    }

    // Collect funds in a payable `stake()` function and track individual `balances` with a mapping:
    // (Make sure to add a `Stake(address,uint256)` event and emit it for the frontend `All Stakings` tab to display)
    // Hàm stake(): Nhận tiền và ghi nhận số dư
    function stake() public payable {
        // Tuỳ chọn: Có thể chặn stake nếu đã hết hạn, nhưng đề bài không bắt buộc
        // require(block.timestamp < deadline, "Deadline passed");

        balances[msg.sender] += msg.value;
        emit Stake(msg.sender, msg.value);
    }

    // After some `deadline` allow anyone to call an `execute()` function
    // If the deadline has passed and the threshold is met, it should call `exampleExternalContract.complete{value: address(this).balance}()`
    // Hàm execute(): Xử lý kết quả sau khi hết hạn
    function execute() public {
        // Yêu cầu: Phải qua deadline mới được execute
        require(block.timestamp >= deadline, "Deadline not yet reached");
        
        // Yêu cầu: Không được execute lại nếu đã mở rút tiền hoặc đã hoàn thành
        require(!openForWithdraw, "Already executed/Open for withdraw");

        // Kiểm tra xem contract đã gom đủ tiền (>= threshold) chưa
        if (address(this).balance >= threshold) {
            // Đủ tiền: Gọi hàm complete() của contract bên ngoài và chuyển toàn bộ ETH
            // Cú pháp: contract.function{value: amount}()
            exampleExternalContract.complete{value: address(this).balance}();
        } else {
            // Không đủ tiền: Mở khoá cho phép user rút lại tiền
            openForWithdraw = true;
        }
    }

    // If the `threshold` was not met, allow everyone to call a `withdraw()` function to withdraw their balance
    // Hàm withdraw(): Rút tiền nếu gọi vốn thất bại
    // Áp dụng mô hình bảo mật: Checks-Effects-Interactions
    function withdraw() public {
        // 1. Checks (Kiểm tra điều kiện)
        require(openForWithdraw, "Not open for withdraw");
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No balance to withdraw");

        // 2. Effects (Cập nhật trạng thái trước)
        balances[msg.sender] = 0;

        // 3. Interactions (Tương tác gửi tiền sau)
        (bool sent, ) = msg.sender.call{value: amount}("");
        require(sent, "Failed to send Ether");
    }

    // Add a `timeLeft()` view function that returns the time left before the deadline for the frontend
    // Hàm timeLeft(): Helper cho Frontend
    function timeLeft() public view returns (uint256) {
        if (block.timestamp >= deadline) {
            return 0;
        } else {
            return deadline - block.timestamp;
        }
    }

    // Add the `receive()` special function that receives eth and calls stake()
    // Hàm receive(): Tự động gọi stake khi ai đó gửi ETH thẳng vào contract
    receive() external payable {
        stake();
    }
    
}
