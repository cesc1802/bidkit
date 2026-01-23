---
name: effort-estimation
description: Estimate software development effort using PERT, story points, and component-based techniques. Triggers on effort estimation, timeline planning, resource allocation, project sizing.
license: MIT
---

# Effort Estimation

Accurately estimate effort for software development projects using industry-standard techniques.

## When to Use

- Estimating project effort and timeline
- Creating work breakdown structures
- Planning sprints and resources
- Proposal effort calculations

## Core Techniques

### PERT (Program Evaluation and Review Technique)

```
Expected = (O + 4M + P) / 6
```
- **O** = Optimistic (best case)
- **M** = Most Likely (realistic)
- **P** = Pessimistic (worst case)

### Story Points (Fibonacci)

| Points | Effort | Man-Days |
|--------|--------|----------|
| 1 | Trivial | 0.25 |
| 2 | Simple | 0.5 |
| 3 | Small | 1 |
| 5 | Medium | 2.5 |
| 8 | Large | 5 |
| 13 | Very large | 10 |
| 21 | Epic (break down) | 15+ |

### T-Shirt Sizing

| Size | Complexity | Man-Days |
|------|------------|----------|
| XS | Very simple | 0.5-1 |
| S | Simple | 1-2 |
| M | Medium | 3-5 |
| L | Complex | 5-10 |
| XL | Very complex | 10-20 |

## Quick Reference

**Team capacity:** 6 productive hours/day (8h - meetings - context switching)

**Sprint capacity:** `Developers × 6h × Days / 8h` = man-days

**Always include:**
- Testing: 20-30% of dev time
- Code review: 10-15%
- Bug fixes: 10-15%
- Buffer: 15-25%

## References

| Topic | File |
|-------|------|
| Component estimates | `references/components.md` |
| Risk multipliers | `references/multipliers.md` |
| Breakdown template | `references/template.md` |

## Estimation Checklist

- [ ] Requirements understood?
- [ ] All features identified?
- [ ] Testing effort included?
- [ ] DevOps/deployment added?
- [ ] Risk buffer applied?
- [ ] Team availability confirmed?

## Output Requirements

Every estimation must include:
- Breakdown by feature/module
- Effort in man-days with ranges
- Timeline with milestones
- Team composition
- Assumptions documented
- Risk buffer (15-25%)

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis, architecture-design

## Best Practices

1. Never give single-point estimates - always use ranges (O/M/P)
2. Break down tasks to max 3 days - if larger, decompose further
3. Include testing (20-30%) and buffer (15-25%) in every estimate
