---
name: user-story-generation
description: Generate user stories with acceptance criteria from requirements. Triggers on user story creation, AC writing, INVEST validation, backlog generation.
license: MIT
---

# User Story Generation

Generate structured user stories with acceptance criteria from analyzed requirements, ready for estimation and architecture design.

## When to Use

- Generating user stories from FR tables in `analysis/requirements.md`
- Writing acceptance criteria in Gherkin format
- Validating stories against INVEST criteria
- Building a backlog for estimation
- Bridging requirements analysis and architecture design

## Core Workflow

### 1. Determine Mode

- **Bulk mode** (default): Read FR table from `analysis/requirements.md` in active bid folder
- **Single mode**: Accept a free-form feature description from user
- **Filtered mode**: Generate stories only for FRs matching a module/epic filter

### 2. Collect Input

- Read `.active-bid` to resolve bid folder path
- Read `analysis/requirements.md` — locate FR tables (FR-001, FR-002, etc.)
- If `requirements.md` missing: warn user to run `/bidkit:analyze-rfp` first, offer single mode fallback
- If filter argument provided: match FRs by module name or ID prefix

### 3. Generate User Stories

For each FR or feature description:
1. Identify the actor/role (from FR actor field or infer from context)
2. Write story: **"As a [role], I want [goal], so that [benefit]"**
3. Assign priority (carry forward from FR priority or assess)
4. Group stories by epic/module
5. Apply `templates/user-story-template.md` structure

### 4. INVEST Validation

Self-check each story against `references/invest-criteria.md`:

| Criterion | Check |
|-----------|-------|
| Independent | Delivers value without depending on other stories |
| Negotiable | Implementation details flexible |
| Valuable | Clear user or business value stated |
| Estimable | Enough detail for team to size |
| Small | Fits in one sprint (1-5 days effort) |
| Testable | Clear pass/fail criteria derivable |

Flag stories that fail any criterion with a note explaining the gap.

### 5. Generate Acceptance Criteria

For each story, write minimum 3 AC scenarios using `templates/ac-template.md`:
1. **Happy path** — standard successful flow
2. **Edge case** — boundary condition or alternative path
3. **Negative case** — error handling or invalid input

Use Gherkin Given/When/Then format for each scenario.

### 6. Quality Gate + Output

- Run `checklists/quality-checklist.md` against all generated stories
- Save output to `analysis/user-stories.md` in active bid folder
- Update bid `README.md`: check "User Stories" item if exists

## References

| Topic | File |
|-------|------|
| User story template | `templates/user-story-template.md` |
| AC template | `templates/ac-template.md` |
| INVEST criteria | `references/invest-criteria.md` |
| Complete examples | `references/examples.md` |
| Quality checklist | `checklists/quality-checklist.md` |

## Output Requirements

Every user story output must include:
- Story ID (US-001, US-002, etc.)
- Epic/module grouping
- Story statement in standard format
- Priority (P0/P1/P2)
- INVEST validation summary
- Minimum 3 acceptance criteria per story
- Traceability back to FR IDs

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis (input), effort-estimation (downstream), architecture-design (downstream)

## Best Practices

1. Always trace stories back to source FRs for audit trail
2. Keep stories small — split if estimated effort exceeds 5 days
3. Write AC from the user's perspective, not the developer's
4. Use concrete values in Gherkin scenarios (not "valid input" — say "email: user@example.com")
5. Group by epic first, then prioritize within each epic
6. Flag ambiguous FRs as needing clarification rather than guessing
