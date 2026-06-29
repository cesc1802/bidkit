---
description: Analyze RFP/requirements document to extract and categorize requirements
argument-hint: "@<path-to-rfp>"
---

💡💡💡
Activate `rfp-analysis` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`analyze-rfp`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments

- $RFP_PATH = $ARGUMENTS (path to RFP document)

## Mission

Analyze the provided RFP/requirements document and produce a structured requirements analysis.

## Prerequisites

- Read `${CLAUDE_PLUGIN_ROOT}/rules/proposal-rules.md` for standards

## Workflow

### Stage 1: Comprehensive RFP Extraction

0. **Extract RFP to Markdown**
   - Read the entire RFP document ($RFP_PATH)
   - Derive output filename: strip file extension from PDF filename, add `.md` (e.g., `rfp-document.pdf` → `rfp-document.md`)
   - Check if `source/{derived-filename}.md` already exists in the active bid folder:
     - If exists: Ask user "Extracted markdown already exists at `source/{filename}.md`. Overwrite?" using `AskUserQuestion`
     - If user says no: Skip extraction, proceed to Stage 2 using existing file
   - Read `references/extraction-template.md` from the `rfp-analysis` skill
   - Extract ALL content from the RFP into the normalized template sections:
     - Metadata, Overview & Objectives, Scope & Deliverables, Functional Requirements, Non-Functional Requirements, Technical Constraints, Timeline & Milestones, Budget & Commercial, Evaluation Criteria, Submission Guidelines, Appendices & Attachments
   - For diagrams/images: use descriptive placeholders `[Diagram: description of what the diagram shows]`
   - For tables: convert to markdown tables (best-effort)
   - Content that doesn't fit any section goes in "10. Appendices & Attachments"
   - Save to active bid's `source/{derived-filename}.md`

### Stage 2: Define Bounded Contexts & Ubiquitous Language

**Do this BEFORE the requirements deep-dive.** It establishes the canonical vocabulary that
every later stage and every other `/bidkit:*` command reuses end-to-end.

1. **Read** `references/ubiquitous-language.md` from the `rfp-analysis` skill for the method
   and glossary template.
2. **Identify Bounded Contexts** — group the extracted RFP into 3–7 coherent capability areas
   (subdomains/modules), and note upstream/downstream relationships between them.
3. **Build the Ubiquitous Language** — for each context, extract domain terms, pick ONE
   canonical term per concept, write a precise one-sentence definition, and map every RFP
   synonym → canonical term.
4. **Flag terminology conflicts** — same word with different meanings across contexts, or
   different words for the same concept — and add them to the glossary's open questions (they
   also feed Stage 3's clarification questions).
5. **Save** to active bid's `analysis/glossary.md` following the template.

> From here on, ALL outputs (this analysis, user stories, architecture, tech stack, estimates,
> proposal, presentation, negotiation) MUST use the canonical terms from `analysis/glossary.md`.
> If a new domain term appears later, add it to the glossary first.

### Stage 3: Requirements Analysis

> Use the canonical terms from `analysis/glossary.md` throughout. Reference the bounded
> context each requirement belongs to.

1. **Extract Core Information** (use the extracted markdown from Stage 1 as primary input)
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

**Stage 1 output**: Save to active bid's `source/{derived-filename}.md` — comprehensive RFP extraction following `references/extraction-template.md`.

**Stage 2 output**: Save to active bid's `analysis/glossary.md` — Bounded Context map + Ubiquitous Language, following the template in `references/ubiquitous-language.md`.

**Stage 3 output**: Save to active bid's `analysis/requirements.md` (check `.active-bid` for path).

Format Stage 3 as structured markdown with:
- Project Overview section
- Business Objectives (numbered list)
- Functional Requirements tables by priority (P0, P1, P2)
- Non-Functional Requirements table
- Constraints and Assumptions lists
- Clarification Questions (numbered)

## Status Update

After saving the analysis, update the bid's `README.md`:
1. Check the "Ubiquitous Language (Glossary)" checkbox: `- [x] Ubiquitous Language (Glossary)`
2. Check the "Requirements Analysis" checkbox: `- [x] Requirements Analysis`
3. Update **Status** to "In Progress" if it was "Draft"
