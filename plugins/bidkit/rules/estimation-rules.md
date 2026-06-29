# Estimation Rules

## Core Principles

### 1. Always Use Ranges
- Never provide single-point estimates
- Use optimistic/realistic/pessimistic ranges
- PERT formula: `(O + 4R + P) / 6`

### 2. Break Down Before Estimating
- Estimate tasks, not features
- Maximum task size: 3 days
- If larger, break it down further

### 3. Include All Activities
- Development time
- Code review time
- Testing time
- Bug fixing time
- Documentation time
- Meeting/communication overhead

### 4. Account for Reality
- Developers are not 100% productive
- Assume 6 productive hours per 8-hour day
- Account for meetings, context switching

## Estimation Reference Table

### Frontend Development

| Complexity | Description | Estimate (MD) |
|------------|-------------|---------------|
| Simple | Static page, basic forms | 0.5 - 1 |
| Medium | Interactive UI, state management | 2 - 3 |
| Complex | Rich interactions, real-time updates | 4 - 6 |
| Very Complex | Complex visualizations, animations | 7 - 10 |

### Backend Development

| Complexity | Description | Estimate (MD) |
|------------|-------------|---------------|
| Simple | CRUD API endpoint | 0.5 - 1 |
| Medium | Business logic, validations | 2 - 3 |
| Complex | External integrations, workflows | 4 - 6 |
| Very Complex | Distributed transactions, complex algorithms | 7 - 10 |

### Database Work

| Task | Estimate (MD) |
|------|---------------|
| Simple schema design | 1 - 2 |
| Complex schema design | 3 - 5 |
| Migration script | 0.5 - 1 |
| Query optimization | 1 - 3 |
| Data migration | 2 - 5 |

### Infrastructure

| Task | Estimate (MD) |
|------|---------------|
| Basic cloud setup | 2 - 3 |
| CI/CD pipeline | 3 - 5 |
| Kubernetes setup | 5 - 8 |
| Monitoring setup | 2 - 4 |
| Security hardening | 3 - 5 |

### Testing

| Type | Estimate (% of dev) |
|------|---------------------|
| Unit tests | 20 - 30% |
| Integration tests | 15 - 25% |
| E2E tests | 10 - 20% |
| Performance tests | 5 - 10% |

## Standard Multipliers

### Team Experience

| Level | Multiplier |
|-------|------------|
| Expert team | 0.8x |
| Experienced team | 1.0x |
| Mixed experience | 1.2x |
| Junior-heavy team | 1.5x |

### Requirement Clarity

| Clarity | Multiplier |
|---------|------------|
| Very clear, detailed specs | 0.9x |
| Clear with minor gaps | 1.0x |
| Moderate ambiguity | 1.3x |
| Significant ambiguity | 1.5x |

### Technology Familiarity

| Familiarity | Multiplier |
|-------------|------------|
| Well-known stack | 0.9x |
| Familiar stack | 1.0x |
| Some new technologies | 1.2x |
| Mostly new technologies | 1.5x |

## Buffer Guidelines

### Standard Buffer

| Risk Level | Buffer |
|------------|--------|
| Low risk | 15 - 20% |
| Medium risk | 25 - 35% |
| High risk | 40 - 50% |

### Buffer Allocation

| Category | Buffer |
|----------|--------|
| Technical uncertainty | 10 - 15% |
| Requirement changes | 10 - 20% |
| External dependencies | 5 - 10% |
| Team availability | 5 - 10% |
| Unforeseen issues | 10 - 15% |

## Phase Distribution (Typical)

| Phase | % of Total |
|-------|------------|
| Discovery & Design | 10 - 15% |
| Development | 50 - 60% |
| Testing & QA | 20 - 25% |
| Deployment & Launch | 5 - 10% |

## Common Pitfalls to Avoid

1. **Optimism Bias** - Always add buffer
2. **Forgetting Integration** - Time to connect components
3. **Ignoring DevOps** - Infrastructure takes time
4. **Skipping Testing** - Include QA from start
5. **Missing Documentation** - Technical and user docs
6. **No Bug Fix Time** - Bugs will happen
7. **Scope Creep** - Estimate only what's defined

## Presentation Guidelines

### Do
- Show methodology used
- Explain assumptions clearly
- Present ranges, not exact numbers
- Break down by module/phase
- Include confidence level

### Don't
- Commit to exact dates without buffer
- Hide assumptions
- Ignore known risks
- Provide estimates without breakdown
- Promise features not in scope
