# V-Maintenance (ระบบบริหารซ่อมบำรุงยานพาหนะ)

ระบบเว็บแอปพลิเคชันสำหรับบริหารจัดการและติดตามสถานะการซ่อมบำรุงยานพาหนะขององค์กรแบบครบวงจร ช่วยแจ้งเตือนรอบการบำรุงรักษา (เปลี่ยนถ่ายน้ำมันเครื่อง, เปลี่ยนยาง) ติดตามค่าใช้จ่ายสำหรับผู้บริหาร และบันทึกประวัติการส่งซ่อมพร้อมแนบหลักฐานใบเสร็จ

---

## ฟีเจอร์หลัก (Features)
- **Admin Dashboard & Management**: ภาพรวมรถพร้อมใช้งาน/กำลังซ่อม, จัดการยานพาหนะ, ประเภทรถ, พนักงานขับรถ, อู่ซ่อม, ผู้ใช้งาน, การแจ้งเตือน และรายการซ่อมบำรุง
- **Executive Analytics & Reports**: แดชบอร์ดกราฟเปรียบเทียบค่าใช้จ่ายรายเดือน/รายปี (Recharts), สัดส่วนความพร้อมยานพาหนะ, รายงานค่าใช้จ่าย และทะเบียนยานพาหนะ
- **Driver Portal**: บันทึกเลขไมล์ประจำวันพร้อมคาดการณ์รอบบำรุงรักษา, แจ้งซ่อมและอัปโหลดใบเสร็จขึ้น Cloudinary, ติดตามสถานะการซ่อม และแจ้งเตือนแบบเรียลไทม์ผ่าน Socket.IO
- **ระบบแจ้งเตือนการบำรุงรักษา (Maintenance Alerts)**: คำนวณและแจ้งเตือนอัตโนมัติเมื่อใกล้ถึงหรือเลยกำหนดระยะทางเปลี่ยนน้ำมันเครื่อง/เปลี่ยนยาง

---

## เทคโนโลยีที่ใช้ (Tech Stack)

### Frontend (`client/`)
- **Core**: React 19 + Vite 7
- **Styling**: Tailwind CSS v4
- **State & Forms**: Zustand, React Hook Form
- **Routing & Data Viz**: React Router DOM v7, Recharts
- **Real-time & Alerts**: Socket.IO Client, React Toastify
- **Testing & Linting**: Vitest, ESLint 9

### Backend (`server/`)
- **Core**: Node.js + Express 4
- **Database & ORM**: PostgreSQL + Prisma ORM 7 (`@prisma/adapter-pg`)
- **Authentication**: JWT (JSON Web Tokens) & bcryptjs
- **Real-time**: Socket.IO
- **File Upload**: Multer + Cloudinary (`multer-storage-cloudinary`)

---

## โครงสร้างโปรเจกต์ (Project Structure)

```text
├── client/
│   ├── public/                # Static assets (logo.svg)
│   └── src/
│       ├── components/
│       │   ├── ui/            # Reusable UI primitives (BrandLogo, Modal, Skeleton, StatusBadge)
│       │   └── maintenance/   # Domain components (MaintenanceForecastCard)
│       ├── constants/         # Shared label & badge maps
│       ├── layouts/           # Role-based layouts (Admin, Executive, Driver)
│       ├── lib/               # Axios & Socket.IO clients
│       ├── pages/             # Route pages grouped by role (admin, executive, driver)
│       ├── store/             # Zustand auth store
│       └── utils/             # Shared formatters & Vitest unit tests
└── server/
    ├── prisma/                # Prisma schema, migrations, and seed script
    ├── prisma.config.js       # Prisma 7 CLI datasource config (DIRECT_URL / DATABASE_URL)
    └── src/
        ├── controllers/       # Route handlers
        ├── lib/               # Infrastructure clients (prisma, cloudinary, socket)
        ├── middleware/        # Auth (JWT/Role) & Cloudinary upload middleware
        ├── routes/            # Express API routes
        └── services/          # Business logic services (alert calculation)
```

---

## วิธีการติดตั้งและรันในเครื่อง (Setup & Installation)

### สิ่งที่ต้องเตรียม (Prerequisites)
- Node.js (เวอร์ชัน 20.19 หรือ 22.12 ขึ้นไป)
- PostgreSQL Database (หรือ Supabase)
- บัญชี Cloudinary สำหรับจัดเก็บภาพใบเสร็จ

### 1. ตั้งค่าฝั่ง Backend (`server/`)
1. เข้าไปที่โฟลเดอร์ `server` และติดตั้ง dependencies:
   ```bash
   cd server
   npm install
   ```
2. คัดลอกไฟล์ `server/.env.example` เป็น `server/.env` และกรอกค่าที่จำเป็น (สำหรับ Supabase ให้ใช้ **Transaction pooler** พอร์ต `6543` + `?pgbouncer=true` ใน `DATABASE_URL` และ **Session pooler** พอร์ต `5432` ใน `DIRECT_URL`):
   ```env
   DATABASE_URL="postgresql://username:password@localhost:5432/dbname?schema=public"
   DIRECT_URL="postgresql://username:password@localhost:5432/dbname?schema=public"
   JWT_SECRET="your_jwt_secret_key"
   PORT=5001
   FRONTEND_URL="http://localhost:5173"
   CLOUDINARY_CLOUD_NAME="your_cloud_name"
   CLOUDINARY_API_KEY="your_cloudinary_api_key"
   CLOUDINARY_API_SECRET="your_cloudinary_api_secret"
   ```
3. รัน Prisma Migration และสร้างข้อมูลทดสอบ (Seed):
   ```bash
   npm run db:generate
   npx prisma migrate deploy   # ใช้ตอนตั้งฐานข้อมูลใหม่/Production (หรือ npm run db:migrate เมื่อแก้ไข schema ระหว่างพัฒนา)
   npm run db:seed
   ```
4. รันเซิร์ฟเวอร์สำหรับพัฒนา:
   ```bash
   npm run dev
   ```

### 2. ตั้งค่าฝั่ง Frontend (`client/`)
1. เข้าไปที่โฟลเดอร์ `client` และติดตั้ง dependencies:
   ```bash
   cd ../client
   npm install
   ```
2. รันระบบหน้าบ้าน:
   ```bash
   npm run dev
   ```
   เปิดใช้งานได้ที่ http://localhost:5173

### 3. คำสั่งตรวจสอบและทดสอบ (Frontend)
```bash
cd client
npm run lint          # ตรวจสอบโค้ดด้วย ESLint
npm test -- --run     # รัน Unit Tests ด้วย Vitest
npm run build         # ทดสอบ Production Build
```

---

## บัญชีเข้าใช้งานสำหรับทดสอบ (Test Accounts)
กำหนดจาก `server/prisma/seed.js`:
- **Admin**: Username `Admin` | Password `123456`
- **Executive**: Username `Exec` | Password `123456`
- **Driver**: Username `Driver` | Password `123456`
