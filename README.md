# Telegram Market: onlayn do'kon (Telegram Mini App)

Uzum Market'ga o'xshash do'kon, Telegram ichida ishlaydi. Uchta panel bor:

| Panel | Nimalar qila oladi |
|---|---|
| **Xaridor** | katalog, qidiruv, savat, buyurtma berish va bekor qilish, buyurtmalar tarixi, sotuvchi bo'lish uchun ariza |
| **Sotuvchi** | mahsulot qo'shish/tahrirlash (rasm bilan), buyurtmalarni qabul qilish/yetkazildi/bekor qilish, statistika |
| **Admin** | statistika, sotuvchi arizalarini tasdiqlash/rad etish, foydalanuvchilarni bloklash, mahsulotlarni yashirish, barcha buyurtmalar, kategoriyalar |

Ro'yxatdan o'tish: foydalanuvchi telefon raqamini Telegram orqali ulashadi, raqam
aynan o'zinikiligi tekshiriladi va u **avtomatik tasdiqlanadi**. Tasdiqlanmaguncha xarid qilib bo'lmaydi.
Bot yangi buyurtma haqida sotuvchiga, holat o'zgarishi haqida xaridorga xabar yuboradi.

**To'lov:** hozir yetkazib berilganda naqd to'lanadi. Click/Payme/Telegram Payments uchun
savdo shartnomasi (merchant) kerak, u keyinchalik ulanadi.

## Papkalar
- `backend/`  Python 3.12: server, baza, Telegram bot
- `frontend/` Node.js + React: Mini App ko'rinishi
- `setup.bat`, `run.bat`, `dev.bat`: Windows uchun tayyor ishga tushirgichlar

---

## A) Brauzerda sinash (Telegramsiz, eng oson)

1. Bir marta: `setup.bat` ni ikki marta bosing (Python va Node.js kutubxonalarini o'rnatadi, bir necha daqiqa).
   Yoki qo'lda: `cd backend`, `python -m venv venv`, `venv\Scripts\activate`, `pip install -r requirements.txt`,
   `copy .env.example .env`, so'ng `cd ..\frontend` va `npm install`.
2. `dev.bat` ni ishga tushiring (ikkita oyna ochiladi: server va Mini App). Yoki 2 ta terminalda:
   - `cd backend` → `venv\Scripts\activate` → `uvicorn app.main:app --reload --port 8000`
   - `cd frontend` → `npm run dev`
3. Brauzerda **http://localhost:5173** ni oching.

**Sinash ssenariysi.** Sahifa tepasidagi sariq «Sinov ID» paneli orqali turli foydalanuvchilarga o'tasiz:

1. `111111` (admin): «Raqamni ulashish»ni bosing. Tepada Xaridor / Sotuvchi / Admin tugmalari chiqadi.
2. ID ga `222222` yozib «O'tish»: oddiy xaridor. Mahsulot tanlab, savatga qo'shing va buyurtma bering.
   Profil bo'limidan **«Sotuvchi bo'lish»** arizasini yuboring.
3. `111111` ga qaytib, Admin → **Arizalar** → «Tasdiqlash». Admin → Buyurtmalar bo'limida buyurtmani ko'ring.
4. `222222` ga qayting: tepada «Sotuvchi» tugmasi paydo bo'ladi. Mahsulot qo'shing (rasm yuklang).
5. `333333` bilan shu mahsulotni xarid qiling. `222222` → Sotuvchi → Buyurtmalar: «Qabul qilish» → «Yetkazildi».
   `333333` da buyurtma holati o'zgarganini ko'rasiz.

Bu sinov rejimi (`DEV_MODE=1`) faqat o'zingizning kompyuteringiz uchun.

## B) Telegram ichida haqiqiy ishlatish

1. **Bot yaratish:** Telegramda **@BotFather** → `/newbot` → nom va username bering → **token** oling.
2. **O'z ID ingiz:** **@userinfobot** ga yozing, raqamli ID ni oling. Shu siz uchun admin ID bo'ladi.
3. **Mini App'ni yig'ish:** `setup.bat` ishlagan bo'lsa tayyor. Bo'lmasa: `cd frontend` → `npm run build`.
4. **HTTPS manzil:** Telegram faqat HTTPS manzilni ochadi. Sinash uchun:
   ```
   winget install --id Cloudflare.cloudflared
   cloudflared tunnel --url http://localhost:8000
   ```
   Berilgan `https://....trycloudflare.com` manzilni nusxalang (har safar yangilanadi).
5. **`backend\.env` ni to'ldiring:**
   ```
   BOT_TOKEN=BotFather bergan token
   WEBAPP_URL=https://....trycloudflare.com
   ADMIN_IDS=sizning_ID_ingiz
   DEV_MODE=0
   ```
6. `run.bat` ni ishga tushiring (server va bot oynalari ochiladi, ularni yopmang).
7. Telegramda botingizga `/start` yozing → «Raqamni ulashish» → «Do'konni ochish».
   Botning pastki menyusida ham «Do'kon» tugmasi paydo bo'ladi.

**Muhim:** `DEV_MODE=0` bo'lishi shart. Aks holda tashqaridan kimdir soxta ID bilan admin bo'la oladi.

## C) Doimiy hostingga joylash (kompyuter o'chiq bo'lsa ham ishlashi uchun)

Tunnel kompyuter yoniq bo'lgandagina ishlaydi. Doimiy ishlashi uchun loyihani VPS (Ubuntu) yoki
Python'ni qo'llaydigan hostingga joylang:

1. Loyihani serverga ko'chiring, `backend` ichida `venv` yarating, `pip install -r requirements.txt`.
2. `frontend` ichida `npm install && npm run build` (yoki kompyuteringizda build qilib `frontend/dist` ni ko'chiring).
3. Domen va **HTTPS** (masalan, Caddy yoki nginx + Let's Encrypt) sozlang, 8000-portga yo'naltiring.
4. `.env`: `WEBAPP_URL=https://sizning-domeningiz`, `DEV_MODE=0`.
5. Server va botni doimiy ishlatish uchun `systemd` yoki `pm2` dan foydalaning:
   `uvicorn app.main:app --host 127.0.0.1 --port 8000` va `python -m app.bot`.
6. **Zaxira nusxa:** `backend/market.db` (baza) va `backend/uploads/` (rasmlar) ni muntazam nusxalab turing.

Ko'p foydalanuvchi bo'lib ketsa, SQLite o'rniga PostgreSQL'ga o'tish tavsiya etiladi.

## Qanday ishlaydi (qisqacha)

- Foydalanuvchi kimligi Telegram imzosi (initData) orqali serverda tekshiriladi, soxta so'rov o'tmaydi.
- Buyurtmadagi har bir mahsulotning holati alohida: sotuvchi faqat o'z mahsulotlarini boshqaradi,
  buyurtmaning umumiy holati ulardan avtomatik chiqadi. Bekor qilinsa, ombor qoldig'i qaytadi.
- Rasmlar brauzerda kichraytirilib (JPEG), `backend/uploads/` papkasida saqlanadi.
- «Bosh do'kon» mahsulotlari (namuna 24 ta) admin tomonidan boshqariladi.
- Xaridor buyurtmani faqat sotuvchi qabul qilmaguncha bekor qila oladi.

## Muammolar
- «Serverga ulanib bo'lmadi»: server oynasi yopilgan. `dev.bat` yoki `run.bat` ni qayta ishga tushiring.
- `.env` o'zgartirilsa, server va botni qayta ishga tushiring.
- Telegram'da raqam ulashgandan keyin ilova yangilanmasa, botga qaytib `/start` yozing.
