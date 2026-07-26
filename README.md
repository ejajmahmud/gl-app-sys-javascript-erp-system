# ERP system

> Make full erp system 

![Backend](Node.js + Express) | ![Frontend](React) | ![Database](MongoDB)

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Node.js + Express |
| Frontend | React |
| Database | MongoDB |
| Infrastructure | Docker Compose |
| Auth | JWT |

## Quick Start

```bash
# Clone
git clone https://github.com/your-org/erp-system.git
cd erp-system

# Configure environment
cp .env.example .env
# Edit .env with your values

# Start with Docker
docker compose up -d
```

The app will be available at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:3001
- Database: localhost:27017

## Development Setup

See [SETUP.md](./SETUP.md) for full local development instructions.

## API Endpoints

| Method | Path | Description |
|---|---|---|
| POST | /api/auth/register | Register new user |
| POST | /api/auth/login | Login, returns JWT |
| POST | /api/auth/refresh | Refresh access token |
| GET  | /api/erp-systems | List all records |
| POST | /api/erp-systems | Create new record |
| GET  | /api/erp-systems/:id | Get by ID |
| PUT  | /api/erp-systems/:id | Update record |
| DELETE | /api/erp-systems/:id | Delete record |

## Environment Variables

See `.env.example` for all required variables.

## License

MIT
