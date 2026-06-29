---
description: Conduct Q&A session with customer to clarify requirements
argument-hint: "[based-on-rfp | freeform]"
---

Activate `rfp-analysis` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`qa-session`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments

- $MODE = $ARGUMENTS (optional: "based-on-rfp" to generate questions from RFP analysis, or "freeform" for open discussion)

## Mission

Facilitate a structured Q&A session with the customer to clarify requirements, resolve ambiguities, and gather missing information needed for accurate proposal development.

## Prerequisites

- Read `.active-bid` to get current bid path
- If exists, read `{bid}/analysis/requirements.md` for context
- **Terminology**: If `{bid}/analysis/glossary.md` exists, read it and phrase questions using its canonical Ubiquitous Language; record any new term the customer introduces back into the glossary
- Read `${CLAUDE_PLUGIN_ROOT}/skills/rfp-analysis/references/questions.md` for question templates

## Workflow

### Mode: based-on-rfp (default if requirements.md exists)

1. **Review Existing Analysis**
   - Load requirements analysis from active bid
   - Identify gaps and ambiguities noted
   - Prepare targeted questions

2. **Generate Question List**
   - Questions from gap analysis
   - Questions for ambiguous requirements
   - Questions for missing NFRs
   - Questions for integration points

3. **Present Questions to User**
   - Use AskUserQuestion tool for structured input
   - Group by category (Business, Technical, Logistics)
   - Allow for additional context

4. **Document Responses**
   - Record all Q&A pairs
   - Note impact on proposal
   - Track remaining open items

### Mode: freeform

1. **Start Fresh Q&A**
   - Use standard question categories from rfp-analysis skill
   - Cover all areas systematically
   - Allow open-ended discussion

2. **Gather Information**
   - Business understanding
   - User and scope details
   - Technical requirements
   - Project logistics
   - Data and security
   - Support expectations

## Question Categories

Use `AskUserQuestion` tool with these categories:

### Business Understanding
- What is the primary business problem being solved?
- How do you measure success for this project?
- What happens if this project is delayed?

### Users & Scope
- Who are the primary end users?
- How many users are expected (initial and growth)?
- What is MVP vs nice-to-have?

### Technical Clarity
- Are there existing systems to integrate with?
- What are the performance expectations?
- What compliance requirements apply?

### Project Logistics
- What is the expected go-live date?
- What is the budget range?
- Who is the day-to-day contact?

### Data & Security
- What data sensitivity classification applies?
- What are the backup/recovery requirements (RPO/RTO)?
- What authentication method is preferred?

## Output

Save to active bid's `analysis/qa-log.md`:

```markdown
# Customer Q&A Log - [Project Name]

## Session Information
- Date: [Current Date]
- Mode: [based-on-rfp | freeform]
- Bid Reference: [Bid folder name]

## Questions & Answers

### Business Understanding
| # | Question | Answer | Impact on Proposal |
|---|----------|--------|-------------------|
| 1 | ... | ... | ... |

### Users & Scope
| # | Question | Answer | Impact on Proposal |
|---|----------|--------|-------------------|

### Technical Clarity
| # | Question | Answer | Impact on Proposal |
|---|----------|--------|-------------------|

### Project Logistics
| # | Question | Answer | Impact on Proposal |
|---|----------|--------|-------------------|

### Data & Security
| # | Question | Answer | Impact on Proposal |
|---|----------|--------|-------------------|

## Key Clarifications
- [Clarification 1]
- [Clarification 2]

## Open Items
- [ ] [Item needing follow-up]
- [ ] [Item needing follow-up]

## Assumptions Confirmed
- [Assumption 1] - CONFIRMED
- [Assumption 2] - MODIFIED: [new understanding]

## Impact on Requirements
- [Requirement change 1]
- [New requirement discovered]

## Next Steps
- [ ] Update requirements.md with clarifications
- [ ] Proceed with architecture design
- [ ] Schedule follow-up for open items
```

## Post-Session Actions

After completing Q&A:

1. **Update Requirements Analysis**
   - Incorporate clarifications into requirements.md
   - Resolve marked ambiguities
   - Add newly discovered requirements

2. **Update Bid README**
   - Note Q&A session completed
   - List key decisions made
   - Track open items

3. **Recommend Next Steps**
   - If requirements clear: proceed to architecture
   - If gaps remain: schedule follow-up Q&A
   - If scope changed: re-analyze requirements
