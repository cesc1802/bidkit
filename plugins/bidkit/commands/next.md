---
description: Recommend the next lifecycle step for the active bid.
argument-hint:
---

💡

## Mission

Inspect the active bid against the contract and recommend the **next exact command**
to run. Deterministic and compact — derive state from artifact presence only, no
broad content reads, and **never mutate** any artifact.

## Required Reading

Read `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` and `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` only (see
"Next-Step Recommendation" and "Lifecycle Status Mapping").

## Workflow

1. **Resolve active bid.** Read `.active-bid`. If absent/empty, recommend `/bidkit:new`
   to create a bid, then stop.

2. **Derive per-step status.** For each command in `next_step_order`, stat its
   `outputs` paths under the active bid root and classify using the contract
   vocabulary:
   - all `outputs` exist → `completed`
   - some `outputs` exist → `in-progress`
   - no `outputs`, `requires` satisfied → `recommended`
   - no `outputs`, `requires` unmet → blocked (note the missing upstream output)
   - `optional` command, no output, no opt-in → `not-needed`

3. **Pick the next step.** Walk `next_step_order` in order; skip `completed`,
   `skipped`, and `not-needed`. The first remaining step is the recommendation:
   - if its `requires` are satisfied → recommend it directly
   - if its `requires` are unmet → report it blocked and recommend the upstream
     command that produces the missing input instead

   Treat `optional` steps as non-blocking: if the next required step after an
   optional one is ready, prefer the required step and label the optional one
   `not-needed` unless the user has opted in.

4. **Display** a compact block:

   ```
   Bid Next
   Bid:          {active bid path}
   Next command: /bidkit:{command}
   Why:          {one-line reason}
   ```

   If everything in `next_step_order` is `completed`/`skipped`/`not-needed`, report
   that the lifecycle is complete and suggest `/bidkit:status` for the full picture.

5. Do not write or modify any file.

## Success Criteria

- [ ] Active bid resolved or `/bidkit:new` suggested.
- [ ] State derived from artifact presence via the contract (no content parsing).
- [ ] Exactly one next command recommended, with a reason.
- [ ] No artifact mutated.
