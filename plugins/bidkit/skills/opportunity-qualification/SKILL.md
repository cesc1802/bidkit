---
name: opportunity-qualification
description: Evaluate opportunities for fit, win probability, and strategic value. Triggers on lead assessment, go/no-go decisions, bid qualification, opportunity scoring.
license: MIT
---

# Opportunity Qualification

Evaluate whether a business opportunity is worth pursuing based on fit, win probability, and strategic value.

## When to Use

- Evaluating new RFP/RFQ received
- Making go/no-go bid decisions
- Prioritizing multiple opportunities
- Assessing strategic value of deals
- Pre-qualification screening

## Quick Reference

| Pattern | Use Case |
|---------|----------|
| Initial Screen | Quick assessment of lead worth exploring |
| Full Qualification | Comprehensive scoring before bid commitment |
| Competitive Analysis | Win probability assessment |
| Portfolio Fit | Strategic alignment evaluation |

## Core Workflow

1. **Screen** - Initial viability check (Gate 1: "Có đáng nhìn?")
2. **Qualify** - Deep assessment with scoring matrix
3. **Decide** - Go/No-Go recommendation (Gate 2)
4. **Document** - Record decision rationale

## Qualification Framework

### BANT+ Criteria

| Criterion | Weight | Score 1-5 |
|-----------|--------|-----------|
| **B**udget | 20% | Is budget realistic for scope? |
| **A**uthority | 15% | Can contact make buying decision? |
| **N**eed | 20% | Is there genuine business need? |
| **T**imeline | 15% | Is timeline achievable? |
| **F**it | 15% | Does it match our expertise? |
| **W**in Probability | 15% | Can we realistically win? |

### Scoring Guidelines

| Score | Meaning |
|-------|---------|
| 5 | Excellent - Strong positive indicators |
| 4 | Good - Minor concerns only |
| 3 | Average - Notable gaps or unknowns |
| 2 | Poor - Significant concerns |
| 1 | Dealbreaker - Major red flags |

### Decision Thresholds

| Total Score | Recommendation |
|-------------|----------------|
| 4.0 - 5.0 | **GO** - Pursue aggressively |
| 3.0 - 3.9 | **CONDITIONAL** - Proceed with caution |
| 2.0 - 2.9 | **REVIEW** - Seek additional info |
| < 2.0 | **NO-GO** - Decline politely |

## Red Flags (Automatic No-Go)

- Budget < 50% of estimated cost
- Deadline impossible to meet
- Technology stack we don't support
- Legal/compliance blockers
- Conflict of interest
- Payment history concerns
- RFP designed for specific competitor

## Green Lights (Strong Indicators)

- Existing relationship with customer
- Repeat business from satisfied client
- Strategic technology area
- Reference-able project potential
- Clear decision timeline
- Adequate budget confirmed

## References

| Topic | File |
|-------|------|
| Scoring Matrix | `references/scoring-matrix.md` |
| Red Flags Guide | `references/red-flags.md` |
| Win Probability | `references/win-probability.md` |
| Output Template | `references/output-template.md` |

## Output Format

```markdown
# Opportunity Qualification - [Project Name]

## Quick Summary
| Attribute | Value |
|-----------|-------|
| Client | [Name] |
| Estimated Value | [Range] |
| Deadline | [Date] |
| Overall Score | [X.X/5.0] |
| Recommendation | [GO/NO-GO/CONDITIONAL] |

## Scoring Breakdown
| Criterion | Score | Notes |
|-----------|-------|-------|
| Budget | X/5 | [Rationale] |
| Authority | X/5 | [Rationale] |
| Need | X/5 | [Rationale] |
| Timeline | X/5 | [Rationale] |
| Fit | X/5 | [Rationale] |
| Win Probability | X/5 | [Rationale] |

## Red Flags Identified
- [Flag 1]
- [Flag 2]

## Green Lights
- [Positive 1]
- [Positive 2]

## Recommendation
[Detailed reasoning for GO/NO-GO decision]

## Next Steps (if GO)
1. [Action item]
2. [Action item]
```

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis

## Best Practices

1. Never skip qualification - even for "sure things"
2. Document all assumptions in scoring
3. Revisit score if new information emerges
4. Track qualification accuracy over time
