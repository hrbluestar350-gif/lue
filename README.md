# PlayBeat Digital — Enterprise Commerce Platform

A full-stack, production-ready digital music commerce platform.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | Next.js 14, React 18, TypeScript |
| Backend | Node.js, Express.js, TypeScript |
| Database | PostgreSQL + Prisma ORM |
| Auth | JWT + Refresh Tokens |
| Cache | Redis |
| Storage | S3-Compatible (AWS/MinIO) |
| Payments | Stripe |

## Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 15+
- Redis 7+
- AWS S3 or MinIO

### 1. Clone & Install

```bash
# Install backend
cd backend && npm install

# Install frontend
cd ../frontend && npm install
```

### 2. Environment Setup

```bash
# Backend
cp .env.example .env
# Edit backend/.env with your credentials

# Frontend
cp .env.example .env.local
# Edit frontend/.env.local with your credentials
```

### 3. Database Setup

```bash
cd backend
npx prisma migrate dev --name init
npx prisma db seed
```

### 4. Run Development

```bash
# Terminal 1 — Backend
cd backend && npm run dev

# Terminal 2 — Frontend
cd frontend && npm run dev
```

Backend runs on http://localhost:4000  
Frontend runs on http://localhost:3000

## Features

- 🎵 Digital music catalog & streaming
- 🛒 Full e-commerce (cart, checkout, orders)
- 👤 User accounts & subscriptions
- 🔐 JWT auth with refresh tokens
- 📦 S3 file storage for audio/artwork
- ⚡ Redis caching
- 💳 Stripe payment integration
- 🛡️ Admin dashboard
- 📊 Analytics & reporting
- 🔍 Search & filtering
