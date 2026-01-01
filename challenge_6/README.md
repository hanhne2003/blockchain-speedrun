# Challenge 6: Decentralized Stablecoin - Speed Run Ethereum

## Thông tin sinh viên
* **Họ và tên:** Kiên Đinh Mỹ Hạnh
* **MSSV:** 21120446
* **Dự án:** SpeedRunEthereum - Challenge 6 (Stateful Stablecoins)

---

## Giới thiệu dự án

**Mục tiêu:**
Xây dựng một hệ thống Stablecoin thuật toán phi tập trung (Algorithmic Stablecoin), neo giá trị theo đồng USD (1 MyUSD ≈ $1). Hệ thống hoạt động dựa trên cơ chế thế chấp vượt mức (Over-collateralization) sử dụng ETH làm tài sản đảm bảo, tương tự như mô hình của MakerDAO (DAI).

**Các thành phần chính (Smart Contracts):**
1.  **MyUSD.sol:** Token ERC-20 đại diện cho đồng Stablecoin. Chỉ có contract Engine mới có quyền Mint (đúc) và Burn (đốt) token này.
2.  **MyUSDEngine.sol:** Trái tim của hệ thống. Quản lý logic:
    * **Deposit Collateral:** Người dùng nạp ETH làm tài sản thế chấp.
    * **Mint MyUSD:** Người dùng vay MyUSD dựa trên tài sản thế chấp (đảm bảo Health Factor > 1).
    * **Redeem Collateral:** Rút lại tài sản thế chấp (nếu trả đủ nợ hoặc vị thế vẫn an toàn).
    * **Burn MyUSD:** Trả nợ để giảm dư nợ vay.
    * **Liquidate:** Cơ chế thanh lý vị thế của người dùng khác khi giá trị tài sản đảm bảo giảm xuống dưới ngưỡng an toàn (Health Factor < 1).
3.  **PriceOracle:** Sử dụng Chainlink Price Feeds để lấy giá thực tế của ETH/USD nhằm tính toán giá trị tài sản thế chấp.

**Cơ chế an toàn:**
* **Threshold:** Hệ thống yêu cầu tỷ lệ thế chấp tối thiểu (ví dụ: 150% hoặc 200%).
* **Health Factor:** Nếu chỉ số này < 1, bất kỳ ai cũng có thể thanh lý tài sản của người vay để bảo vệ giao thức khỏi nợ xấu.

---

## Yêu cầu cài đặt (Prerequisites)

Để chạy dự án này, máy tính cần cài đặt sẵn:
* [Node.js](https://nodejs.org/) (>= 18.x)
* [Yarn](https://yarnpkg.com/)
* [Git](https://git-scm.com/)

---

## Hướng dẫn chạy dự án

Dự án sử dụng **Scaffold-ETH 2**. Để chạy kiểm thử cục bộ (Localhost), cần mở **3 cửa sổ Terminal** riêng biệt:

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
    *Lưu ý: Contract sẽ tự động triển khai MyUSD, MyUSDEngine và Mock Oracle.*

4.  **Khởi chạy Giao diện Frontend:**
    Mở terminal thứ ba:
    ```bash
    yarn start
    ```
    Truy cập: `http://localhost:3000` để trải nghiệm giao diện nạp ETH và vay MyUSD.

---

## Hướng dẫn Deploy lên mạng Sepolia (Public Testnet)

Để nộp bài cho SpeedRunEthereum, hệ thống cần được đưa lên mạng công khai.

### 1. Cấu hình ví và Deploy
1.  Tạo ví deployer mới (hoặc sử dụng ví có sẵn):
    ```bash
    yarn generate
    ```
2.  Kiểm tra địa chỉ ví và nạp Sepolia ETH (qua Faucet):
    ```bash
    yarn account
    ```
3.  Triển khai contracts lên mạng Sepolia:
    ```bash
    yarn deploy --network sepolia
    ```
    *(Lưu ý: Nếu gặp lỗi gas, cần điều chỉnh `gasMultiplier` hoặc `gasPrice` trong `hardhat.config.ts`)*.

4.  Xác thực mã nguồn trên Etherscan (Verify):
    ```bash
    yarn verify --network sepolia
    ```
