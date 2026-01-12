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


🧾 Prompt Registry & Context Definition
Purpose

This section documents the original prompts used to generate and evolve the project in Claude Code.
These prompts define the context window, agent roles, and architectural decisions.

⚠️ Important
The prompts below are preserved as-is.
They must not be edited or translated, as they were used to generate the project and changing them may affect context consistency.

First Prompt — Context Window & Agent Creation
Original 
```
lo que necsito que es que me ayudes a generar la ventana de contexto los crear los sub_agentes para hacer este tarea crearemos un sub agente de Backand que usara ruby on rails como framework y otro agente que de frontend que usara React.js para hacer la parte web el proyecto no es un monolito asi qeu debemos de crear los dos proyectos por separados para el fronend usa npm yt para el banck dockeriza el proyecto tambien uas sqlite como gesto de base de datos ahora tambien necsito un sub agente que se QA para ayduarnos cuando necestimos hacer pruebas tambien necesitamos aun agente que funga como Proyect manager para que tomes esto requirimiento o requirimientos en el futuro y se comunique con los demas agentes mencionados Intena usar para crear contexto think para el analisis y thuink deelply para analisis mas produnfundo tamien necesitamo documentar los roles de los agentes usando agent.md lo i mas importante que es necesitamos llevbar un registsro de cada prompt y de cada cambio hecho con el tema de diseno solocmente tenemos una referencia pero primero crea nada mas los compontenes y luego nos procuopamos por adaptar el diseno pero toma en cuenta que tiene que ser responsive importante no hagas mas de lo que se pide y si agregar cambios pregunta pero el ejericio es este
```

Second Prompt — Project Initialization
```
usando que los que esa la carpeta docs. que son agentes crear el proyecto desde cero ten cuenta que tengo instalado docker y tambien tengo instalado git bancked usa ruby on rails rails-api y para el frontend usa react.js recuerda que este proyecto no es un monilito por lo que necesitamos tener seperado los proyecto tambien un npm para react esto lo puede corre en local no ncesario que crees un container pero el fronted pero si hazlo para el backned
```


Overview

The following diagrams describe the context engineering approach used in this project within Claude Code.

They illustrate how the context window, sub-agents, thinking modes, and tooling layers interact to support an agent-based, non-monolithic development workflow.

What the Diagrams Represent
1
<img width="902" height="582" alt="image" src="https://github.com/user-attachments/assets/8942ab26-fd21-4f4c-a7d0-572f8171b5e0" />

2
<img width="315" height="385" alt="image" src="https://github.com/user-attachments/assets/f38489e2-df46-4f34-b07c-02b84491c279" />
3
<img width="577" height="322" alt="image" src="https://github.com/user-attachments/assets/a19a4b3b-f129-4fe4-b689-a78d55ec93d1" />





Purpose

These diagrams serve as:

A design reference

A context documentation artifact

A guide for understanding how prompts, agents, and tools are orchestrated

They do not represent UI or business logic, but rather the thinking and execution structure behind the project.

SCREENSHOTS

<img width="480" height="782" alt="image" src="https://github.com/user-attachments/assets/4b1552fe-d319-46ac-981f-51a8adb7bab2" />

<img width="587" height="749" alt="image" src="https://github.com/user-attachments/assets/91c79952-1d5e-4636-8b05-4a84a89de394" />

<img width="565" height="868" alt="image" src="https://github.com/user-attachments/assets/4c51ab6a-cdaf-40ab-88fc-ce22ae0f6df5" />



