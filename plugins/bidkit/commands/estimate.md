---
description: Generate effort estimation and project timeline
argument-hint: "[risk-buffer-%]"
---

💡💡💡💡
Activate `effort-estimation` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`estimate`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments

- $BUFFER = $ARGUMENTS (risk buffer percentage, default: 20%)

## Mission

Generate comprehensive effort estimation and project timeline with work breakdown structure.

## Prerequisites

- Run `/bidkit:design-architecture` and `/bidkit:tech-stack` first
- **Terminology**: Read `analysis/glossary.md` (the bid's Ubiquitous Language) and label WBS modules/features with their canonical terms and bounded contexts so estimates trace back to requirements and architecture.
- Read `${CLAUDE_PLUGIN_ROOT}/rules/estimation-rules.md` for guidelines

## Workflow

1. **Create Work Breakdown Structure (WBS)**
   - Phases: Discovery, Development, Testing, Deployment
   - Modules: Based on architecture components
   - Features: Within each module
   - Tasks: Max 3 days each

2. **Estimate Each Task (PERT)**
   ```
   Expected = (Optimistic + 4×Realistic + Pessimistic) / 6
   ```

   Reference (man-days):
   | Component | Simple | Medium | Complex |
   |-----------|--------|--------|---------|
   | Static Page | 0.5 | 1 | 2 |
   | CRUD Form | 1 | 2 | 4 |
   | Dashboard | 2 | 4 | 8 |
   | REST Endpoint | 0.5 | 1 | 2 |
   | Business Logic | 2 | 4 | 8 |
   | Integration | 2 | 5 | 10 |

3. **Define Team Structure**
   - Roles needed (Tech Lead, Senior Dev, Mid Dev, QA, DevOps)
   - Allocation percentages
   - Responsibilities

4. **Create Timeline**
   - Map tasks to sprints/weeks
   - Identify dependencies
   - Define milestones
   - Create Gantt chart (Mermaid)

5. **Apply Risk Buffer**
   - Low risk: 15-20%
   - Medium risk: 25-35%
   - High risk: 40-50%

## Output

Save to active bid's `estimates/effort.md` (check `.active-bid` for path).

Include:
- Summary table (Total Effort, Duration, Team Size, Buffer)
- Work Breakdown by phase and module
- Detailed task tables with role and days
- Timeline with Gantt chart (Mermaid)
- Milestones table
- Team Structure
- Assumptions list
- Risk Buffer breakdown

## Status Update

After saving the effort estimation, update the bid's `README.md`:
1. Check the "Effort Estimation" checkbox: `- [x] Effort Estimation`
