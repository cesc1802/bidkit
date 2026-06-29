---
description: Show detailed status of the active bid.
argument-hint:
---

💡

## Arguments

None required. Uses the active bid from `.active-bid` file.

## Mission

Display comprehensive status dashboard for the active bid including progress, documents, and next steps. The progress section is **contract-driven**: it iterates the full lifecycle from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` rather than a hardcoded phase list.

## Required Reading

Read `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` and `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` (see "Lifecycle Status Mapping"). This command is read-only — it must not mutate any artifact.

## Workflow

1. **Get Active Bid**
   Read `.active-bid` file. If empty, show available commands.

2. **Read Bid Contents**
   - Parse README.md for overview and client info
   - Check file existence in each subfolder
   - Get file sizes and modification dates

3. **Derive Lifecycle Progress (contract-driven)**
   For each command in `next_step_order`, stat its `outputs` paths under the active bid root and assign a status from the contract vocabulary (`recommended` / `in-progress` / `completed` / `skipped` / `not-needed`):
   - all `outputs` exist → `completed`
   - some `outputs` exist → `in-progress`
   - no `outputs`, `requires` satisfied → `recommended`
   - no `outputs`, `requires` unmet → blocked (note the missing upstream step)
   - `optional` command, no output, no opt-in → `not-needed`

   Compute overall % from `completed / total applicable steps` (exclude `not-needed`/`skipped` from the denominator). Do **not** hardcode a fixed number of phases — the count comes from the contract.

4. **Display Status Dashboard**
   ```
   ================================================================================
                             BID STATUS DASHBOARD
   ================================================================================

   Bid: [Name]
   Path: [Path]
   Status: [Status]
   Created: [Date]

   --------------------------------------------------------------------------------
   CLIENT INFORMATION
   --------------------------------------------------------------------------------
   Name: [value]
   Contact: [value]
   Deadline: [value]

   --------------------------------------------------------------------------------
   LIFECYCLE PROGRESS   (from ${CLAUDE_PLUGIN_ROOT}/core/contract.yaml — next_step_order)
   --------------------------------------------------------------------------------
   [status] qualify                 [output path · presence/last-modified]
   [status] analyze-rfp             [output path · presence/last-modified]
   [status] qa-session              [output path · presence/last-modified]
   [status] generate-user-stories   [output path · presence/last-modified]
   [status] design-architecture     [output path · presence/last-modified]
   [status] tech-stack              [output path · presence/last-modified]
   [status] estimate                [output path · presence/last-modified]
   [status] generate-proposal       [output path · presence/last-modified]
   [status] prepare-presentation    [output path · presence/last-modified]
   [status] negotiate               [output path · presence/last-modified]

   ([status] = completed / in-progress / recommended / skipped / not-needed,
    one row per step in next_step_order — never a hardcoded count)

   Overall: X% complete (completed of applicable steps)

   --------------------------------------------------------------------------------
   SOURCE DOCUMENTS
   --------------------------------------------------------------------------------
   [list files in source/ or "empty"]

   --------------------------------------------------------------------------------
   NEXT STEPS
   --------------------------------------------------------------------------------
   [the first recommended/blocked step from LIFECYCLE PROGRESS, same logic as
    /bidkit:next — name the exact command to run]

   --------------------------------------------------------------------------------
   QUICK COMMANDS
   --------------------------------------------------------------------------------
   /bidkit:next           /bidkit:do "<free text>"
   /bidkit:analyze-rfp    /bidkit:design-architecture
   /bidkit:tech-stack     /bidkit:estimate
   /bidkit:generate-proposal

   /bidkit:set <name>         /bidkit:list
   ================================================================================
   ```
