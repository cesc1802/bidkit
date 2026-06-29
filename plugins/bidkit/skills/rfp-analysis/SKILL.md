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

### 0. Comprehensive RFP Extraction (Stage 1)

Before analysis, extract ALL content from the RFP into a normalized markdown file:

1. Read the entire RFP document (PDF/DOCX)
2. Check if `source/{filename}.md` already exists — if yes, ask user before overwriting
3. Extract all content into the normalized template (`references/extraction-template.md`)
4. For diagrams/images: use `[Diagram: descriptive text...]` placeholders
5. For tables: convert to markdown tables (best-effort)
6. Save to `source/{pdf-filename-without-extension}.md` (next to source PDF)

**Output**: Comprehensive, searchable markdown copy of the entire RFP.

### 0.5. Define Bounded Contexts & Ubiquitous Language (Stage 2)

Before the requirements deep-dive, establish the project's shared vocabulary so every
downstream document (requirements, user stories, architecture, estimates, proposal) uses
one consistent language. See `references/ubiquitous-language.md` for the method + template.

1. Identify 3–7 bounded contexts from the extracted RFP
2. Assign each domain term to its context; pick ONE canonical term per concept
3. Map every RFP synonym → canonical term; flag conflicts as clarification questions
4. Save to `analysis/glossary.md`

**Output**: `analysis/glossary.md` — the canonical Ubiquitous Language for the bid.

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
| Extraction template | `references/extraction-template.md` |
| Ubiquitous language & bounded contexts | `references/ubiquitous-language.md` |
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

1. Always extract RFP to markdown first (Stage 1) before analyzing (Stage 2)
2. Always categorize requirements as FR (functional) or NFR (non-functional)
3. Document assumptions explicitly - never assume implicitly
4. Flag red flags early - unrealistic scope/timeline/budget combinations
