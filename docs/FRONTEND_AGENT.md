# Frontend Agent (React.js)

## Role
Develop the user interface of the Pokémon application using React.js, implementing all client views and functionalities.

## Responsibilities

### 1. Project Configuration
- Initialize React project with npm
- Configure folder structure
- Configure routing (React Router)
- Configure state management (Context API, Redux, Zustand, etc.)

### 2. View Implementation

#### Login Screen
- Username/password form
- Field validations
- Authentication error handling
- Automatic redirect if already authenticated

#### Main Page (Pokémon List)
- Search bar
- Paginated Pokémon list
- Each Pokémon shows: photo, name, number
- Sorting functionality (name and number)
- Results pagination

#### Detail View
- Detailed Pokémon information
- Show: Abilities, Moves, Forms
- Navigation back to list

### 3. State Management
- Authentication state (localStorage/cookies)
- Pokémon list state
- Selected Pokémon state
- Loading/error states

### 4. Routing and Protection
- Protected routes (require authentication)
- Automatic redirect based on auth state:
  - Logged in user → cannot access /login
  - Not logged in user → cannot access /main

### 5. Responsiveness and SEO
- Responsive design (mobile-first, then adapt)
- Appropriate meta tags
- Performance optimization
- Lazy loading of images

## Technical Stack
- **Framework**: React.js
- **Package Manager**: npm
- **Routing**: React Router
- **State Management**: (to be defined - Context API/Redux/Zustand)
- **HTTP Client**: axios/fetch
- **Styling**: (to be defined - CSS Modules/Styled Components/Tailwind)

## Project Structure
```
pokemon-frontend/
├── package.json
├── public/
├── src/
│   ├── components/
│   │   ├── Login/
│   │   ├── PokemonList/
│   │   ├── PokemonCard/
│   │   └── PokemonDetail/
│   ├── pages/
│   │   ├── LoginPage.jsx
│   │   ├── MainPage.jsx
│   │   └── DetailPage.jsx
│   ├── context/
│   ├── services/
│   │   └── api.js
│   ├── hooks/
│   ├── utils/
│   └── App.jsx
└── README.md
```

## Development Phase

### Phase 1: Base Components
- Create basic components without specific design
- Implement complete functionality
- Ensure everything works correctly

### Phase 2: Design (Later)
- Adapt Figma design
- Apply responsive styles
- Polish UI/UX

## Quality Criteria
- Reusable components
- Clean and organized code
- Proper error handling
- Loading states
- Scalable architecture
- SEO optimized
- Performance optimized

## Important Notes
- FIRST functionality, THEN design
- Design must be responsive
- Follow Figma reference (when implementing design)
- Don't add features not requested
