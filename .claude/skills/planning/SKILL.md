---
name: planning
description: Plan implementations, design architectures, create technical roadmaps with detailed phases. Use for feature planning, system design, solution architecture, implementation strategy, phase documentation.
license: MIT
---

# Planning

Create detailed technical implementation plans through research, codebase analysis, and solution design.

## When to Use

- Planning new feature implementations
- Architecting system designs
- Creating implementation roadmaps
- Breaking down complex requirements
- Assessing technical trade-offs

## Quick Reference

**Principles:** YAGNI, KISS, DRY - Be honest, brutal, concise.

**Output:** Plan file path + summary. DO NOT implement code.

**Location:** Always in CURRENT WORKING PROJECT DIRECTORY, never user directory.

## Core Workflow

1. **Research** - Load `references/research-phase.md` (skip if researcher reports provided)
2. **Codebase** - Load `references/codebase-understanding.md` (skip if scout reports provided)
3. **Design** - Load `references/solution-design.md`
4. **Organize** - Load `references/plan-organization.md`
5. **Output** - Load `references/output-standards.md`

## References

| Topic | File |
|-------|------|
| Research Phase | `references/research-phase.md` |
| Codebase Understanding | `references/codebase-understanding.md` |
| Solution Design | `references/solution-design.md` |
| Plan Organization | `references/plan-organization.md` |
| Output Standards | `references/output-standards.md` |
| Active Plan State | `references/active-plan-state.md` |

## Plan Directory Structure

```
plans/{date}-plan-name/
├── research/          # Researcher reports
├── reports/           # Analysis reports
├── scout/             # Scout reports
├── plan.md            # Main plan
└── phase-XX-*.md      # Phase documents
```

## Output Requirements

- DO NOT implement code - only create plans
- Respond with plan file path and summary
- Include code snippets/pseudocode when clarifying
- Provide multiple options with trade-offs
- Respect `./docs/development-rules.md`

## Agent Integration

**Primary Agent:** planner

**Related Skills:** architecture-design, rfp-analysis

## Best Practices

1. Be thorough and specific - plans should work for junior developers
2. Research thoroughly when uncertain - don't assume
3. Consider security, performance, and maintainability
