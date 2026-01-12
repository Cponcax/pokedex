# Pokémon App - Technical Exercise

## User Story (Informal)

**As** a Pokémon enthusiast
**I want** a web application where I can explore and search for information about different Pokémon
**So that** I can learn about their abilities, moves, and forms in an easy and visual way

### Acceptance Criteria
- I can log in securely
- I can see a list of Pokémon with their photos and numbers
- I can search and sort Pokémon
- I can see detailed information about each Pokémon
- The application works well on my phone and computer

---

## Project Architecture

### General Structure
```
pokemon-app/
├── pokemon-backend/     # Ruby on Rails API
├── pokemon-frontend/    # React.js App
├── docs/               # Documentation
│   ├── PROJECT_MANAGER_AGENT.md
│   ├── BACKEND_AGENT.md
│   ├── FRONTEND_AGENT.md
│   └── QA_AGENT.md
└── README.md
```

### Communication Architecture
```
[React Frontend] <--HTTP--> [Rails Backend] <--HTTP--> [PokeAPI]
       ↓                            ↓
  [localStorage]              [SQLite DB]
```

---

## Development Plan

### Phase 1: Setup and Configuration
**Agents**: Backend, Frontend, Project Manager

**Backend**:
- [ ] Initialize Rails project (API mode)
- [ ] Configure SQLite
- [ ] Create Dockerfile
- [ ] Setup CORS

**Frontend**:
- [ ] Initialize React project with npm
- [ ] Configure React Router
- [ ] Configure folder structure
- [ ] Setup API client

### Phase 2: Authentication
**Agents**: Backend, Frontend, QA

**Backend**:
- [ ] Implement POST /login endpoint
- [ ] Validate admin/admin credentials
- [ ] Generate and validate tokens

**Frontend**:
- [ ] Create LoginPage component
- [ ] Implement login form
- [ ] Implement route protection
- [ ] Persist session in localStorage

**QA**:
- [ ] Test successful login
- [ ] Test failed login
- [ ] Validate route protection

### Phase 3: Pokémon List
**Agents**: Backend, Frontend, QA

**Backend**:
- [ ] Implement GET /pokemons endpoint
- [ ] Integrate with PokeAPI
- [ ] Implement pagination
- [ ] Implement sorting

**Frontend**:
- [ ] Create MainPage component
- [ ] Create PokemonCard component
- [ ] Implement Pokémon list
- [ ] Implement pagination
- [ ] Implement sorting (name/number)
- [ ] Implement search bar

**QA**:
- [ ] Validate Pokémon loading
- [ ] Test pagination
- [ ] Test sorting
- [ ] Validate search

### Phase 4: Detail View
**Agents**: Backend, Frontend, QA

**Backend**:
- [ ] Implement GET /pokemons/:id endpoint
- [ ] Return abilities, moves, forms

**Frontend**:
- [ ] Create DetailPage component
- [ ] Display detailed information
- [ ] Implement navigation

**QA**:
- [ ] Validate displayed information
- [ ] Test navigation

### Phase 5: Testing and QA
**Agents**: QA, all agents

- [ ] Complete integration testing
- [ ] Validate all requirements
- [ ] Responsive testing
- [ ] Cross-browser testing
- [ ] Bug fixing

### Phase 6: Design (Optional/Later)
**Agents**: Frontend

- [ ] Review Figma design
- [ ] Apply styles
- [ ] Adjust responsive
- [ ] Polish UI/UX

### Phase 7: GenAI Exercise
**Agents**: Project Manager

- [ ] Create README with Table component exercise
- [ ] Document prompts used
- [ ] Document validations and improvements

---

## Prompt and Change Log

### Log Template
```markdown
### [Date] - [Agent] - [Task]

**Prompt used**:
```
[Exact prompt used with GenAI]
```

**Generated code**:
[Representative code sample]

**Modifications made**:
- [Change 1]
- [Change 2]

**Validation**:
- [How it was validated]

**Decisions**:
- [Architecture/implementation decisions]
```

---

## Technical Requirements

### Backend
- **Framework**: Ruby on Rails (API mode)
- **Database**: SQLite
- **Docker**: Yes
- **Required endpoints**:
  - POST /login
  - GET /pokemons (paginated)
  - GET /pokemons/:id

### Frontend
- **Framework**: React.js
- **Package manager**: npm
- **Features**:
  - Login screen with validation
  - Paginated Pokémon list
  - Sorting by name and number
  - Detail view
  - Route protection
  - Responsive design
  - SEO optimized

### Integration
- Consume PokeAPI as source of truth
- Backend acts as proxy/wrapper
- Frontend consumes own backend

---

## Success Criteria

- ✅ All requirements implemented
- ✅ Clean and well-organized code
- ✅ Scalable architecture
- ✅ Basic tests implemented
- ✅ Complete documentation
- ✅ Prompt and change log
- ✅ Functional and responsive application

---

## Important Notes

1. **NOT a monolith**: Backend and Frontend are separate projects
2. **Design in second phase**: Functionality first, then styles
3. **Ask before adding features**: Don't implement things not requested
4. **Document everything**: Prompts, changes, decisions
5. **GenAI is welcome**: Use and document its use
