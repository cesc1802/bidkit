---
description: Generate a complete technical proposal document
argument-hint: [formal|concise]
---

💡💡💡💡💡
Activate `rfp-analysis`, `architecture-design`, `effort-estimation` skills.

## Arguments

- $STYLE = $ARGUMENTS (formal|concise, default: formal)

## Mission

Compile all previous outputs into a complete, professional technical proposal document.

## Prerequisites

Complete these first:
1. `/project:analyze-rfp` - Requirements analysis
2. `/project:design-architecture` - Technical architecture
3. `/project:tech-stack` - Technology recommendations
4. `/project:estimate` - Effort estimation

Read `.claude/rules/proposal-rules.md` for standards.

## Workflow

1. **Gather Previous Outputs**
   Read from active bid folder (check `.active-bid`):
   - `analysis/requirements.md`
   - `architecture/design.md`
   - `architecture/tech-stack.md`
   - `estimates/effort.md`

2. **Write Executive Summary**
   - Project understanding (1-2 sentences)
   - Proposed approach (2-3 sentences)
   - Key metrics (timeline, effort, team)
   - Value proposition

3. **Assemble Full Proposal**
   1. Executive Summary
   2. Understanding of Requirements
   3. Proposed Solution
   4. Technical Architecture
   5. Technology Stack
   6. Project Timeline
   7. Effort Estimation
   8. Risk Assessment
   9. Team Structure
   10. Assumptions & Dependencies
   11. Next Steps

4. **Quality Check**
   - No placeholders remaining
   - Numbers consistent throughout
   - Diagrams render correctly
   - Professional tone

## Output

Save to active bid's `proposal/proposal.md` (check `.active-bid` for path).

Format:
- Title with project name, client, date, version
- Executive Summary with metrics table
- All sections with proper headers
- Include all Mermaid diagrams from architecture
- Risk Assessment table with mitigation
- Team Structure with org chart
- Clear Next Steps

## Status Update

After saving the proposal, update the bid's `README.md`:
1. Check the "Proposal Generation" checkbox: `- [x] Proposal Generation`
2. Update **Status** to "Complete"
