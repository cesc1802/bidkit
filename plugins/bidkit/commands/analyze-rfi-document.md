---
description: Analyze RFI document to extract questions and match against company capabilities
argument-hint: "@<path-to-rfi>"
---

💡💡💡

Activate `rfi-response` skill.

## Arguments

- `$RFI_PATH` = path to RFI document (required)

## Mission

Parse the RFI document, extract all questions/sections, categorize them, and match against the company knowledge base to identify coverage and gaps.

## Workflow

1. **Read Active Bid**
   - Read `.active-bid` to determine output directory
   - If no active bid, ask user to run `/bidkit:new` first

2. **Extract RFI Content**
   - Read the RFI document at `$RFI_PATH`
   - Save normalized markdown copy to `{bid}/source/{filename}.md`
   - Extract every question/requirement into a structured list

3. **Categorize Questions**
   - Map each question to a category from `references/rfi-question-categories.md`:
     - CO: Company Overview
     - TC: Technical Capabilities
     - DE: Domain Experience
     - TR: Team & Resources
     - PM: Process & Methodology
     - QA: Quality Assurance
     - SC: Security & Compliance
     - EC: Engagement & Commercial
     - RP: References & Proof
     - IV: Innovation & Value-Add
   - Assign priority (Critical / High / Medium / Low)

4. **Match Knowledge Base**
   - Check if `company-profile/` exists (project root or bid folder)
   - For each question, identify matching knowledge base section
   - Flag questions with no matching content as **Knowledge Gaps**

5. **Generate Analysis Report**
   - Save to `{bid}/analysis/rfi-analysis.md`

## Output Format

```markdown
# RFI Analysis - [Client/RFI Name]

## RFI Overview
| Field | Value |
|-------|-------|
| Source | [filename] |
| Client | [name] |
| Due Date | [date] |
| Total Questions | [N] |

## Question Breakdown

| Category | Count | Coverage | Gaps |
|----------|-------|----------|------|
| Company Overview | [N] | [N]/[N] | [N] |
| Technical Capabilities | [N] | [N]/[N] | [N] |
| ... | ... | ... | ... |

## Extracted Questions

### [Category Name] (Priority: [level])

| # | Question | Category | KB Match | Gap? |
|---|----------|----------|----------|------|
| 1 | [question text] | [cat] | [section] | No |
| 2 | [question text] | [cat] | — | Yes |

## Knowledge Gaps
- [ ] [Question with no KB match — needs SME input]

## Recommended Next Steps
1. Fill knowledge gaps before responding
2. Run `/bidkit:generate-rfi-response` to generate draft responses
```