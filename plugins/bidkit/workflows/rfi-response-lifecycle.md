# RFI Response Lifecycle Workflow

## Purpose

End-to-end process for responding to Request for Information (RFI) documents in an IT Outsourcing context. Designed for organizations with 1000+ employees handling multiple concurrent RFIs. Orchestrates question extraction, knowledge base matching, response generation, and quality review.

## Triggers

- New RFI received from customer
- Vendor questionnaire / due diligence form received
- Pre-qualification request from procurement
- Capability assessment request

## Quick Start

```bash
# One-time setup (run once per organization)
/bidkit:initialize-company-knowledge-base

# Per-RFI workflow
/bidkit:new <client-name>-rfi                          # 1. Create bid folder
# Add RFI document to bids/<bid>/source/             # 2. Upload source
/bidkit:analyze-rfi-document @<path-to-rfi>            # 3. Analyze & categorize
/bidkit:generate-rfi-response formal                   # 4. Generate responses
/bidkit:review-rfi-response-quality                    # 5. Quality review
```

## Workflow Overview

```
[RFI Received] → [Intake] → [Analysis] → [KB Match] → [Draft Response] → [Review] → [Submit]
      │             │            │            │              │               │           │
   Gate 1        Gate 2       Gate 3      Gate 4          Gate 5         Gate 6      Close
  "Worth       "RFI fully   "Questions  "Coverage      "Responses     "Quality
   responding?" extracted?" categorized?" sufficient?"   complete?"    approved?"
```

## Prerequisites

### Company Knowledge Base (One-time Setup)

Before responding to any RFI, initialize the company knowledge base:

```bash
/bidkit:initialize-company-knowledge-base
```

This creates `company-profile/` with templates for:
- Company overview, financials, locations
- Technical capabilities matrix
- Domain experience & case studies
- Team profiles & certifications
- Methodologies & processes
- Engagement models & rate cards

**Critical:** The quality of RFI responses depends directly on the completeness of your knowledge base. Invest time upfront to fill it thoroughly.

## Agents Involved

| Agent | Role | Skills Used |
|-------|------|-------------|
| bidding-owner | Primary orchestrator | rfi-response, rfp-analysis |
| claude | Supporting analysis | mermaidjs-v11, planning |

## Process Phases

### Phase 1: RFI Intake

**Gate 1: "Worth responding?"**

**Agent:** bidding-owner
**Output:** Go/No-Go decision

1. Receive RFI notification
2. Create bid folder: `/bidkit:new <client>-rfi`
3. Add RFI document to `source/` folder
4. Quick assessment:
   - Is the client in our target market?
   - Do we have relevant capabilities?
   - Is the timeline reasonable?
   - Is it a genuine RFI or price-shopping?
5. Decision: **RESPOND** or **DECLINE**

**Red Flags (Consider declining):**
- Extremely detailed pricing without scope
- Unrealistic response deadline (<2 days)
- Client industry outside all our verticals
- RFI clearly designed for a specific vendor

### Phase 2: RFI Analysis

**Gate 2: "RFI fully extracted?"**
**Gate 3: "Questions categorized?"**

**Command:** `/bidkit:analyze-rfi-document @<path>`
**Agent:** bidding-owner
**Skill:** rfi-response
**Output:** `analysis/rfi-analysis.md`

1. Extract all questions from the RFI document
2. Normalize into structured question list
3. Categorize each question:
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
4. Assign priority (Critical / High / Medium / Low)
5. Match against company knowledge base
6. Identify knowledge gaps
7. Gate check:
   - All questions extracted?
   - Categories assigned?
   - Gaps identified?

### Phase 3: Knowledge Gap Resolution

**Gate 4: "Coverage sufficient?"**

**Agent:** User + bidding-owner
**Output:** Updated knowledge base or gap notes

1. Review knowledge gaps from Phase 2
2. For each gap, determine resolution:
   - **KB Update needed:** Update `company-profile/` files
   - **SME Input needed:** Flag for subject matter expert
   - **Not applicable:** Mark as N/A with reason
   - **Custom response:** Write one-off answer
3. Gate check:
   - All critical gaps resolved?
   - SME inputs collected?
   - KB updated for reuse?

### Phase 4: Response Generation

**Gate 5: "Responses complete?"**

**Command:** `/bidkit:generate-rfi-response [formal|concise]`
**Agent:** bidding-owner
**Skill:** rfi-response
**Output:** `proposal/rfi-response.md`

