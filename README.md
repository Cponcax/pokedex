# Pokemon App

Web application to explore and search for Pokémon information.

## Project Structure

```
pokemon-app/
├── pokemon-backend/     # Ruby on Rails API (Docker)
├── pokemon-frontend/    # React.js App (npm)
└── docs/               # Documentation
```

## Requirements

- Docker and Docker Compose
- Node.js and npm

## Quick Start

### Backend (Rails API)

```bash
cd pokemon-backend
docker-compose up --build
```

The backend will be available at `http://localhost:3000`

### Frontend (React)

```bash
cd pokemon-frontend
npm install
npm run dev
```

The frontend will be available at `http://localhost:5173`

## Credentials

- Username: `admin`
- Password: `admin`

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | /login | Authentication |
| GET | /pokemons | Pokémon list (paginated) |
| GET | /pokemons/:id | Pokémon detail |

### Parameters for /pokemons

- `page`: Page number (default: 1)
- `limit`: Items per page (default: 20)
- `search`: Search by name
- `sort_by`: Field to sort by (id, name)
- `sort_order`: Order (asc, desc)
