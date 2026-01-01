# Challenge 4: Build a DEX - Speed Run Ethereum

## Thông tin sinh viên
* **Họ và tên:** Kiên Đinh Mỹ Hạnh
* **MSSV:** 21120446
* **Dự án:** SpeedRunEthereum - Challenge 4

---

## Giới thiệu dự án

**Mục tiêu:**
Thử thách này tập trung vào việc xây dựng một Sàn giao dịch phi tập trung (Decentralized Exchange - DEX) hoạt động theo cơ chế **Automated Market Maker (AMM)**.
Nhiệm vụ là viết một Smart Contract `DEX.sol` cho phép trao đổi giữa **ETH** và **Token (Balloons - $BAL)** một cách tự động mà không cần sổ lệnh (order book).

**Cơ chế hoạt động:**
1.  **Công thức định giá:** Sử dụng công thức Constant Product Formula: $x \times y = k$ (trong đó x là lượng ETH, y là lượng Token). Khi một tài sản giảm, tài sản kia phải tăng để giữ $k$ không đổi.
2.  **Swap (Hoán đổi):** Người dùng có thể đổi ETH lấy Token và ngược lại. Mỗi giao dịch sẽ chịu một khoản phí nhỏ (0.3%) để thưởng cho người cung cấp thanh khoản.
3.  **Liquidity (Thanh khoản):** Bất kỳ ai cũng có thể nạp ETH và Token vào Pool để trở thành Liquidity Provider (LP). Họ sẽ nhận được LP Token đại diện cho cổ phần của mình và được chia sẻ phí giao dịch.

---

## Yêu cầu cài đặt (Prerequisites)

Để chạy dự án này, máy tính cần cài đặt sẵn:
* [Node.js](https://nodejs.org/) (>= 18.x)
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
    *Lưu ý: Script deploy đã được cấu hình để tự động khởi tạo (init) thanh khoản ban đầu cho sàn DEX.*

4.  **Khởi chạy Giao diện Frontend:**
    Mở terminal thứ ba:
    ```bash
    yarn start
    ```
    Truy cập: `http://localhost:3000`

### Testing (Kiểm thử)
Để chạy các bài test tự động kiểm tra logic của DEX:
```bash
yarn test
```