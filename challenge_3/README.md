# Challenge 3: Dice Game - Speed Run Ethereum

## Thông tin sinh viên
* **Họ và tên:** Kiên Đinh Mỹ Hạnh
* **MSSV:** 21120446
* **Dự án:** SpeedRunEthereum - Challenge 3

---

## Giới thiệu dự án

**Mục tiêu:**
Thử thách này tập trung vào điểm yếu của sự ngẫu nhiên (randomness) trên Blockchain. Trong Ethereum, mọi dữ liệu dùng để tính toán (như `block.timestamp`, `block.number`, `blockhash`) đều được công khai.
Nhiệm vụ là xây dựng một **Smart Contract tấn công (RiggedRoll)** để dự đoán kết quả của trò chơi xúc xắc (DiceGame) trước khi thực hiện đặt cược.

**Cơ chế hoạt động:**
1.  Contract `RiggedRoll` tính toán trước kết quả xúc xắc dựa trên logic giống hệt contract gốc.
2.  Nếu kết quả dự đoán là **Thắng** (Roll <= 5): Contract sẽ thực hiện đặt cược và nhận thưởng.
3.  Nếu kết quả dự đoán là **Thua**: Contract sẽ `revert` (hoàn tác) giao dịch ngay lập tức để không bị mất tiền cược.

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

4.  **Khởi chạy Giao diện Frontend:**
    Mở terminal thứ ba:
    ```bash
    yarn start
    ```
    Truy cập: `http://localhost:3000`

### Testing
```bash
yarn test
```