---
description: Review RFI response for quality, consistency, and completeness before submission
argument-hint: 
---

💡💡

Activate `rfi-response` skill.

## Mission

Quality review the generated RFI response against the checklist before submission.

## Workflow

1. **Read Prerequisites**
   - Read `.active-bid` for directory
   - Read `{bid}/proposal/rfi-response.md` (must exist — run `/bidkit:generate-rfi-response` first)
   - Read `{bid}/analysis/rfi-analysis.md`

2. **Run Quality Checklist**
   Apply every check from `references/rfi-quality-checklist.md`:

   **Completeness:**
   - All questions answered?
   - Knowledge gaps resolved?
   - Attachments referenced?

   **Accuracy:**
   - Employee numbers current?
   - Certifications valid?
   - Case study metrics correct?

   **Consistency:**
   - Company name consistent?
   - Numbers match across sections?
   - Technology lists aligned?

   **Quality:**
   - Professional tone?
   - Differentiators highlighted?
   - Evidence provided?
   - No grammar/spelling errors?

   **Strategic:**
   - Tailored to client's industry?
   - Relevant case studies?
   - Competitive advantages clear?

3. **Generate Review Report**
   - Save to `{bid}/analysis/rfi-review-report.md`

## Output Format

```markdown
# RFI Response Review - [Client Name]

## Overall Score: [X/10]

## Checklist Results

| Category | Pass | Fail | Notes |
|----------|------|------|-------|
| Completeness | [N] | [N] | [issues] |
| Accuracy | [N] | [N] | [issues] |
| Consistency | [N] | [N] | [issues] |
| Quality | [N] | [N] | [issues] |
| Strategic | [N] | [N] | [issues] |

## Issues Found
1. [Issue + recommendation]
2. [Issue + recommendation]

## Recommendation
- [ ] Ready to submit
- [ ] Needs minor revisions (list above)
- [ ] Needs major revisions (list above)
```