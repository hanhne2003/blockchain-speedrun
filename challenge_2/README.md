# Challenge 2: Token Vendor - SpeedRunEthereum

**Họ và tên:** Kiên Đinh Mỹ Hạnh  
**MSSV:** 21120446  
**Dự án:** SpeedRunEthereum - Challenge 2

---

## Giới thiệu dự án

Dự án này là bài giải cho **Challenge 2: Token Vendor** thuộc lộ trình **SpeedRunEthereum**. Mục tiêu của bài tập là xây dựng một hệ thống "Máy bán hàng tự động" (Vending Machine) phi tập trung trên mạng Ethereum.

Hệ thống bao gồm 2 Smart Contract chính:

1.  **`YourToken.sol`**:
    * Là một token tuân thủ chuẩn **ERC-20**.
    * Tên token: **Gold**, Ký hiệu: **GLD**.
    * Khởi tạo 1000 Token cho máy bán hàng (Vendor) để làm vốn ban đầu.

2.  **`Vendor.sol`**:
    * Đóng vai trò là máy bán hàng tự động.
    * **Mua Token (`buyTokens`):** Người dùng gửi ETH vào và nhận lại Token theo tỷ giá cố định (100 Token / 1 ETH).
    * **Bán Token (`sellTokens`):** Người dùng bán lại Token cho máy để lấy lại ETH.
        * *Điểm kỹ thuật:* Áp dụng mô hình **Approve & TransferFrom** của ERC-20 để contract có thể rút token từ ví người dùng.
    * **Rút quỹ (`withdraw`):** Chức năng chỉ dành cho Admin (Owner), cho phép rút toàn bộ số ETH mà máy bán hàng thu được về ví chủ sở hữu.

---

## Yêu cầu cài đặt (Prerequisites)

Để chạy dự án này ở môi trường local (máy cá nhân), cần cài đặt:
* [Node.js](https://nodejs.org/) (Phiên bản >= 18)
* [Yarn](https://yarnpkg.com/)
* [Git](https://git-scm.com/)

---

## Hướng dẫn chạy dự án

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

### Testing
```bash
yarn test
```

### Quy trình Deploy lên Sepolia Testnet
Các bước thực hiện để đưa dự án lên mạng thực tế:

1. Tạo ví Deployer: Sử dụng lệnh yarn generate để tạo ví riêng.

2. Nạp phí Gas: Sử dụng PoW Faucet để nạp Sepolia ETH vào ví deploy.

3. Cấu hình Owner: Cập nhật file 01_deploy_vendor.ts để chuyển quyền sở hữu Vendor về ví MetaMask cá nhân.

4. Deploy: Chạy lệnh yarn deploy --network sepolia.

5. Verify: Chạy lệnh yarn verify --network sepolia để xác thực mã nguồn trên Etherscan.