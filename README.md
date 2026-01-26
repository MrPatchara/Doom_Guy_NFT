

<div align="center">
  <img src="https://static.doomworld.com/monthly_2019_03/ZX_doom_timelapse-02.gif.7efa67b7f1e82c06fa24c019ef6f2cfa.gif" alt="Doom Guy NFT Logo" width="180"/>
  
  <h1>Doom Guy NFT: White Paper</h1>
  <h3>เอกสารฉบับสมบูรณ์ (ภาษาไทย)</h3>
  <p>GameFi | NFT | Blockchain | Play-to-Earn</p>
</div>

---

## สารบัญ
1. [ภาพรวมโปรเจค](#ภาพรวมโปรเจค)
2. [สแต็กเทคโนโลยี](#สแต็กเทคโนโลยี-technology-stack)
3. [ระบบเกม](#ระบบเกม-game-system)
4. [ระบบขุดเหรียญ](#ระบบขุดเหรียญ-mining-system)
5. [ระบบเหรียญและบล็อกเชน](#ระบบเหรียญและบล็อกเชน-coin--blockchain-system)
6. [ระบบถอนเหรียญ](#ระบบถอนเหรียญ-withdrawal-system)
7. [ระบบ Signer](#ระบบ-signer-signer-system)

---


## 🕹️ ภาพรวมโปรเจค

> **Doom Guy NFT** คือโปรเจคเกมกระโดด (Jump Game) บนเว็บที่ผสมผสานกับระบบขุดเหรียญ (Mining) และระบบถอนเหรียญออกสู่กระเป๋าเงินดิจิทัลจริง โดยสร้างขึ้นเพื่อการศึกษา Ruby on Rails และเทคโนโลยีบล็อกเชน ผู้เล่นสามารถสนุกกับเกมกระโดดและทดลองขุดเหรียญ DOOM Token พร้อมเรียนรู้การเชื่อมต่อและการทำงานกับ blockchain อย่างโปร่งใสและปลอดภัย

---


## 🛠️ สแต็กเทคโนโลยี (Technology Stack)


| Layer         | เทคโนโลยีหลัก |
|---------------|:-----------------------------|
| **Backend**   | Ruby on Rails, ActiveRecord, Sidekiq/ActiveJob, SQLite3/PostgreSQL, Redis |
| **Frontend**  | HTML5, CSS3, JavaScript (ES6+), Webpacker, StimulusJS, SASS |
| **Blockchain**| Ethereum, ERC-20, Web3.js, signer.js |




---


## 🎮 ระบบเกม (Game System)

> **หมายเหตุ:** ระบบเกม Doom Guy NFT เน้นการเป็นเจ้าของ NFT จริง การอัปเกรดตัวละคร/อุปกรณ์ และการเล่นเพื่อรับรางวัล (Play-to-Earn)



## ⛏️ ระบบขุดเหรียญ (Mining System)

ระบบขุดเหรียญใน Doom Guy NFT ถูกออกแบบให้ผู้เล่นมีส่วนร่วมกับการสร้างเหรียญในเกมอย่างโปร่งใสและยุติธรรม โดยใช้หลักการ Proof-of-Work (PoW) คล้ายกับการขุดเหรียญคริปโตจริง:

- **Proof-of-Work (PoW) Mini-Game**: ผู้เล่นจะต้องแก้โจทย์คณิตศาสตร์ (hash puzzle) ด้วยการใช้พลังประมวลผลของเครื่องตนเองผ่านเบราว์เซอร์ ใครแก้ได้ก่อนจะได้รับรางวัลเป็น DOOM Token
- **Mining Worker**: ใช้ JavaScript worker (public/mining-worker.js) เพื่อประมวลผลการขุดแบบ background ในเบราว์เซอร์ ช่วยให้การขุดไม่รบกวนการใช้งานหลัก
- **Token Rewards**: เมื่อขุดสำเร็จ ระบบจะโอน DOOM Token (ERC-20) เข้าบัญชีในเกมของผู้เล่นทันที
- **Difficulty Adjustment**: ความยากของโจทย์จะปรับอัตโนมัติตามจำนวนผู้เล่นและความเร็วในการขุด เพื่อรักษาสมดุลของระบบเศรษฐกิจในเกม
- **ความโปร่งใส**: ทุกบล็อกที่ขุดสำเร็จและธุรกรรมที่เกี่ยวข้องจะถูกบันทึกและตรวจสอบได้ผ่าน smart contract บนบล็อกเชน

---

## 💸 ระบบถอนเหรียญ (Withdrawal System)

ระบบถอนเหรียญออกนอกเกม Doom Guy NFT ช่วยให้ผู้เล่นสามารถนำ DOOM Token ที่ขุดหรือได้รับจากกิจกรรมต่าง ๆ ไปใช้ในโลกภายนอกได้จริง:

- **On-Chain Withdrawals**: ผู้เล่นสามารถร้องขอถอน DOOM Token จากบัญชีในเกมไปยังกระเป๋า Ethereum ของตนเองได้โดยตรง
- **Withdrawal Queue**: เพื่อประหยัดค่าธรรมเนียม (gas fee) ระบบจะรวมคำขอถอนหลายรายการเป็นธุรกรรมเดียวและดำเนินการเป็นรอบ ๆ
- **การตรวจสอบความปลอดภัย**: ทุกคำขอถอนจะต้องผ่านการตรวจสอบลายเซ็นดิจิทัล (Signer System) เพื่อป้องกันการปลอมแปลงหรือโจรกรรม
- **โปร่งใสและตรวจสอบได้**: รายการถอนทั้งหมดจะถูกบันทึกบนบล็อกเชน สามารถตรวจสอบย้อนหลังได้ผ่าน Etherscan

---

## ✍️ ระบบ Signer (Signer System)

ระบบ Signer เป็นหัวใจสำคัญของความปลอดภัยใน Doom Guy NFT โดยเฉพาะกับธุรกรรมที่สำคัญ เช่น การถอนเหรียญ:

- **วัตถุประสงค์**: รับรองว่าทุกธุรกรรมถอนเหรียญหรือธุรกรรมสำคัญอื่น ๆ มาจากผู้เล่นตัวจริง ไม่ใช่ผู้ไม่หวังดี
- **signer.js**: สคริปต์ Node.js ที่ใช้สร้างลายเซ็นดิจิทัล (cryptographic signature) สำหรับแต่ละคำขอถอน โดยใช้ mnemonic phrase ของระบบ (ไม่ใช่ของผู้เล่น)
- **Mnemonic-Based**: ใช้ mnemonic phrase ในการสร้าง private key แบบ deterministic ทำให้สามารถสร้างลายเซ็นที่ตรวจสอบย้อนกลับได้
- **Verification**: ฝั่ง backend จะตรวจสอบลายเซ็นทุกครั้งก่อนอนุมัติธุรกรรมถอนเหรียญ หากลายเซ็นไม่ถูกต้องจะไม่ดำเนินการถอน
- **ตัวอย่างการใช้งาน**:

```sh
node signer.js <address> <amount> <nonce> <contract_address> <mnemonic_words>
```

- **Security Practices**: mnemonic phrase จะไม่ถูกเก็บไว้ถาวรบนเซิร์ฟเวอร์ ลายเซ็นจะถูกสร้างแบบชั่วคราวและใช้เฉพาะกับธุรกรรมที่ร้องขอเท่านั้น
- **Audit & Transparency**: โค้ด signer.js และกระบวนการตรวจสอบเปิดเผยต่อสาธารณะ สามารถตรวจสอบความถูกต้องได้

---



## 💰 ระบบเหรียญและบล็อกเชน (Coin & Blockchain System)


### 📦 ข้อมูลสำคัญของ DOOM Token

| รายการ | รายละเอียด |
|--------|:-------------------------------------------------------------|
| **ชื่อเหรียญ** | DOOM Token |
| **Contract Address** | `0x7b81bff652e5a1a6d196cb721de7e7044a559521` |
| **Blockchain** | Ethereum Mainnet |

> [!TIP]
> 🔗 สามารถตรวจสอบธุรกรรมและยอดคงเหลือของ DOOM Token ได้ที่ [Etherscan](https://etherscan.io/address/0x7b81bff652e5a1a6d196cb721de7e7044a559521)

#### 📌 ความสำคัญของ Blockchain Address
Contract Address คือที่อยู่ของ smart contract บนบล็อกเชนที่ใช้ควบคุมเหรียญ DOOM Token ทุกธุรกรรมที่เกี่ยวข้องกับเหรียญนี้ (เช่น การโอน, การถอน, การรับรางวัล) จะถูกบันทึกและตรวจสอบได้ผ่าน address นี้บน Ethereum explorer

#### 🛡️ การใช้งาน Address ในระบบ
- เมื่อผู้เล่นถอนเหรียญ DOOM Token ออกจากเกม เหรียญจะถูกโอนจาก contract address นี้ไปยังกระเป๋า Ethereum ของผู้เล่น
- การรับรางวัล, ขุดเหรียญ, หรือกิจกรรมอื่น ๆ ที่เกี่ยวข้องกับ DOOM Token จะอ้างอิง address นี้เสมอ

> [!WARNING]
> **ข้อควรระวัง:** โปรดตรวจสอบ address ให้ถูกต้องก่อนทำธุรกรรมทุกครั้ง เพื่อป้องกันการสูญเสียเหรียญ



### 🪙 โครงสร้างเหรียญในเกม (In-Game Token: ERC-20)
- **มาตรฐาน ERC-20**: เหรียญในเกมถูกสร้างบน Ethereum ตามมาตรฐาน ERC-20 (ดูรายละเอียดที่ DOOM Token Address ด้านบน) ทำให้สามารถโอน ขาย หรือใช้งานบนแพลตฟอร์ม DeFi อื่น ๆ ได้



### 🔗 การทำงานบนบล็อกเชน (Blockchain Integration)
- **Smart Contract**: ทุกธุรกรรมสำคัญ (mint, transfer, withdraw) ถูกบันทึกบนบล็อกเชนแบบโปร่งใส ตรวจสอบได้



### 🛡️ ความปลอดภัยและความยุติธรรม (Security & Fairness)
- **Smart Contract Audit**: สัญญาอัจฉริยะทุกตัวผ่านการตรวจสอบช่องโหว่
- **Rate Limiting**: ป้องกันการโจมตีหรือ spam ในระบบขุดและถอน
- **Data Encryption**: ข้อมูลสำคัญถูกเข้ารหัสทั้งขณะส่งและเก็บ

---


## 💸 ระบบถอนเหรียญ (Withdrawal System)

- **On-Chain Withdrawals**: ผู้เล่นสามารถถอนเหรียญ ERC-20 ที่ขุดหรือได้รับออกไปยังกระเป๋า Ethereum ของตนเองได้จริง
- **Withdrawal Queue**: ระบบถอนแบบคิว เพื่อรวมธุรกรรมและลดค่าธรรมเนียม (gas fee)
- **Security**: ใช้ multi-signature และการตรวจสอบลายเซ็น (signer) เพื่อความปลอดภัย

---


## ✍️ ระบบ Signer (Signer System)


- **วัตถุประสงค์**: รับรองความถูกต้องและความปลอดภัยของธุรกรรมสำคัญ เช่น การถอนเหรียญ
- **signer.js**: สคริปต์ Node.js สำหรับสร้างลายเซ็นดิจิทัล (cryptographic signature) เพื่อยืนยันธุรกรรม
- **Mnemonic-Based**: ใช้ mnemonic phrase ในการสร้าง private key แบบ deterministic
- **Verification**: Backend ตรวจสอบลายเซ็นก่อนอนุมัติธุรกรรม

<details>
<summary>🧑‍💻 <b>ตัวอย่างการใช้งาน signer.js</b></summary>

```sh
node signer.js <address> <amount> <nonce> <contract_address> <mnemonic_words>
```

</details>

- **Security Practices**: mnemonic phrase จะไม่ถูกเก็บบนเซิร์ฟเวอร์ ลายเซ็นจะถูกสร้างแบบชั่วคราวเท่านั้น

---

<div align="center">
  <b>🌟 Doom Guy NFT – สินทรัพย์ดิจิทัลของคุณ เริ่มต้นที่นี่! 🌟</b>
</div>

---

## 🙏 ผู้จัดทำ

**นาย พัชระ อัลอุมารี**  
รหัสนิสิต: 6651630177  
GitHub: [MrPatchara](https://github.com/MrPatchara)

---

