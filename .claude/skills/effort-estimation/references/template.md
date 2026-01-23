# Effort Breakdown Template

## Feature Breakdown Example

```
Feature: User Authentication

┌──────────────────────────────────────────────────────┐
│ Activity                        │ Effort │ Role     │
├─────────────────────────────────┼────────┼──────────┤
│ 1. API Design & Documentation   │  1 MD  │ Lead     │
│ 2. Database Schema              │  0.5   │ Backend  │
│ 3. Backend Implementation       │        │          │
│    - Login endpoint             │  1     │ Backend  │
│    - Register endpoint          │  1.5   │ Backend  │
│    - Password reset             │  2     │ Backend  │
│    - Email verification         │  1     │ Backend  │
│ 4. Frontend Implementation      │        │          │
│    - Login page                 │  1     │ Frontend │
│    - Register page              │  1.5   │ Frontend │
│    - Forgot password flow       │  1     │ Frontend │
│ 5. Unit Tests                   │  2     │ Dev      │
│ 6. Integration Tests            │  1     │ Dev      │
│ 7. Code Review                  │  1     │ Team     │
│ 8. Bug Fixes                    │  1     │ Dev      │
├─────────────────────────────────┼────────┼──────────┤
│ SUBTOTAL                        │ 15.5   │          │
│ + 20% Buffer                    │  3.1   │          │
│ FINAL ESTIMATE                  │ 18.6   │          │
└─────────────────────────────────┴────────┴──────────┘
```

## Sprint Capacity Calculation

```
Team: 3 developers
Sprint: 2 weeks (10 working days)
Productive hours: 6/day

Capacity = 3 × 6h × 10 days / 8h = 22.5 man-days
```

## Project Summary Template

```
PROJECT ESTIMATION SUMMARY
==========================

Total Effort: X man-days (range: X-Y)
Timeline: X weeks
Team Size: X developers

BREAKDOWN BY PHASE
------------------
| Phase          | Effort | Duration |
|----------------|--------|----------|
| Discovery      |   X MD |  X weeks |
| Development    |   X MD |  X weeks |
| Testing        |   X MD |  X weeks |
| Deployment     |   X MD |  X weeks |

BREAKDOWN BY MODULE
-------------------
| Module         | Effort | Priority |
|----------------|--------|----------|
| Module A       |   X MD |    P0    |
| Module B       |   X MD |    P1    |

ASSUMPTIONS
-----------
1. [Assumption]
2. [Assumption]

RISKS & BUFFER
--------------
Buffer included: X% (Y man-days)
Key risks:
- [Risk 1]
- [Risk 2]
```
