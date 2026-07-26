# ── Prerequisites ─────────────────────────────────────────
# Node.js 20+, Docker Desktop

# ── 1. Clone & configure ──────────────────────────────────
git clone https://github.com/your-org/erp-system.git
cd erp-system
cp .env.example .env
# Edit .env — set JWT_SECRET and database credentials

# ── 2. Start database ─────────────────────────────────────
docker compose up db -d
# Wait ~10s for DB to be ready

# ── 3. Backend setup ──────────────────────────────────────
cd backend

npm install
# MongoDB — no migration needed
npm run dev &

# ── 4. Frontend setup ─────────────────────────────────────
cd ../frontend
npm install
npm run dev

# App is now running:
# Frontend  → http://localhost:3000
# Backend   → http://localhost:3001
# Database  → localhost:27017

# ── 5. Full stack with Docker (alternative) ───────────────
cd ..
docker compose up -d
docker compose logs -f   # watch logs
