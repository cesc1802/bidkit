---
description: Generate user stories with acceptance criteria from analyzed requirements
argument-hint: "[module-filter]"
---

💡💡💡
Activate `user-story-generation` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`generate-user-stories`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments

- $MODULE_FILTER = $ARGUMENTS (optional module/epic name to filter FRs)

## Mission

Generate structured user stories with Gherkin acceptance criteria from the analyzed requirements in the active bid folder.

## Prerequisites

- Read `${CLAUDE_PLUGIN_ROOT}/rules/proposal-rules.md` for output standards
- **Terminology**: Read `analysis/glossary.md` (the bid's Ubiquitous Language) and use its canonical terms in story titles, roles, and acceptance criteria; tag each story with its bounded context. If a new domain term arises, add it to the glossary first.

## Workflow

### 1. Resolve Active Bid

- Read `.active-bid` to get bid folder path
- If `.active-bid` missing: stop and tell user to run `/bidkit:set` first

### 2. Check Prerequisites

- Check if `analysis/requirements.md` exists in the active bid folder
- If missing:
  - Warn: "No requirements.md found. Run `/bidkit:analyze-rfp` first."
  - Offer fallback: "Or describe a feature and I'll generate user stories in single mode."
  - If user provides feature description: proceed in single mode (skip FR table parsing)

### 3. Determine Mode

- **Bulk mode** (no $MODULE_FILTER): Generate stories for ALL FRs in `analysis/requirements.md`
- **Filtered mode** ($MODULE_FILTER provided): Only generate stories for FRs matching the module/epic name or FR-ID prefix
- **Single mode** (fallback): Generate stories from user-provided feature description

### 4. Generate User Stories

- Read the FR tables from `analysis/requirements.md`
- For each FR (or filtered subset):
  1. Extract actor, description, priority
  2. Write story in "As a [role], I want [goal], so that [benefit]" format
  3. Assign story ID (US-001, US-002, etc.)
  4. Group by epic/module
- Apply `templates/user-story-template.md` structure
- Validate each story against `references/invest-criteria.md`

### 5. Generate Acceptance Criteria

- For each story, write minimum 3 Gherkin scenarios using `templates/ac-template.md`:
  - Happy path
  - Edge case
  - Negative/error case
- Use concrete values in scenarios, not placeholders

### 6. Quality Gate

- Run `checklists/quality-checklist.md` against all stories
- Fix any failures before saving

## Output

Save to active bid's `analysis/user-stories.md`.

Format as structured markdown with:
- Summary table (ID, Epic, Title, Priority, FR Source)
- Detailed stories grouped by epic
- Each story with INVEST validation + Gherkin AC

## Status Update

After saving:
1. Update bid's `README.md`: check "User Stories" item if it exists: `- [x] User Stories`
2. Report count: "Generated {N} user stories from {M} functional requirements"
