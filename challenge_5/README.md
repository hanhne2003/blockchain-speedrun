# Challenge 5: Over-collateralized Lending - Speed Run Ethereum

## Thông tin sinh viên
* **Họ và tên:** Kiên Đinh Mỹ Hạnh
* **MSSV:** 21120446
* **Dự án:** SpeedRunEthereum - Challenge 5

---

## Giới thiệu dự án

**Mục tiêu:**
Thử thách này tập trung vào việc xây dựng một hệ thống Ngân hàng phi tập trung (Decentralized Lending Protocol). Người dùng có thể gửi ETH làm tài sản thế chấp để vay một loại Stablecoin (mô phỏng là token **CORN**). Dự án cũng tích hợp cơ chế thanh lý (Liquidation) và vay nóng (Flash Loan).

**Cơ chế hoạt động:**
1.  **Lending & Borrowing:** Người dùng nạp (Deposit) ETH vào contract để làm tài sản đảm bảo. Dựa trên giá trị ETH, họ có thể vay (Borrow) một lượng token CORN tương ứng (nhưng phải nhỏ hơn giá trị thế chấp để đảm bảo an toàn - Over-collateralized).
2.  **Health Factor (Chỉ số sức khỏe):** Hệ thống tính toán chỉ số an toàn cho khoản vay. Nếu giá ETH giảm khiến `Health Factor < 1`, khoản vay bị coi là rủi ro và có thể bị thanh lý.
3.  **Liquidation (Thanh lý):** Khi khoản vay dưới chuẩn an toàn, bất kỳ ai cũng có thể gọi hàm thanh lý để trả nợ thay cho người vay và nhận lại ETH thế chấp (kèm một khoản phí thưởng).
4.  **Flash Loan (Vay nóng):** Sử dụng contract `FlashLoanLiquidator` để mượn một lượng lớn token mà không cần vốn ban đầu, thực hiện thanh lý, bán tài sản thế chấp để trả nợ và giữ lại phần lợi nhuận trong cùng một giao dịch (transaction).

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
    *Lưu ý: Contract sẽ tự động triển khai token CORN và mock Oracle giá ETH.*

4.  **Khởi chạy Giao diện Frontend:**
    Mở terminal thứ ba:
    ```bash
    yarn start
    ```
    Truy cập: `http://localhost:3000`

### Hướng dẫn Deploy lên mạng Sepolia (Testnet)
Để nộp bài, dự án cần được đưa lên mạng thử nghiệm công khai:

1.  **Tạo ví deployer:**
    ```bash
    yarn generate
    ```
2.  **Nạp ETH testnet và Deploy:**
    ```bash
    yarn deploy --network sepolia
    ```
3.  **Xác thực Contract (Verify):**
    ```bash
    yarn verify --network sepolia
    ```

### Testing (Kiểm thử)
Để chạy các bài test tự động kiểm tra logic vay và thanh lý:
```bash
yarn test