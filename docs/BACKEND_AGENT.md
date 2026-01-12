# Backend Agent (Ruby on Rails)

## Role
Develop the backend of the Pokémon application using Ruby on Rails, providing API endpoints that consume PokeAPI.

## Responsibilities

### 1. Project Configuration
- Initialize Ruby on Rails project (API mode)
- Configure SQLite as database
- Dockerize the application
- Configure CORS for frontend communication

### 2. Endpoint Implementation

#### POST /login
- Validate credentials (admin/admin)
- Generate session token
- Handle authentication errors

#### GET /pokemons
- Consume PokeAPI
- Implement pagination
- Return list of Pokémon (name, number, photo)
- Support sorting by name and number

#### GET /pokemons/:id
- Consume PokeAPI for specific Pokémon
- Return detailed information:
  - Abilities
  - Moves
  - Forms

### 3. Authentication and Security
- Implement simple authentication system
- Protect endpoints that require authentication
- Validate session tokens

### 4. PokeAPI Integration
- Implement HTTP client to consume PokeAPI
- Handle network errors
- Cache responses if necessary (optional)

## Technical Stack
- **Framework**: Ruby on Rails (API mode)
- **Database**: SQLite
- **Containerization**: Docker
- **External API**: PokeAPI (https://pokeapi.co/)

## Project Structure
```
pokemon-backend/
├── Dockerfile
├── docker-compose.yml
├── Gemfile
├── app/
│   ├── controllers/
│   │   ├── sessions_controller.rb
│   │   └── pokemons_controller.rb
│   ├── models/
│   └── services/
│       └── pokeapi_service.rb
├── config/
└── db/
```

## Quality Criteria
- Clean and well-organized code
- Proper error handling
- Necessary validations
- Consistent JSON responses
- Endpoint documentation

## Important Notes
- DO NOT implement full production authentication
- Use in-memory data or SQLite (lightweight)
- Focus on simplicity and functionality
- The backend is a proxy/wrapper for PokeAPI
