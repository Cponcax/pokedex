# Pokemon App - Comprehensive Test Plan

**Version**: 1.0
**Date**: 2026-01-12
**QA Agent**: Following QA_AGENT.md specifications

---

## Table of Contents

1. [Test Overview](#test-overview)
2. [Test Environment](#test-environment)
3. [Backend Testing](#backend-testing)
4. [Frontend Testing](#frontend-testing)
5. [Integration Testing](#integration-testing)
6. [Security Testing](#security-testing)
7. [Responsive Testing](#responsive-testing)
8. [Test Execution Checklist](#test-execution-checklist)
9. [Bug Report Template](#bug-report-template)

---

## Test Overview

### Scope
This test plan covers all functional and non-functional requirements for the Pokemon App, including:
- Authentication system
- Pokemon list functionality
- Pokemon detail view
- Route protection
- Responsive design
- API integration

### Test Objectives
- Verify all functional requirements are implemented correctly
- Ensure smooth user experience across devices
- Validate security measures
- Confirm API reliability and response accuracy

### Test Credentials
| Username | Password |
|----------|----------|
| admin | admin |
| pokemon_master | pikachu123 |
| ash | gotta_catch_em_all |

---

## Test Environment

### Backend
- **URL**: http://localhost:3000
- **Framework**: Ruby on Rails 7.1 API
- **Database**: SQLite
- **Container**: Docker

### Frontend
- **URL**: http://localhost:5173
- **Framework**: React.js with Vite
- **State Management**: Context API

### Browsers to Test
- [ ] Chrome (latest)
- [ ] Firefox (latest)
- [ ] Safari (latest)
- [ ] Edge (latest)

### Devices/Viewports
- [ ] Desktop (1920x1080)
- [ ] Laptop (1366x768)
- [ ] Tablet (768x1024)
- [ ] Mobile (375x667)
- [ ] Mobile Small (320x568)

---

## Backend Testing

### 1. Authentication Endpoint (POST /login)

#### TC-BE-001: Successful Login
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Backend server running |
| **Test Data** | username: admin, password: admin |
| **Steps** | 1. Send POST request to /login with valid credentials |
| **Expected Result** | Status 200, JSON with token field |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-002: Failed Login - Invalid Password
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Backend server running |
| **Test Data** | username: admin, password: wrong |
| **Steps** | 1. Send POST request to /login with invalid password |
| **Expected Result** | Status 401, JSON with error message |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-003: Failed Login - Invalid Username
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Backend server running |
| **Test Data** | username: nonexistent, password: admin |
| **Steps** | 1. Send POST request to /login with invalid username |
| **Expected Result** | Status 401, JSON with error message |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-004: Failed Login - Empty Credentials
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Backend server running |
| **Test Data** | username: "", password: "" |
| **Steps** | 1. Send POST request to /login with empty fields |
| **Expected Result** | Status 401, JSON with error message |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

### 2. Pokemon List Endpoint (GET /pokemons)

#### TC-BE-005: Get Pokemon List - Default Parameters
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Valid JWT token |
| **Test Data** | Authorization: Bearer {token} |
| **Steps** | 1. Send GET request to /pokemons with valid token |
| **Expected Result** | Status 200, JSON with pokemons array, total_pages, current_page |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-006: Get Pokemon List - Pagination
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Valid JWT token |
| **Test Data** | page=2, limit=10 |
| **Steps** | 1. Send GET request to /pokemons?page=2&limit=10 |
| **Expected Result** | Status 200, current_page=2, 10 pokemons in array |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-007: Get Pokemon List - Sort by Name ASC
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Valid JWT token |
| **Test Data** | sort_by=name, sort_order=asc |
| **Steps** | 1. Send GET request to /pokemons?sort_by=name&sort_order=asc |
| **Expected Result** | Status 200, pokemons sorted alphabetically A-Z |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-008: Get Pokemon List - Sort by Name DESC
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Valid JWT token |
| **Test Data** | sort_by=name, sort_order=desc |
| **Steps** | 1. Send GET request to /pokemons?sort_by=name&sort_order=desc |
| **Expected Result** | Status 200, pokemons sorted alphabetically Z-A |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-009: Get Pokemon List - Sort by ID
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Valid JWT token |
| **Test Data** | sort_by=id, sort_order=asc |
| **Steps** | 1. Send GET request to /pokemons?sort_by=id&sort_order=asc |
| **Expected Result** | Status 200, pokemons sorted by number ascending |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-010: Get Pokemon List - Search
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Valid JWT token |
| **Test Data** | search=pika |
| **Steps** | 1. Send GET request to /pokemons?search=pika |
| **Expected Result** | Status 200, only pokemons with "pika" in name |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-011: Get Pokemon List - Unauthorized
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | No token or invalid token |
| **Test Data** | No Authorization header |
| **Steps** | 1. Send GET request to /pokemons without token |
| **Expected Result** | Status 401, Unauthorized error |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

### 3. Pokemon Detail Endpoint (GET /pokemons/:id)

#### TC-BE-012: Get Pokemon Detail - Valid ID
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Valid JWT token |
| **Test Data** | id=25 (Pikachu) |
| **Steps** | 1. Send GET request to /pokemons/25 |
| **Expected Result** | Status 200, JSON with id, name, image, types, abilities, moves, forms, stats, height, weight |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-013: Get Pokemon Detail - Invalid ID
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Valid JWT token |
| **Test Data** | id=99999 |
| **Steps** | 1. Send GET request to /pokemons/99999 |
| **Expected Result** | Status 404, Pokemon not found error |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-014: Get Pokemon Detail - Unauthorized
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | No token |
| **Test Data** | id=1 |
| **Steps** | 1. Send GET request to /pokemons/1 without token |
| **Expected Result** | Status 401, Unauthorized error |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

### 4. Cache System Testing

#### TC-BE-015: Cache - First Request
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Empty cache, valid token |
| **Steps** | 1. Request a Pokemon for the first time<br>2. Check response time |
| **Expected Result** | Pokemon data returned, cached in database |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-BE-016: Cache - Subsequent Request
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | Pokemon cached, valid token |
| **Steps** | 1. Request same Pokemon again<br>2. Compare response time to first request |
| **Expected Result** | Faster response from cache |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

## Frontend Testing

### 1. Login Page

#### TC-FE-001: Display Login Form
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | Frontend running, user not authenticated |
| **Steps** | 1. Navigate to /login |
| **Expected Result** | Login form displayed with username, password fields, and Sign In button |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-002: Successful Login Redirect
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on login page |
| **Test Data** | username: admin, password: admin |
| **Steps** | 1. Enter valid credentials<br>2. Click Sign In |
| **Expected Result** | Redirected to main page (/) |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-003: Failed Login Error Message
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on login page |
| **Test Data** | username: admin, password: wrong |
| **Steps** | 1. Enter invalid credentials<br>2. Click Sign In |
| **Expected Result** | Error message "Invalid credentials" displayed |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-004: Login Loading State
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User on login page |
| **Steps** | 1. Enter credentials<br>2. Click Sign In<br>3. Observe button state |
| **Expected Result** | Button shows "Signing in..." and is disabled during request |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-005: Login Form Validation - Empty Fields
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User on login page |
| **Steps** | 1. Leave fields empty<br>2. Click Sign In |
| **Expected Result** | HTML5 validation prevents submission |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

### 2. Main Page (Pokemon List)

#### TC-FE-006: Display Pokemon Grid
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User authenticated |
| **Steps** | 1. Navigate to main page |
| **Expected Result** | Grid of Pokemon cards displayed with images, names, numbers |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-007: Loading State
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User authenticated |
| **Steps** | 1. Navigate to main page<br>2. Observe while loading |
| **Expected Result** | Spinner and "Loading Pokemon..." text displayed |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-008: Search Functionality
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page |
| **Test Data** | Search term: "char" |
| **Steps** | 1. Type "char" in search box |
| **Expected Result** | List filters to show only Pokemon with "char" in name (Charmander, Charmeleon, Charizard) |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-009: Sort by Number
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page |
| **Steps** | 1. Click "# Number" button<br>2. Click again to toggle order |
| **Expected Result** | Pokemon sorted by number, toggle between ASC/DESC |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-010: Sort by Name
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page |
| **Steps** | 1. Click "A-Z Name" button<br>2. Click again to toggle order |
| **Expected Result** | Pokemon sorted alphabetically, toggle between ASC/DESC |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-011: Pagination - Next Page
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page, page 1 |
| **Steps** | 1. Click next page button (right arrow) |
| **Expected Result** | Page 2 displayed, page indicator shows "Page 2 of X" |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-012: Pagination - Previous Page
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on page 2 |
| **Steps** | 1. Click previous page button (left arrow) |
| **Expected Result** | Page 1 displayed |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-013: Pagination - First Page Disabled
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User on page 1 |
| **Steps** | 1. Observe previous button state |
| **Expected Result** | Previous button is disabled |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-014: Pagination - Last Page Disabled
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User on last page |
| **Steps** | 1. Navigate to last page<br>2. Observe next button state |
| **Expected Result** | Next button is disabled |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-015: Click Pokemon Card
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page |
| **Steps** | 1. Click on a Pokemon card |
| **Expected Result** | Navigate to Pokemon detail page |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-016: Logout Button
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on main page |
| **Steps** | 1. Click "Logout" button |
| **Expected Result** | Token removed, redirected to login page |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

### 3. Detail Page

#### TC-FE-017: Display Pokemon Details
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User clicks on a Pokemon |
| **Steps** | 1. Navigate to /pokemon/25 |
| **Expected Result** | Display: name, image, types, height, weight, stats, abilities, moves |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-018: Type-Based Header Color
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User on detail page |
| **Test Data** | Fire type Pokemon (Charmander) |
| **Steps** | 1. Navigate to Charmander detail |
| **Expected Result** | Header has fire-type gradient (orange) |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-019: Stats Display
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on detail page |
| **Steps** | 1. Check stats section |
| **Expected Result** | All 6 stats displayed: HP, Attack, Defense, Sp. Attack, Sp. Defense, Speed with progress bars |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-020: Back Navigation
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Preconditions** | User on detail page |
| **Steps** | 1. Click "Back" button |
| **Expected Result** | Navigate back to main page |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

#### TC-FE-021: Pokemon Not Found
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Preconditions** | User authenticated |
| **Steps** | 1. Navigate to /pokemon/99999 |
| **Expected Result** | Error message "Pokemon not found" with back to home button |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

## Integration Testing

### TC-INT-001: Complete User Flow
| Field | Value |
|-------|-------|
| **Priority** | Critical |
| **Steps** | 1. Go to app URL<br>2. Login with admin/admin<br>3. View Pokemon list<br>4. Search for "bulba"<br>5. Click on Bulbasaur<br>6. View details<br>7. Go back<br>8. Logout |
| **Expected Result** | All steps complete successfully without errors |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-INT-002: Session Persistence
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Login<br>2. Close browser tab<br>3. Open new tab to app URL |
| **Expected Result** | User remains authenticated (token in localStorage) |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-INT-003: Token Expiration Handling
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Steps** | 1. Login<br>2. Manually modify token in localStorage<br>3. Try to fetch pokemons |
| **Expected Result** | 401 error, redirected to login |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

## Security Testing

### TC-SEC-001: Protected Route Without Auth
| Field | Value |
|-------|-------|
| **Priority** | Critical |
| **Steps** | 1. Clear localStorage<br>2. Navigate to / |
| **Expected Result** | Redirected to /login |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-SEC-002: Login Page With Auth
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Login successfully<br>2. Navigate to /login |
| **Expected Result** | Redirected to / (main page) |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-SEC-003: Direct API Access Without Token
| Field | Value |
|-------|-------|
| **Priority** | Critical |
| **Steps** | 1. Use curl/Postman to GET /pokemons without Authorization header |
| **Expected Result** | 401 Unauthorized response |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-SEC-004: Invalid Token
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Use curl/Postman with fake JWT token |
| **Expected Result** | 401 Unauthorized response |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

## Responsive Testing

### TC-RESP-001: Desktop Layout (1920x1080)
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Set viewport to 1920x1080<br>2. Check all pages |
| **Expected Result** | Grid shows 5-6 cards per row, centered content, max-width 1200px |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-RESP-002: Tablet Layout (768x1024)
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Set viewport to 768x1024<br>2. Check all pages |
| **Expected Result** | Grid shows 3-4 cards per row, header stacks vertically, controls adjust |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-RESP-003: Mobile Layout (375x667)
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Set viewport to 375x667<br>2. Check all pages |
| **Expected Result** | Grid shows 2 cards per row, sort buttons stack vertically, touch-friendly |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-RESP-004: Small Mobile (320x568)
| Field | Value |
|-------|-------|
| **Priority** | Medium |
| **Steps** | 1. Set viewport to 320x568<br>2. Check all pages |
| **Expected Result** | All content visible, no horizontal scroll, readable text |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-RESP-005: Login Page Responsive
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Test login page on all viewports |
| **Expected Result** | Form centered, card adapts to screen size |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

### TC-RESP-006: Detail Page Responsive
| Field | Value |
|-------|-------|
| **Priority** | High |
| **Steps** | 1. Test detail page on all viewports |
| **Expected Result** | Image scales, stats readable, content stacks appropriately |
| **Actual Result** | |
| **Status** | ⬜ Not Tested |

---

## Test Execution Checklist

### Pre-Test Setup
- [ ] Backend Docker container running (`docker compose up`)
- [ ] Frontend dev server running (`npm run dev`)
- [ ] Database seeded with users
- [ ] Browser DevTools ready for network inspection

### Test Execution Order
1. [ ] Backend API tests (using curl/Postman)
2. [ ] Frontend unit tests (if applicable)
3. [ ] Integration tests (manual flow)
4. [ ] Security tests
5. [ ] Responsive tests
6. [ ] Cross-browser tests

### Post-Test Actions
- [ ] Document all bugs found
- [ ] Update test status
- [ ] Generate test summary report
- [ ] Notify PM of results

---

## Bug Report Template

```markdown
### Bug: [Descriptive title]

**ID**: BUG-XXX
**Severity**: Critical / High / Medium / Low
**Component**: Frontend / Backend
**Found in Test Case**: TC-XX-XXX

**Environment**:
- Browser: [Chrome/Firefox/Safari/Edge + version]
- OS: [macOS/Windows/Linux]
- Viewport: [dimensions]

**Steps to Reproduce**:
1. Step one
2. Step two
3. Step three

**Expected Result**:
What should happen

**Actual Result**:
What actually happened

**Screenshots/Videos**:
[Attach if applicable]

**Console Errors**:
```
[Paste any console errors]
```

**Network Errors**:
[Note any failed requests]

**Additional Notes**:
[Any other relevant information]
```

---

## Test Summary Template

### Test Execution Summary

| Category | Total | Passed | Failed | Blocked | Not Run |
|----------|-------|--------|--------|---------|---------|
| Backend | 16 | | | | |
| Frontend | 21 | | | | |
| Integration | 3 | | | | |
| Security | 4 | | | | |
| Responsive | 6 | | | | |
| **Total** | **50** | | | | |

### Critical Bugs Found
| Bug ID | Title | Severity | Status |
|--------|-------|----------|--------|
| | | | |

### Recommendations
- [ ] List any recommendations for fixes or improvements

### Sign-Off
- [ ] QA Agent: [Date]
- [ ] PM Review: [Date]

---

*Last Updated: 2026-01-12*
