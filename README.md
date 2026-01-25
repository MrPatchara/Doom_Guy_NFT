# POW Mining - MetaMask Integration

โปรเจค Rails สำหรับการทำ mining ด้วย Proof of Work และ MetaMask integration พร้อม Dashboard, Leaderboard และระบบ Wallet ที่สวยงาม

## ✨ Features

### 🏠 Home Page
- Hero section พร้อม animation สวยงาม
- แสดงสถิติรวมของระบบ
- คำแนะนำการใช้งาน 4 ขั้นตอน
- Responsive design

### ⛏️ Mining Dashboard
- Real-time mining statistics
- POW Mining Simulator ใช้ Web Worker (ไม่ค้าง UI)
- Progress bar แสดงความคืบหน้า
- Mining log แบบ real-time
- แสดง hashrate, difficulty, blocks mined
- ตารางแสดงบล็อคที่ขุดได้ล่าสุด

### 🏆 Leaderboard
- Podium แสดงอันดับ Top 3
- ตารางแสดงผู้ขุดทั้งหมด
- ไฮไลท์อันดับของผู้ใช้
- ค้นหา wallet address
- Filter ตามช่วงเวลา
- Auto-refresh

### 👛 Wallet System
- แสดงยอดเงิน DOE
- ระบบถอนเงิน
- ประวัติธุรกรรม
- สถิติการขุดและการถอน
- Quick actions (Send, Receive, Withdraw)

### 🦊 MetaMask Integration
- เชื่อมต่อ/ตัดการเชื่อมต่อ wallet
- Auto-detect account changes
- Session management
- Secure transaction handling

## 🎨 UI/UX Features

- **Modern Design**: Gradient backgrounds, smooth animations
- **Responsive**: ใช้งานได้ทั้ง desktop และ mobile
- **Navigation Bar**: Sticky navbar พร้อม wallet status
- **Real-time Updates**: อัพเดทข้อมูลแบบ real-time
- **Web Worker**: ขุดใน background thread ไม่ค้าง UI

## ความต้องการของระบบ

* Ruby version: 3.x+
* Rails version: 8.1.2
* PostgreSQL 12+
* Node.js (สำหรับ MetaMask)
* MetaMask Browser Extension

## การติดตั้ง

### 1. ติดตั้ง dependencies

```bash
bundle install
```

### 2. ตั้งค่า Database

Database ถูกตั้งค่าให้ใช้:
- Username: `postgres`
- Password: `anas5911`
- Host: `localhost`
- Port: `5432`

สร้าง databases:

```bash
rails db:create
rails db:migrate
```

### 3. รันเซิร์ฟเวอร์

```bash
rails server
```

เปิดเบราว์เซอร์ไปที่: **http://localhost:3000**

## 🚀 การใช้งาน

### 1. เชื่อมต่อ MetaMask
- คลิก "เชื่อมต่อ MetaMask" ที่หน้า Home
- อนุมัติการเชื่อมต่อใน MetaMask

### 2. เริ่มขุด
- ไปที่ Dashboard
- คลิก "Start Mining"
- ระบบจะขุด POW อัตโนมัติ

### 3. ดูผลลัพธ์
- ดูสถิติการขุดแบบ real-time
- ตรวจสอบอันดับใน Leaderboard
- เช็คยอดเงินใน Wallet

### 4. ถอนเงิน
- ไปที่ Wallet
- คลิก "Withdraw"
- ระบุจำนวนและยืนยัน

## 📁 โครงสร้างไฟล์สำคัญ

```
app/
  controllers/
    home_controller.rb          # หน้า Home + MetaMask
    dashboard_controller.rb     # Mining Dashboard
    leaderboard_controller.rb   # Leaderboard
    wallet_controller.rb        # Wallet System
  views/
    home/
      index.html.erb           # หน้าแรกสวยงาม
    dashboard/
      index.html.erb           # Mining Dashboard
    leaderboard/
      index.html.erb           # Leaderboard
    wallet/
      index.html.erb           # Wallet Management
    shared/
      _navbar.html.erb         # Navigation Bar
  assets/
    javascripts/
      mining.js                # Mining logic
public/
  mining-worker.js             # Web Worker สำหรับ POW
config/
  database.yml                 # PostgreSQL config
  routes.rb                    # Routes configuration
```

## 🔧 API Endpoints

