---
name: rfi-response
description: Analyze RFI documents and generate professional responses for IT Outsourcing companies. Triggers on RFI analysis, capability matching, company profile responses, vendor questionnaires.
license: MIT
---

# RFI Response

Analyze Request for Information documents and generate tailored responses leveraging company knowledge base for IT Outsourcing (ITO) organizations.

## When to Use

- Parsing RFI / vendor questionnaire documents
- Matching company capabilities to customer questions
- Generating professional RFI responses
- Reviewing and refining RFI answers
- Building/updating company knowledge base

## RFI vs RFP

| Aspect | RFI | RFP |
|--------|-----|-----|
| Purpose | Explore capabilities | Request specific proposal |
| Detail | General, exploratory | Specific, committed |
| Pricing | Optional/indicative | Required/binding |
| Output | Information package | Full proposal |
| Timeline | Usually shorter | Usually longer |
| Commitment | Low - information gathering | High - decision-making |

## Core Workflow

### 1. RFI Intake & Extraction

Extract all questions/sections from the RFI document:

1. Read the RFI document (PDF/DOCX/email)
2. Save normalized copy to `source/{filename}.md`
3. Extract structured question list
4. Categorize each question by domain

**Question Categories for ITO:**

| Category | Examples |
|----------|----------|
| Company Overview | History, size, locations, financials |
| Technical Capabilities | Tech stacks, methodologies, tools |
| Domain Experience | Industry verticals, case studies |
| Team & Resources | Team size, skills, certifications |
| Process & Methodology | SDLC, Agile, DevOps practices |
| Quality & Security | ISO, CMMI, SOC2, GDPR compliance |
| Engagement Models | Fixed price, T&M, dedicated team, BOT |
| References | Past projects, client testimonials |
| Pricing | Rate cards, indicative pricing |
| Legal & Compliance | Data protection, IP, NDA terms |

### 2. Knowledge Base Matching

Match each RFI question against company knowledge base:

```
company-profile/
├── overview.md              # Company history, mission, size, locations
├── capabilities.md          # Technical capabilities matrix
├── domain-experience.md     # Industry verticals & case studies
├── team-profiles.md         # Key personnel, org structure
├── methodologies.md         # SDLC, Agile, DevOps practices
├── certifications.md        # ISO, CMMI, SOC2, PCI-DSS
├── engagement-models.md     # Pricing models, engagement types
├── case-studies/            # Detailed project case studies
│   ├── case-study-001.md
│   └── ...
├── rate-cards.md            # Standard rate cards by role
└── legal-templates.md       # Standard NDA, MSA terms
```

For each question:
1. Identify matching knowledge base section
2. Extract relevant content
3. Flag if no matching content exists (knowledge gap)
4. Flag if content needs updating

### 3. Response Generation

For each question, generate a response that:
- Directly answers what was asked
- Highlights differentiators
- Includes evidence (metrics, certifications, case studies)
- Maintains professional but confident tone
- Stays concise — RFI responses should be scannable

**Response Quality Criteria:**

| Criterion | Standard |
|-----------|----------|
| Relevance | Directly addresses the question |
| Evidence | Backed by facts, metrics, case studies |
| Differentiators | Highlights competitive advantages |
| Conciseness | No fluff, scannable format |
| Accuracy | All claims verifiable |
| Consistency | Aligned across all answers |

### 4. Review & Quality Check

- Cross-reference answers for consistency
- Verify all claims are accurate
- Check for missing/incomplete answers
- Ensure tone is professional and confident
- Flag any questions requiring SME input

## ITO-Specific Response Patterns

### Company Overview (1000+ employees)

Key points to always include:
- Founded year, headquarters, global offices
- Employee count by function (dev, QA, PM, DevOps)
- Revenue growth trajectory
- Client retention rate
- Average project team size

### Technical Capabilities

Structure as capability matrix:

```markdown
| Technology | Expertise Level | Team Size | Years |
|------------|----------------|-----------|-------|
| Java/Spring | Expert | 150+ | 10+ |
| .NET | Expert | 100+ | 8+ |
| React/Angular | Expert | 120+ | 6+ |
| Cloud (AWS/Azure) | Advanced | 80+ | 5+ |
| Mobile (iOS/Android) | Advanced | 60+ | 7+ |
| AI/ML | Growing | 30+ | 3+ |
```

### Engagement Models

| Model | Best For | Pricing |
|-------|----------|---------|
| Fixed Price | Well-defined scope | Per project |
| Time & Material | Evolving requirements | Per hour/day |
| Dedicated Team | Long-term engagement | Per month |
| BOT (Build-Operate-Transfer) | Strategic initiatives | Hybrid |
| Staff Augmentation | Skill gaps | Per resource |

### Quality & Compliance

Always mention:
- CMMI level (if applicable)
- ISO 27001 / ISO 9001
- SOC2 compliance
- GDPR readiness
- Security practices (OWASP, penetration testing)
- Code quality metrics

## Red Flags in RFIs

| Flag | Risk | Action |
|------|------|--------|
| Extremely detailed pricing request | May be price-shopping | Provide ranges only |
| Unrealistic capability expectations | Scope mismatch | Honest about limitations |
| No timeline mentioned | May not be serious | Ask for decision timeline |
| Competitor-specific questions | Wired for competitor | Assess before investing |
| Requesting proprietary info | IP risk | Redact sensitive details |

## References

| Topic | File |
|-------|------|
| Response template | `references/rfi-response-template.md` |
| Question categories | `references/rfi-question-categories.md` |
| Company profile template | `references/company-profile-template.md` |
| Quality checklist | `references/rfi-quality-checklist.md` |

## Output Format

```markdown
# RFI Response - [Client Name]

**RFI Title:** [Title]
**Received:** [Date]
**Due:** [Date]
**Prepared by:** [Name/Team]
**Status:** Draft / Under Review / Final

## Response Summary
| Metric | Value |
|--------|-------|
| Total Questions | [N] |
| Answered | [N] |
| Needs SME Input | [N] |
| Knowledge Gaps | [N] |

## Responses

### Section 1: [Category Name]

**Q1: [Question text]**

[Response text with evidence and differentiators]

*Evidence: [certification/case study/metric reference]*

---

### Section N: [Category Name]
...

## Knowledge Gaps
- [ ] [Question requiring additional input]
- [ ] [Missing company data]

## Reviewer Notes
- [Observations for review team]
```

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis, opportunity-qualification

## Best Practices

1. **Build knowledge base first** — invest upfront, reuse across all RFIs
2. **Tailor every response** — generic answers lose deals
3. **Lead with differentiators** — don't bury competitive advantages
4. **Be honest about limitations** — credibility > overpromising
5. **Include evidence** — metrics, certifications, case studies for every claim
6. **Keep it scannable** — evaluators read dozens of responses
7. **Track win/loss** — refine responses based on outcomes