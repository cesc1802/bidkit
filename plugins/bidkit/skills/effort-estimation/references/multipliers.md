# Risk Factors & Multipliers

Apply these multipliers to base estimates to account for risk and complexity.

## Requirements Clarity

| Clarity Level | Multiplier |
|---------------|------------|
| Well-defined specs | 1.0x |
| Some ambiguity | 1.2x |
| Significant ambiguity | 1.5x |
| Vague/evolving | 1.8x |

## Team Experience

| Team Composition | Multiplier |
|------------------|------------|
| Expert team | 0.8x |
| Experienced team | 1.0x |
| Mixed experience | 1.2x |
| Junior-heavy | 1.5x |
| New team (unfamiliar) | 1.3x |

## Technology Familiarity

| Familiarity | Multiplier |
|-------------|------------|
| Well-known stack | 0.9x |
| Familiar stack | 1.0x |
| Some new tech | 1.2x |
| Mostly new tech | 1.5x |

## Project Complexity

| Factor | Multiplier |
|--------|------------|
| Complex integrations | 1.3-1.5x |
| Legacy system work | 1.4-1.6x |
| High security requirements | 1.2-1.4x |
| Compliance (HIPAA, SOC2) | 1.3-1.5x |
| Multi-timezone team | 1.1-1.2x |

## Buffer Guidelines

| Risk Level | Buffer |
|------------|--------|
| Low risk | 15-20% |
| Medium risk | 25-35% |
| High risk | 40-50% |

## Buffer Allocation

| Category | Buffer |
|----------|--------|
| Technical uncertainty | 10-15% |
| Requirement changes | 10-20% |
| External dependencies | 5-10% |
| Team availability | 5-10% |
| Unforeseen issues | 10-15% |

## Example Calculation

```
Base estimate: 100 MD
Requirements: Some ambiguity (1.2x) = 120 MD
Team: Mixed experience (1.2x) = 144 MD
Buffer: Medium risk (30%) = 187 MD

Final estimate: 187 man-days
```

## Red Flags (Add Extra Buffer)

- Client unclear on requirements
- Multiple stakeholders with different priorities
- Tight deadline with large scope
- Dependency on third-party deliverables
- First project with this client
