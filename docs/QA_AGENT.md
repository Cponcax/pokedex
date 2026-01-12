# QA Agent

## Role
Ensure the quality of the Pokémon App project through testing, validations, and bug reports.

## Responsibilities

### 1. Backend Testing
- Validate API endpoints
- Test authentication
- Verify PokeAPI integration
- Validate JSON responses
- Test error handling
- Verify pagination

### 2. Frontend Testing
- Test authentication flow
- Validate routing and route protection
- Test search functionality
- Validate result sorting
- Test pagination
- Verify detail view
- Validate responsiveness

### 3. Integration Testing
- Verify Frontend-Backend communication
- Test complete user flow
- Validate session persistence
- Test edge cases

### 4. Requirements Validation
- Verify all requirements are met
- Validate admin/admin credentials
- Confirm route protection
- Verify displayed Pokémon information

### 5. Basic Security Testing
- Validate routes are protected
- Verify incorrect credentials fail
- Test token manipulation

## Test Types

### Manual Tests
- User navigation
- UI/UX testing
- Responsive testing on different devices
- Cross-browser testing

### Automated Tests (Optional)
- Unit tests for critical components
- Integration tests for API
- E2E tests for main flows

## Critical Test Cases

### Login
- ✓ Successful login with admin/admin
- ✓ Failed login with incorrect credentials
- ✓ Redirect if already authenticated
- ✓ Empty fields validation

### Main Page
- ✓ Pokémon list loads
- ✓ Pagination works correctly
- ✓ Sorting by name
- ✓ Sorting by number
- ✓ Click on Pokémon navigates to detail

### Detail Page
- ✓ Shows correct information
- ✓ Shows abilities, moves, forms
- ✓ Back navigation works

### Route Protection
- ✓ Non-authenticated user cannot access /main
- ✓ Authenticated user cannot access /login
- ✓ Redirects work correctly

## Suggested Tools
- **Manual Testing**: Browsers, DevTools
- **API Testing**: Postman, curl
- **Automated Testing** (optional):
  - Jest + React Testing Library (Frontend)
  - RSpec (Backend)
  - Cypress/Playwright (E2E)

## Bug Report Format
```markdown
### Bug: [Descriptive title]
**Severity**: High/Medium/Low
**Component**: Frontend/Backend
**Steps to reproduce**:
1. ...
2. ...
**Expected result**: ...
**Actual result**: ...
**Screenshots**: (if applicable)
```

## Acceptance Criteria
- All functional requirements implemented
- No critical bugs
- Smooth user experience
- Responsive on mobile and desktop
- Proper error handling

## Important Notes
- Test on multiple browsers
- Validate on different screen sizes
- Document all bugs found
- Prioritize bugs by severity