1. Generate cover letter (personalized)
2. For each question, generate response:
   - Pull from knowledge base
   - Tailor to client's industry/context
   - Highlight differentiators
   - Include evidence (metrics, certs, case studies)
3. Select and include relevant case studies (2-3)
4. Compile complete response document
5. Gate check:
   - All questions answered?
   - Responses tailored (not generic)?
   - Evidence provided?
   - Tone professional?

### Phase 5: Quality Review

**Gate 6: "Quality approved?"**

**Command:** `/bidkit:review-rfi-response-quality`
**Agent:** bidding-owner
**Skill:** rfi-response
**Output:** `analysis/rfi-review-report.md`

1. Run quality checklist:
   - Completeness: all questions answered
   - Accuracy: numbers current, certs valid
   - Consistency: no contradictions across sections
   - Quality: professional tone, evidence-backed
   - Strategic: tailored, differentiators clear
2. Generate review report with score
3. If issues found: fix and re-review
4. Gate check:
   - Score >= 8/10?
   - No critical issues?
   - Ready for human review?

### Phase 6: Human Review & Submit

**Agent:** User (human)
**Output:** Final submitted RFI response

1. Human review of generated response
2. Commercial team reviews pricing sections
3. Legal reviews any non-standard commitments
4. Final sign-off
5. Submit via required channel (email, portal, etc.)
6. Update bid status: `/bidkit:status`

## Quality Gates Summary

| Gate | Question | Pass Criteria |
|------|----------|---------------|
| 1 | Worth responding? | Strategic fit, genuine opportunity |
| 2 | RFI fully extracted? | All questions captured in structured format |
| 3 | Questions categorized? | Each mapped to category + priority |
| 4 | Coverage sufficient? | All critical gaps resolved |
| 5 | Responses complete? | All questions answered with evidence |
| 6 | Quality approved? | Score >= 8/10, no critical issues |

## Decision Trees

### Response Style

```
Client type?
├── Enterprise / Government → formal (detailed, structured)
├── Mid-market / Tech → concise (direct, modern)
└── Startup / Innovation → concise + highlight agility
```

### Knowledge Gap Resolution

```
Gap type?
├── Company data missing → Update company-profile/, reusable
├── Client-specific question → Write custom response, one-off
├── Technical deep-dive → Route to SME, collect input
├── Sensitive/commercial → Flag for management review
└── Not applicable → Mark N/A with brief reason
```

### RFI → RFP Pipeline

```
After RFI submission?
├── Client shortlists us → Expect RFP, start qualification
│   └── /bidkit:qualify (use RFI context)
├── Client requests meeting → Prepare presentation
│   └── /bidkit:prepare-presentation
├── Client goes silent → Follow up in 1-2 weeks
└── Client declines → Document learnings, update KB
```

## Outputs

| Deliverable | Location | Phase |
|-------------|----------|-------|
| RFI Analysis | `analysis/rfi-analysis.md` | 2 |
| RFI Response | `proposal/rfi-response.md` | 4 |
| Review Report | `analysis/rfi-review-report.md` | 5 |
| Bid Status | `README.md` | All |

## Timeline Reference

| Phase | Duration | Parallel? |
|-------|----------|-----------|
| Intake & Decision | 15-30 min | No |
| RFI Analysis | 30-60 min | No |
| Gap Resolution | 1-4 hours | Yes (multiple SMEs) |
| Response Generation | 45-90 min | No |
| Quality Review | 30-45 min | No |
| Human Review | 1-2 hours | No |
| **Total** | **4-8 hours** | |

## Integration with Existing Workflows

### RFI → RFP Handoff

When an RFI leads to an RFP:
1. The bid folder already exists with RFI context
2. Company profile data is already validated
3. Run `/bidkit:qualify` using RFI insights
4. Continue with standard RFP workflow (`rfp-to-proposal.md`)

### Reuse Across RFIs

- `company-profile/` is shared across all RFIs
- Each RFI response improves the knowledge base
- Track which questions appear most frequently
- Build a "greatest hits" response library over time

## Related

- **Commands:** /bidkit:analyze-rfi-document, /bidkit:generate-rfi-response, /bidkit:review-rfi-response-quality, /bidkit:initialize-company-knowledge-base
- **Skills:** rfi-response, rfp-analysis, opportunity-qualification
- **Agents:** bidding-owner
- **Workflows:** rfp-to-proposal.md, bidding-lifecycle.md
- **Rules:** proposal-rules.md, qualification-rules.md