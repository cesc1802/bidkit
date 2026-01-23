---
description: Analyze RFP/requirements document to extract and categorize requirements
argument-hint: @<path-to-rfp>
---

💡💡💡
Activate `rfp-analysis` skill.

## Arguments

- $RFP_PATH = $ARGUMENTS (path to RFP document)

## Mission

Analyze the provided RFP/requirements document and produce a structured requirements analysis.

## Prerequisites

- Read `.claude/rules/proposal-rules.md` for standards

## Workflow

1. **Extract Core Information**
   - Project Overview - What is being built?
   - Business Objectives - Why is it being built?
   - Target Users - Who will use it?
   - Scope - What's included/excluded?

2. **Categorize Requirements (MoSCoW)**
   - P0: Must-Have (Critical)
   - P1: Should-Have (Important)
   - P2: Could-Have (Nice-to-have)
   - P3: Won't-Have (Out of scope)

3. **Non-Functional Requirements**
   - Performance (response time, throughput)
   - Scalability (users, data volume)
   - Security (auth, compliance)
   - Availability (uptime SLA)

4. **Constraints & Assumptions**
   - Budget/timeline constraints
   - Technology constraints
   - Assumptions made

5. **Gap Analysis**
   - Ambiguous requirements
   - Missing information
   - Clarification questions

## Output

Save to active bid's `analysis/requirements.md` (check `.active-bid` for path).

Format as structured markdown with:
- Project Overview section
- Business Objectives (numbered list)
- Functional Requirements tables by priority (P0, P1, P2)
- Non-Functional Requirements table
- Constraints and Assumptions lists
- Clarification Questions (numbered)

## Status Update

After saving the analysis, update the bid's `README.md`:
1. Check the "Requirements Analysis" checkbox: `- [x] Requirements Analysis`
2. Update **Status** to "In Progress" if it was "Draft"
