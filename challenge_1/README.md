# Challenge 1: Decentralized Staking App

**Sinh viên thực hiện:** Kiên Đinh Mỹ Hạnh  
**MSSV:** 21120446  
**Dự án:** SpeedRunEthereum - Challenge 1  

---

## Giới thiệu dự án

Dự án này là một ứng dụng **Staking phi tập trung (Decentralized Staking)** được xây dựng trên nền tảng Ethereum. Cơ chế hoạt động tương tự như một quỹ cộng đồng nhưng minh bạch và tự động hóa hoàn toàn bằng Smart Contract.

### Cơ chế hoạt động:
Người dùng đóng góp (Stake) ETH vào hợp đồng thông minh. Hợp đồng sẽ tự động xử lý dựa trên hai điều kiện: **Thời hạn (Deadline)** và **Mục tiêu vốn (Threshold)**.

1.  **Thành công (Happy Case):**
    * Nếu tổng lượng ETH stake ≥ `Threshold` (ví dụ: 1 ETH) TRƯỚC khi hết `Deadline`.
    * Hàm `execute()` sẽ được kích hoạt để chuyển toàn bộ tiền sang hợp đồng bên ngoài (External Contract) để thực hiện dự án.
2.  **Thất bại (Refund Case):**
    * Nếu hết `Deadline` mà tổng lượng ETH < `Threshold`.
    * Trạng thái chuyển sang "Open for Withdraw". Người dùng được phép rút lại (Withdraw) toàn bộ số tiền mình đã góp.

---

## Yêu cầu cài đặt (Prerequisites)

Để chạy dự án này ở môi trường local (máy cá nhân), cần cài đặt:
* [Node.js](https://nodejs.org/) (Phiên bản >= 18)
* [Yarn](https://yarnpkg.com/)
* [Git](https://git-scm.com/)

---

## Hướng dẫn chạy dự án (Localhost)

**Yêu cầu:** Đã cài đặt [Node.js](https://nodejs.org/) (>= 18.17.0) và [Yarn](https://yarnpkg.com/).

Dự án sử dụng **Scaffold-ETH 2**. Để chạy, cần mở **3 cửa sổ Terminal** riêng biệt:

1.  **Cài đặt thư viện:**
    ```bash
    yarn install
    ```

2.  **Khởi chạy Blockchain cục bộ:**
    Mở terminal thứ nhất:
    ```bash
    yarn chain
    ```

3.  **Triển khai Smart Contract:**
    Mở terminal thứ hai:
    ```bash
    yarn deploy
    ```

4.  **Khởi chạy Giao diện Frontend:**
    Mở terminal thứ ba:
    ```bash
    yarn start
    ```
    Truy cập: `http://localhost:3000`

---

### Testing & Debug
    - Sử dụng tab Debug Contracts trên giao diện web để kiểm tra nhanh các hàm stake, withdraw, execute mà không cần viết UI.

    - Để reset lại quá trình test trên Local, chạy: yarn deploy --reset.

### Lưu ý:
    - Mặc định Contract được cấu hình `deadline` là **72 giờ** (theo yêu cầu đề bài). 
    - Nếu muốn test nhanh chức năng Rút tiền (Withdraw) ở Local
        cần sửa dòng `deadline` trong file `Staker.sol` thành `block.timestamp + 30 seconds` và deploy lại.

## Hướng dẫn Deploy lên Testnet (Sepolia)

Quy trình đưa sản phẩm lên mạng Ethereum Sepolia để nộp bài:

### Bước 1: Cấu hình môi trường
1.  Tạo ví Deployer:
    ```bash
    yarn generate
    ```
2.  Kiểm tra địa chỉ ví và nạp Sepolia ETH (từ Faucet):
    ```bash
    yarn account
    ```

### Bước 2: Deploy Contract
Chạy lệnh deploy chỉ định mạng Sepolia:
    ```bash
    yarn deploy --network sepolia
    ```D
### Bước 3: Xác thực Code (Verify) - Quan trọng
Sau khi deploy, cần verify để code hiển thị trên Etherscan. Lưu ý: Phải di chuyển vào thư mục hardhat để tránh lỗi đường dẫn.
    ```bash
    cd packages/hardhat
    npx hardhat verify --network sepolia <ADDRESS_STAKER> <ADDRESS_EXTERNAL_CONTRACT>
    ```
### Bước 4: Deploy Frontend lên Vercel
1. Cấu hình mạng trong packages/nextjs/scaffold.config.ts:
    ```TypeScript
    targetNetworks: [chains.sepolia],
    onlyLocalBurnerWallet: false,
    ```
2. Deploy web
    ```bash
    yarn vercel
    ```
