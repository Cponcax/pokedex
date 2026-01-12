# Agent Coordination System

## Communication Workflow

### Agent Structure

```
                    ┌─────────────────────┐
                    │  PROJECT MANAGER    │
                    │   (Coordinator)     │
                    └──────────┬──────────┘
                               │
                ┌──────────────┼──────────────┐
                │              │              │
        ┌───────▼──────┐ ┌────▼─────┐ ┌─────▼──────┐
        │   BACKEND    │ │ FRONTEND │ │     QA     │
        │  (Rails API) │ │ (React)  │ │  (Testing) │
        └──────────────┘ └──────────┘ └────────────┘
```

### Communication Protocols

#### 1. Project Manager → Backend
**When**: At the start of each feature or endpoint
**Format**:
```markdown
## Task: [Task name]
**Priority**: High/Medium/Low
**Description**: [Detailed description]
**Required endpoints**:
- [List of endpoints]
**Acceptance criteria**:
- [List of criteria]
**Dependencies**: [Other tasks/agents]
```

#### 2. Project Manager → Frontend
**When**: At the start of each view or component
**Format**:
```markdown
## Task: [Task name]
**Priority**: High/Medium/Low
**Component**: [Component name]
**Required functionality**:
- [List of features]
**Backend dependencies**:
- [Required endpoints]
**Acceptance criteria**:
- [List of criteria]
```

#### 3. Backend/Frontend → QA
**When**: Upon completing a feature
**Format**:
```markdown
## Completed feature: [Name]
**Component/Endpoint**: [Name]
**Suggested test cases**:
- [List of cases]
**URLs/Routes to test**:
- [List of routes]
**Test credentials**: admin/admin
```

#### 4. QA → Project Manager
**When**: When finding bugs or completing testing
**Format**:
```markdown
## Testing Report: [Feature name]
**Status**: ✅ Approved / ❌ Requires changes
**Bugs found**: [Number]
**Details**:
[List of bugs with standard format]
**Recommendations**:
[List of suggested improvements]
```

#### 5. Backend ↔ Frontend
**When**: When defining API contracts
**Format**:
```markdown
## API Contract: [Endpoint]
**Method**: GET/POST/PUT/DELETE
**URL**: /api/endpoint
**Request**:
```json
{
  "field": "type"
}
```
**Response** (200):
```json
{
  "data": "type"
}
```
**Response** (Error):
```json
{
  "error": "message"
}
```
```

---

## Workflow by Phase

### Phase: Authentication

1. **PM analyzes requirements** → `think`
   - What is needed for login
   - What endpoints
   - What validations

2. **PM → Backend**
   - Requests POST /login endpoint
   - Specifies admin/admin validation

3. **Backend develops**
   - Creates endpoint
   - Documents response
   - Notifies PM and Frontend

4. **PM → Frontend**
   - Requests LoginPage
   - Provides API contract
   - Specifies route protection

5. **Frontend develops**
   - Creates components
   - Integrates with backend
   - Notifies PM

6. **PM → QA**
   - Requests login testing
   - Provides test cases

7. **QA tests**
   - Executes tests
   - Reports results
   - Notifies bugs if any

8. **PM coordinates fixes** (if necessary)
   - Assigns bugs to Backend/Frontend
   - Verifies resolution

---

## Activity Log

### Activity Log Template
```markdown
## [YYYY-MM-DD HH:MM] - Agent Activity

**Agent**: [PM/Backend/Frontend/QA]
**Action**: [Brief description]
**Details**:
[Detailed information]

**GenAI prompt used** (if applicable):
```
[Exact prompt]
```

**Generated code** (if applicable):
[Sample or reference]

**Modifications made**:
- [Change 1]
- [Change 2]

**Result**: [Success/Pending/Blocked]
**Next steps**: [What follows]
```

---

## Coordination Checklist

### Before Starting a Task
- [ ] PM has analyzed the requirement
- [ ] Dependencies have been identified
- [ ] Task has been assigned to correct agent
- [ ] Acceptance criteria have been defined
- [ ] Task has been clearly communicated

### During Development
- [ ] Agent documents progress
- [ ] GenAI prompts are recorded
- [ ] Technical decisions are documented
- [ ] Blockers are communicated to PM

### Upon Completing a Task
- [ ] Agent notifies PM
- [ ] Result is documented
- [ ] Passed to QA if applicable
- [ ] Status is updated in plan

### After Testing
- [ ] QA reports results
- [ ] PM coordinates fixes if necessary
- [ ] Requirements compliance is verified
- [ ] Task is marked as complete

---

## Golden Rules

1. **Don't Assume**: Always confirm with PM before adding features
2. **Document Everything**: Every prompt, every change, every decision
3. **Communicate Constantly**: Keep all agents informed
4. **Validate Before Continuing**: Don't proceed if there are blockers
5. **Maintain Separation**: Backend and Frontend are independent projects
6. **Ask First**: If in doubt, consult with PM
7. **Think Before Acting**: Use `think` for quick analysis, `think deeply` for architecture

---

## Current Project Status

### ✅ Completed
- [x] Agent documentation
- [x] Project plan
- [x] Coordination system
- [x] User story

### 🔄 In Progress
- [ ] (No tasks started yet)

### ⏳ Pending
- [ ] Backend setup
- [ ] Frontend setup
- [ ] Feature implementation
- [ ] Testing
- [ ] UI design

---

## Next Steps

**IMPORTANT**: Before continuing, user must confirm:
1. Start with Backend setup?
2. Start with Frontend setup?
3. Start both in parallel?
4. Any changes to proposed plan?

**Do not proceed without user confirmation.**
