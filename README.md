# JomOrder Pro

**Multi-Campus & Gamified Edition (v4.1)** — a single-file React + TypeScript + Tailwind CSS application built for the **ILMUcode "Jom Bina"** challenge by YTL AI Labs.

JomOrder Pro empowers Malaysian university student entrepreneurs and cottage food makers (UM, UiTM, UTAR, Sunway, Taylor's) to eliminate WhatsApp ordering chaos through structured DuitNow QR payments, campus-locked pickup spots, dynamic queue timers, interactive sales drill-downs, and a multi-campus leaderboard.

## 🚀 Quick Start

**Option 1 — Just open it:**
Double-click `index.html` (or drag it into any modern browser). No build step required.

**Option 2 — Local dev server (optional):**
```powershell
powershell -ExecutionPolicy Bypass -File serve.ps1
```
Then visit `http://localhost:8931/`.

## ✨ Feature Highlights

- **Pure Tri-Lingual (EN / BM / 简体中文)** — complete, separate dictionary translations; zero cross-language mixing.
- **Persistent Light / Dark Theme** — full `dark:` mode with `localStorage` persistence.
- **100% Self-Pickup Only** — no delivery fees, addresses, or thresholds. Ever.
- **Campus-Locked Pickup Spots** — checkout dropdown restricts to the vendor's registered campus locations.
- **Dynamic Queue ETA Engine** — `ETA = Now + Σ(active orders' prep time) + this order's prep time`, with live queue position ("Queue #3 — Est. ready in 40 mins").
- **Two-Step Double Confirmation** — buyers confirm receipt with two consecutive taps + 5s countdown; sellers get a 1-click POS handover. `completed_by: 'buyer' | 'seller'` tracked.
- **Interactive Weekly Sales Chart** — hover tooltips (day, revenue, orders, peak hour) + click drill-down into a Day Sales Inspector with the itemized order table.
- **Multi-Campus Real-Time Leaderboard** — top-3 universities by volume with one-click campus directory filter.
- **Gamified Achievement Badges** — buyer & seller milestone badges with equip system and public visibility toggle.
- **Express 4-Digit PIN Handover** — ATM-style POS keypad for rapid collections.
- **AI Receipt Auto-Verification** — 800ms scanning animation, match report (amount 100% ✅, channel, DN reference, 99.2% confidence).
- **Multi-Channel Launch Hub** — WhatsApp broadcast, Telegram, TikTok, Xiaohongshu bio links, printable QR desk tent.
- **Guest Checkout** — order with just a name + WhatsApp number.
- **Demo Reset** — footer button restores fresh seed data instantly for presentations.

## 🔑 Demo Accounts

| Role | Email | Password |
|------|-------|----------|
| Seller (UM) | `chloe@um.edu.my` | `password123` |
| Seller (UiTM) | `salmah@uitm.edu.my` | `password123` |
| Seller (UTAR) | `hafiz@utar.edu.my` | `password123` |
| Buyer | `ali@um.edu.my` | `password123` |

Or use the **Demo Switcher** dropdown in the navbar for 1-click login.

## 🗄️ Architecture

- **Single self-contained file** — `index.html` (React 18 + Babel-standalone TypeScript + Tailwind CDN + lucide icons).
- **Supabase-ready schema** — all TypeScript interfaces mirror standard Supabase PostgreSQL tables (`UserProfile`, `Store`, `Product`, `OrderItem`, `AIReceiptScanResult`, `DailySalesData`, `Order`, `Review`, `CampusLeaderboardStat`, `Badge`).
- **localStorage persistence** — users, stores, products, orders, reviews, and session survive page refreshes.

## 📄 License

MIT — see [LICENSE](LICENSE).
