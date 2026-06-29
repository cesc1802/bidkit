---
description: Generate professional RFI responses from analysis and company knowledge base
argument-hint: "[style: formal|concise]"
---

💡💡💡💡

Activate `rfi-response` skill.

## Arguments

- `$STYLE` = response style (optional, default: formal)
  - `formal` — Enterprise clients, detailed documentation
  - `concise` — Shorter, direct responses

## Mission

Generate complete RFI response document using the RFI analysis and company knowledge base.

## Workflow

1. **Read Prerequisites**
   - Read `.active-bid` for output directory
   - Read `{bid}/analysis/rfi-analysis.md` (must exist — run `/bidkit:analyze-rfi-document` first)
   - Read `company-profile/` knowledge base files

2. **Generate Cover Letter**
   - Personalize to client name and RFI title
   - Highlight 2-3 key differentiators relevant to this RFI
   - Include call-to-action for follow-up

3. **Generate Responses**
   For each question from the RFI analysis:
   - Pull relevant content from knowledge base
   - Tailor to client's industry and context
   - Highlight differentiators (bold key metrics)
   - Include evidence (certifications, case studies, metrics)
   - Follow style guide (formal or concise)

4. **Select Case Studies**
   - Choose 2-3 most relevant case studies from `company-profile/case-studies/`
   - Match by industry, technology, or engagement model
   - Include metrics and outcomes

5. **Quality Check**
   - Verify all questions answered
   - Check consistency across responses
   - Validate claims are backed by evidence
   - Ensure professional tone throughout

6. **Save Output**
   - Save to `{bid}/proposal/rfi-response.md`
   - Update bid `README.md` progress

## Output

Complete RFI response document following the template in `references/rfi-response-template.md`.
