# NearBuy — Hyperlocal Product Discovery App

## Project Overview
**NearBuy** is a mobile-first web app connecting buyers with nearby shops and home sellers, showing real-time prices, distance, and availability.

- **Goal**: Hyperlocal marketplace for Bengaluru — find any product nearby, fast
- **Platform**: Mobile-first SPA (Android & iOS mobile browsers, PWA-ready)
- **Tech Stack**: Hono + TypeScript + Vercel + libSQL + TailwindCSS

## Live URL
- **Dev Server**: https://3000-izwo66mm54iqexaryeu4d-ea026bf9.sandbox.novita.ai
- **Demo OTP**: `123456` (for any phone number)

---

## ✅ Completed Features (V1)

### Buyer Flows
- [x] Phone OTP login (demo: 123456)
- [x] Location permission & real-time distance
- [x] Search products by name (full-text, debounced)
- [x] Filter by category (Stationery, Grocery, Pharmacy, Hardware, Electronics)
- [x] Sort by distance or price
- [x] View seller details (price, distance, rating, operating hours)
- [x] Compare up to 3 products side-by-side
- [x] Get directions (opens Google Maps)
- [x] Request delivery (place order with UPI/Card/COD)
- [x] Live order tracking (status: pending → accepted → dispatched → delivered)
- [x] In-app chat with sellers
- [x] Request unlisted products (product requests)
- [x] Ratings & reviews
- [x] Push notifications (in-app, polling every 30s)
- [x] Saved addresses

### Seller Flows
- [x] Register as Shop (name, address, photos, category, hours)
- [x] Register as Home Seller (general area, hidden exact address)
- [x] Add products (photo, price, quantity, category)
- [x] Manage inventory (mark out-of-stock/available)
- [x] Receive and accept/decline delivery orders
- [x] Mark orders as dispatched
- [x] Respond to buyer product requests
- [x] Seller dashboard with stats (orders, revenue, active listings)

### Core Features
- [x] Phone OTP authentication
- [x] Multilingual: English, ಕನ್ನಡ (Kannada), हिंदी (Hindi), తెలుగు (Telugu)
- [x] Real-time distance calculation (Haversine formula)
- [x] Ratings & reviews system
- [x] In-app chat (messaging)
- [x] Push notifications
- [x] Onboarding flow (4-slide walkthrough)
- [x] Splash screen with language picker

---

## API Endpoints

### Auth
| Method | Path | Description |
|--------|------|-------------|
| POST | `/api/auth/send-otp` | Send OTP to phone |
| POST | `/api/auth/verify-otp` | Verify OTP & login |
| GET | `/api/auth/me?user_id=` | Get user profile |
| PUT | `/api/auth/profile` | Update user profile |

### Search
| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/search?q=&lat=&lng=&sort=&radius=` | Search products |

### Sellers
| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/sellers/by-user/:user_id` | Get seller by user |
| GET | `/api/sellers/:id` | Get seller with products & reviews |
| POST | `/api/sellers` | Register as seller |
| PUT | `/api/sellers/:id` | Update seller profile |
| GET | `/api/sellers/:id/products` | Get seller products |
| GET | `/api/sellers/:id/stats` | Get seller dashboard stats |

### Products
| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/products/:id` | Get product details |
| POST | `/api/products` | Add product |
| PUT | `/api/products/:id` | Update product |
| PATCH | `/api/products/:id/availability` | Toggle availability |
| DELETE | `/api/products/:id` | Delete product |

### Orders
| Method | Path | Description |
|--------|------|-------------|
| POST | `/api/orders` | Place order |
| GET | `/api/orders/buyer/:user_id` | Buyer's orders |
| GET | `/api/orders/seller/:seller_id` | Seller's orders |
| PATCH | `/api/orders/:id/status` | Update order status |

### Reviews, Requests, Chat, Notifications, Addresses
All standard CRUD endpoints — see `src/index.tsx` for full list.

---

## Data Architecture

### Database: libSQL (SQLite-compatible)
- **`users`** — Buyer & seller accounts (phone, name, type)
- **`seller_profiles`** — Shop/home-seller profiles (lat/lng, category, hours)
- **`products`** — Product listings (price, qty, delivery info)
- **`orders`** — Order records (status lifecycle, payment method)
- **`reviews`** — Ratings & comments
- **`product_requests`** — Buyer requests for unlisted items
- **`request_responses`** — Seller responses to requests
- **`messages`** — In-app chat
- **`notifications`** — Push notifications
- **`saved_addresses`** — Buyer delivery addresses

### Storage
- **libSQL SQLite**: All structured data
- **No file storage**: Product images use emoji icons in V1

---

## User Guide

### As a Buyer
1. Open the app → tap **Get Started** or **Try Demo**
2. Allow location permission
3. Type any product in the search bar (e.g., "Parker pen", "paracetamol")
4. Tap a result to see details, price, distance
5. Tap **Request Delivery** or **Get Directions**
6. Track your order in the **Orders** tab

### As a Seller
1. Go to **Profile** → **Start Selling**
2. Register your shop (name, location, category)
3. Add products with photos, price, and quantity
4. Accept/decline orders from the **My Shop** tab

### Language
Go to **Profile** → **Language** to switch between:
- 🇬🇧 English
- 🇮🇳 ಕನ್ನಡ (Kannada)
- 🇮🇳 हिंदी (Hindi)
- 🇮🇳 తెలుగు (Telugu)

---

## V1 Exclusions (Intentional)
- No subscription/commission model
- No ads or promoted listings
- No third-party courier integration
- No web desktop version

## Deployment
- **Platform**: Vercel
- **Status**: 🟢 Vercel build output configured
- **Last Updated**: 2026-04-25

## Next Steps
1. Add real SMS OTP (Twilio/2Factor)
2. Add product photo uploads (Vercel Blob or external storage)
3. Integrate real payment gateway (Razorpay/Stripe)
4. Add FCM push notifications (background)
5. Deploy to Vercel production
6. Add admin dashboard for verification
7. Implement radius-based product request broadcast
