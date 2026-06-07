#!/usr/bin/env bash
# PlayBeat Digital — Quick Setup Script

set -e
echo ""
echo "🎵 PlayBeat Digital — Setup"
echo "================================"

# Check Node.js
if ! command -v node &> /dev/null; then
  echo "❌ Node.js not found. Please install Node.js 18+ first."
  exit 1
fi

NODE_VER=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VER" -lt 18 ]; then
  echo "❌ Node.js 18+ required. You have: $(node -v)"
  exit 1
fi

echo "✅ Node.js $(node -v)"

# Backend setup
echo ""
echo "📦 Installing backend dependencies..."
cd backend
npm install
cp -n .env.example .env || true
echo "✅ Backend installed"

# Frontend setup
echo ""
echo "📦 Installing frontend dependencies..."
cd ../frontend
npm install
cp -n .env.example .env.local || true
echo "✅ Frontend installed"

cd ..

echo ""
echo "================================"
echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "  1. Edit backend/.env with your credentials"
echo "  2. Edit frontend/.env.local with your keys"
echo "  3. Start infrastructure: docker-compose up -d"
echo "  4. Run migrations: cd backend && npx prisma migrate dev"
echo "  5. Seed database: cd backend && npm run prisma:seed"
echo "  6. Start backend: cd backend && npm run dev"
echo "  7. Start frontend: cd frontend && npm run dev"
echo ""
echo "🌐 Frontend: http://localhost:3000"
echo "🔌 Backend:  http://localhost:4000"
echo "💾 Health:   http://localhost:4000/health"
echo ""
echo "🔑 Default admin: admin@playbeat.com / Admin123!"