### Home & MetaMask
- `GET /` - หน้าแรก
- `POST /connect_wallet` - เชื่อมต่อ wallet
- `POST /disconnect_wallet` - ตัดการเชื่อมต่อ
- `GET /wallet_status` - เช็คสถานะ

### Dashboard
- `GET /dashboard` - หน้า Dashboard
- `GET /dashboard/mining_stats` - สถิติการขุด
- `POST /dashboard/submit_block` - ส่งบล็อคที่ขุดได้

### Leaderboard
- `GET /leaderboard` - หน้า Leaderboard
- `GET /leaderboard/top_miners` - Top miners API

### Wallet
- `GET /wallet` - หน้า Wallet
- `GET /wallet/balance` - ยอดเงิน
- `POST /wallet/withdraw` - ถอนเงิน
- `GET /wallet/transactions` - ประวัติธุรกรรม

## การรัน Tests

### รัน tests ทั้งหมด

```bash
rails test
```

### รัน controller tests

```bash
rails test:controllers
```

### รัน system tests

```bash
rails test:system
```

### รัน test เฉพาะไฟล์

```bash
rails test test/controllers/home_controller_test.rb
rails test test/controllers/dashboard_controller_test.rb
```

## 🎯 POW Mining Algorithm

ระบบใช้ **POW แบบจริง (Real Proof of Work)** ด้วย:
- **Algorithm**: SHA-256 (Web Crypto API)
- **Hash Function**: `crypto.subtle.digest('SHA-256', data)`
- **Difficulty**: Dynamic (3-5 leading zeros)
  - Difficulty 3: ~2^12 attempts (~4,000 hashes)
  - Difficulty 4: ~2^16 attempts (~65,000 hashes)
  - Difficulty 5: ~2^20 attempts (~1,000,000 hashes)
- **Reward**: เพิ่มตาม difficulty
- **Non-blocking**: ใช้ Web Worker ไม่ค้าง UI
- **Real Cryptography**: ใช้ SHA-256 จริงจาก browser crypto API

### เทียบกับ Bitcoin:
- Bitcoin: Difficulty ~2^72 (ยากมากๆ)
- POW Mining: Difficulty ~2^12 to 2^20 (เหมาะกับ browser)
- เวลาขุดโดยเฉลี่ย: 1-60 วินาที (ขึ้นกับ CPU)

## 💰 Reward System

```
Base Reward = 10 DOE
Difficulty Multiplier = 1.5^(difficulty - 1)
Final Reward = Base Reward × Difficulty Multiplier
```

ตัวอย่าง (Real POW):
- Difficulty 3: 10 × 1.5² = 22.5 DOE (~5 secs)
- Difficulty 4: 10 × 1.5³ = 33.75 DOE (~15 secs)
- Difficulty 5: 10 × 1.5⁴ = 50.63 DOE (~60 secs)

**หมายเหตุ**: เวลาขุดขึ้นอยู่กับ CPU ของเครื่อง

## 🎨 Styling

- **CSS Framework**: Custom CSS with Flexbox/Grid
- **Colors**: Purple gradient (#667eea to #764ba2)
- **Animations**: Fade-in, bounce, pulse effects
- **Icons**: Emoji-based icons
- **Responsive**: Mobile-first design

## 🔒 Security

- CSRF Protection
- Session-based authentication
- Input validation
- Secure MetaMask integration

## 📱 Browser Support

- Chrome/Edge (recommended)
- Firefox
- Safari
- Opera

**Note**: ต้องมี MetaMask extension ติดตั้ง

## 🐛 Known Issues

- VIPS warnings (ไม่กระทบการทำงาน)
- Session data จะหายเมื่อรีสตาร์ทเซิร์ฟเวอร์

## 🚧 Future Features

- [ ] Real blockchain integration
- [ ] Multi-user database
- [ ] Transaction history export
- [ ] Mining pools
- [ ] NFT rewards
- [ ] Achievement system

## การ Deploy

ดูรายละเอียดใน `config/deploy.yml` สำหรับการ deploy ด้วย Kamal

## Code Quality

```bash
# Run RuboCop
rubocop

# Run Brakeman (security)
brakeman

# Run Bundle Audit
bundle-audit check
```

## 📄 License

MIT License

## 👨‍💻 Author

POW Mining Team

---

🎉 **Ready to mine!** เริ่มขุดเหรียญ DOE กันเลย!
