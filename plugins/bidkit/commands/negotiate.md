---
description: Prepare negotiation strategy and support deal closing
argument-hint: "[strategy|terms|close]"
---

💡💡
Activate `negotiation-support` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`negotiate`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments
- $ARG1 = Mode: `strategy` (prepare negotiation plan), `terms` (analyze specific term requests), `close` (finalize deal)

## Mission
Support contract negotiations from proposal acceptance to signed contract, helping structure deals and close successfully.

## Workflow

### Strategy Mode
1. **Define Boundaries**
   - Establish walk-away point, target, and BATNA
   - Identify non-negotiables
   - Rank priorities

2. **Analyze Client Position**
   - Research client's constraints and priorities
   - Identify likely requests
   - Prepare trade-off options

3. **Create Strategy Document**
   - Negotiation boundaries
   - Trade-off matrix
   - Concession sequence
   - Scripts for common scenarios

### Terms Mode
1. **Analyze Request**
   - Understand what client is asking
   - Assess impact on project/margin
   - Identify underlying interest

2. **Develop Response Options**
   - Options that work for both parties
   - Trade-offs to request in return
   - Alternative structures

3. **Recommend Approach**
   - Suggested response
   - Talking points
   - Escalation triggers

### Close Mode
1. **Verify Readiness**
   - All major terms agreed
   - Decision makers engaged
   - Budget confirmed

2. **Prepare Closing Materials**
   - Summary of agreed terms
   - Contract checklist
   - Next steps timeline

3. **Execute Close**
   - Closing technique recommendation
   - Post-close actions
   - Contract preparation

## Output Requirements

- Format: Strategy document, term analysis, or closing checklist
- Location: `{active-bid}/negotiation/`
- Quality: Actionable, with clear recommendations

## Decision Gate

- **Gate 7 ("Terms agreed?")**: Contract ready for signature

## Error Handling

- If no proposal exists: Prompt to complete bidding workflow first
- If mode not specified: Ask user to select mode
- If critical info missing: Use AskUserQuestion to gather details

## Notes

- **Terminology**: Use the bid's canonical Ubiquitous Language from `analysis/glossary.md` when referring to scope, modules, and deliverables so negotiation terms match the proposal exactly
- Never negotiate against yourself (make concessions only in response to requests)
- Always get something when you give something
- Document all agreements in writing immediately
- Know your walk-away point before any negotiation meeting
