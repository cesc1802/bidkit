# Component Estimation Reference

All estimates in man-days (MD).

## Frontend Components

| Component | Simple | Medium | Complex |
|-----------|--------|--------|---------|
| Static Page | 0.5 | 1 | 2 |
| Form (CRUD) | 1 | 2 | 4 |
| Dashboard | 2 | 4 | 8 |
| Data Table | 1 | 3 | 5 |
| Charts/Visualization | 1 | 3 | 6 |
| File Upload | 1 | 2 | 4 |
| Real-time Updates | 2 | 4 | 8 |
| Complex Wizard | 2 | 5 | 10 |
| Search/Filter | 1 | 2 | 4 |
| Authentication UI | 1 | 2 | 4 |

## Backend Components

| Component | Simple | Medium | Complex |
|-----------|--------|--------|---------|
| REST Endpoint | 0.5 | 1 | 2 |
| CRUD Service | 1 | 2 | 4 |
| Business Logic | 2 | 4 | 8 |
| External Integration | 2 | 5 | 10 |
| Background Job | 1 | 3 | 6 |
| Webhook Handler | 1 | 2 | 4 |
| File Processing | 1 | 3 | 6 |
| Report Generation | 2 | 5 | 10 |
| Email/Notification | 1 | 2 | 4 |
| Auth/Authorization | 2 | 4 | 8 |

## Database Work

| Task | Estimate (MD) |
|------|---------------|
| Simple table design | 0.5 |
| Complex schema (10+ tables) | 3-5 |
| Migration script | 0.5-1 |
| Stored procedure | 1-2 |
| Performance optimization | 2-5 |
| Data migration | 2-10 |
| Index optimization | 1-2 |

## Infrastructure

| Task | Estimate (MD) |
|------|---------------|
| Basic cloud setup | 2-3 |
| Kubernetes cluster | 5-10 |
| CI/CD pipeline | 3-5 |
| Monitoring/logging | 2-4 |
| Security hardening | 3-5 |
| Auto-scaling config | 2-3 |
| SSL/DNS setup | 0.5-1 |
| Load balancer | 1-2 |

## Testing

| Type | % of Dev Effort |
|------|-----------------|
| Unit tests | 20-30% |
| Integration tests | 15-25% |
| E2E tests | 10-20% |
| Performance tests | 5-10% |
| Security testing | 5-10% |

## Complexity Indicators

**Simple:** Well-defined, standard patterns, no integrations
**Medium:** Some business logic, 1-2 integrations, moderate complexity
**Complex:** Heavy business logic, multiple integrations, edge cases, real-time
