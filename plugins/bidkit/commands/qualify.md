---
description: Qualify an opportunity to decide go/no-go
argument-hint: "[@rfp-document]"
---

💡💡
Activate `opportunity-qualification` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`qualify`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments
- $ARG1 = Optional path to RFP document or lead description

## Mission
Evaluate whether an opportunity is worth pursuing based on BANT+ criteria (Budget, Authority, Need, Timeline, Fit, Win Probability).

## Workflow

1. **Gather Information**
   - Read RFP/lead document if provided
   - Check for existing analysis in active bid folder
   - Identify information gaps

2. **Score Using BANT+ Framework**
   - Budget (20%): Is budget realistic for scope?
   - Authority (15%): Can contact make buying decision?
   - Need (20%): Is there genuine business need?
   - Timeline (15%): Is timeline achievable?
   - Fit (15%): Does it match our expertise?
   - Win Probability (15%): Can we realistically win?

3. **Identify Red Flags & Green Lights**
   - Check against automatic no-go criteria
   - Note positive indicators

4. **Make Recommendation**
   - GO (score 4.0-5.0): Pursue aggressively
   - CONDITIONAL (3.0-3.9): Proceed with caution
   - REVIEW (2.0-2.9): Seek additional information
   - NO-GO (<2.0): Decline politely

## Output Requirements

- Format: Structured qualification report
- Location: `{active-bid}/analysis/qualification.md`
- Quality: Scored assessment with clear rationale

## Decision Gates

- **Gate 1 ("Có đáng nhìn?")**: Initial screen - basic viability
- **Gate 2 ("Go/No-Go Decision")**: Full qualification with scoring

## Error Handling

- If no active bid: Prompt user to run `/bidkit:new` first
- If missing information: Use AskUserQuestion to gather key details
- If score is borderline: Flag for team discussion

## Notes

- Always document assumptions in scoring rationale
- Revisit score if new information emerges
- Track qualification accuracy over time to improve
