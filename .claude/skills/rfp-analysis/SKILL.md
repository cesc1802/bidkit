---
name: rfp-analysis
description: Analyze RFP documents to extract requirements, identify gaps, and define scope. Triggers on RFP analysis, requirements extraction, scope definition, proposal preparation.
license: MIT
---

# RFP Analysis

Analyze Request for Proposal documents to extract requirements, identify gaps, and understand project scope for technical proposals.

## When to Use

- Parsing RFP/RFQ documents
- Extracting functional and non-functional requirements
- Identifying scope and constraints
- Preparing clarification questions
- Risk assessment for proposals

## Core Workflow

### 1. Extract Key Sections
- Executive Summary / Project Overview
- Business & Technical Requirements
- Timeline / Schedule / Budget
- Evaluation Criteria
- Submission Guidelines

### 2. Categorize Requirements

**Functional (FR)** - What system must DO:
```
FR-001: [Title]
- Description: [What]
- Actor: [Who]
- Priority: P0/P1/P2
```

**Non-Functional (NFR)** - How system must PERFORM:
```
NFR-001: [Category] - [Title]
- Requirement: [Metric/standard]
- Target: [Value]
- Priority: Critical/Important/Nice-to-have
```

### 3. Define Scope
- **In-scope**: Explicit features, "must have", mandatory compliance
- **Out-of-scope**: "Future phase", "optional", explicitly excluded

### 4. Extract Constraints
| Type | Look For |
|------|----------|
| Budget | "Not to exceed $X" |
| Timeline | "Go-live by Q3" |
| Technology | "Must use Azure" |
| Compliance | "HIPAA required" |

### 5. Document Assumptions & Gaps
- Implied requirements
- Ambiguous statements
- Missing technical details
- Undefined success criteria

## Red Flags

- **Scope creep**: Vague "and more", "similar to competitor"
- **Unrealistic**: Tight timeline + large scope + limited budget
- **Missing info**: No budget, timeline, or success criteria
- **Technical**: Conflicting requirements, impossible targets

## References

| Topic | File |
|-------|------|
| Analysis checklist | `references/checklist.md` |
| Output template | `references/output-template.md` |
| Questions to ask | `references/questions.md` |

## Output Requirements

Every RFP analysis must include:
- Project overview and objectives
- Categorized requirements (FR/NFR)
- Constraints and assumptions
- Clarification questions
- Risk indicators
- Go/no-go recommendation

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** architecture-design, effort-estimation

## Best Practices

1. Always categorize requirements as FR (functional) or NFR (non-functional)
2. Document assumptions explicitly - never assume implicitly
3. Flag red flags early - unrealistic scope/timeline/budget combinations
