# Bidding Lifecycle Workflow

## Purpose

Complete end-to-end bidding process from lead receipt to contract signature. Orchestrates 7 phases with quality gates ensuring proper progression and decision-making at each stage.

## Workflow Overview

```
[Lead/RFP] → [Qualification] → [Discovery] → [Solution Design] → [Proposal] → [Presentation] → [Negotiation] → [Contract]
    │              │               │               │                │              │               │              │
  Gate 1       Gate 2          Gate 3          Gate 4           Gate 5        Gate 6          Gate 7         Close
 "Có đáng     "Go/No-Go      "Đã hiểu       "Solution        "Proposal     "Client        "Terms
  nhìn?"      Decision"       đủ chưa?"      feasible?"       ready?"       bought-in?"    agreed?"
```

## Triggers

- New RFP/RFQ received
- Lead from sales team
- Direct customer request
- Partner referral

## Quick Start

```bash
# Full workflow sequence
/bidkit:new <project-name>           # Initialize bid
/bidkit:qualify                   # Gate 1 & 2: Qualification
/bidkit:analyze-rfp @<rfp.pdf>   # Requirements analysis
/bidkit:qa-session               # Gate 3: Discovery Q&A
/bidkit:design-architecture      # Solution design
/bidkit:tech-stack               # Gate 4: Technical feasibility
/bidkit:estimate                 # Effort & timeline
/bidkit:generate-proposal        # Gate 5: Proposal ready
/bidkit:prepare-presentation     # Gate 6: Client presentation
/bidkit:negotiate strategy       # Gate 7: Negotiation & close
```

## Agents Involved

| Agent | Role | Skills Used |
|-------|------|-------------|
| bidding-owner | Primary orchestrator | All bidding skills |
| claude | Supporting tasks | mermaidjs-v11, planning, design-system |

## Process Phases

### Phase 1: Lead Intake & Initial Screen

**Gate 1: "Có đáng nhìn?" (Worth a look?)**

**Agent:** bidding-owner
**Skill:** opportunity-qualification
**Output:** Initial screen decision

1. Receive lead/RFP notification
2. Create bid folder with `/bidkit:new <name>`
3. Add source documents to `source/` folder
4. Quick viability check:
   - Is this in our service area?
   - Is the timeline physically possible?
   - Is there obvious fit?
5. Decision: **PROCEED** or **PASS**

### Phase 2: Opportunity Qualification

**Gate 2: "Go/No-Go Decision"**

**Agent:** bidding-owner
**Skill:** opportunity-qualification
**Output:** `analysis/qualification.md`

1. Run full BANT+ assessment with `/bidkit:qualify`
2. Score each criterion (1-5 scale):
   - Budget (20%)
   - Authority (15%)
   - Need (20%)
   - Timeline (15%)
   - Fit (15%)
   - Win Probability (15%)
3. Identify red flags and green lights
4. Calculate weighted score
5. Decision based on score:
   - 4.0-5.0: **GO** - Pursue aggressively
   - 3.0-3.9: **CONDITIONAL** - Proceed with caution
   - 2.0-2.9: **REVIEW** - Seek more information
   - <2.0: **NO-GO** - Decline politely

### Phase 3: Requirements Discovery

**Gate 3: "Đã hiểu đủ chưa?" (Understood enough?)**

**Agent:** bidding-owner
**Skills:** rfp-analysis
**Output:** `analysis/requirements.md`, `analysis/qa-log.md`

1. Analyze RFP with `/bidkit:analyze-rfp`
2. Extract and categorize requirements (MoSCoW)
3. Identify gaps and ambiguities
4. If gaps exist, run `/bidkit:qa-session`
5. Document clarifications received
6. Gate check:
   - All P0/P1 requirements clear?
   - Success criteria defined?
   - Constraints understood?
   - Assumptions documented?
7. Decision: **PROCEED** to design or **CLARIFY** more

### Phase 4: Solution Design

**Gate 4: "Solution feasible?"**

**Agent:** bidding-owner
**Skills:** architecture-design, mermaidjs-v11
**Output:** `architecture/design.md`, `architecture/tech-stack.md`

1. Design architecture with `/bidkit:design-architecture`
2. Select technology stack with `/bidkit:tech-stack`
3. Create diagrams:
   - System Context (C4 Level 1)
   - Container/Component (C4 Level 2)
   - Data model (ERD)
   - Deployment diagram
4. Document Architecture Decision Records (ADRs)
5. Gate check:
   - Architecture supports all requirements?
   - Technology stack appropriate?
   - Integration points clear?
   - Scalability addressed?
   - Security considered?
6. Decision: **PROCEED** to estimation or **REDESIGN**

### Phase 5: Estimation & Proposal

**Gate 5: "Proposal ready?"**

**Agent:** bidding-owner
**Skills:** effort-estimation
**Output:** `estimates/effort.md`, `proposal/proposal.md`

1. Create effort estimate with `/bidkit:estimate`
   - Work Breakdown Structure (WBS)
   - PERT estimates for each component
   - Team structure
   - Timeline with milestones
   - Risk buffer application
2. Generate proposal with `/bidkit:generate-proposal`
3. Quality review:
   - Executive summary compelling?
   - All sections complete?
   - Numbers consistent?
   - Diagrams render correctly?
   - Professional tone?
4. Decision: **SUBMIT** or **REVISE**

### Phase 6: Client Presentation

**Gate 6: "Client bought-in?"**

**Agent:** bidding-owner
**Skills:** client-presentation, mermaidjs-v11
**Output:** `presentation/` folder with materials

1. Prepare presentation with `/bidkit:prepare-presentation`
2. Create materials:
   - Slide outline
   - Key messages (3-5)
   - Architecture diagrams
   - Q&A preparation
   - Leave-behind document
3. Conduct presentation
4. Handle Q&A with prepared responses
5. Gate check:
   - Client understood solution?
   - Major concerns addressed?
   - Decision timeline clear?
   - Next steps agreed?
6. Decision: **PROCEED** to negotiation or **ADDRESS CONCERNS**

### Phase 7: Negotiation & Close

**Gate 7: "Terms agreed?"**

**Agent:** bidding-owner
**Skills:** negotiation-support
**Output:** `negotiation/` folder with strategy and terms

1. Prepare strategy with `/bidkit:negotiate strategy`
   - Define boundaries (walk-away, target, BATNA)
   - Identify trade-off options
   - Prepare for common requests
2. Negotiate terms with `/bidkit:negotiate terms`
   - Respond to client requests
   - Trade concessions strategically
   - Document all agreements
3. Close deal with `/bidkit:negotiate close`
   - Verify all terms agreed
   - Prepare contract summary
   - Execute closing technique
4. Post-close:
   - Send confirmation
   - Prepare contract
   - Schedule kickoff
5. Decision: **CONTRACT SIGNED** or **CONTINUE NEGOTIATING**

## Quality Gates Summary

| Gate | Question | Pass Criteria |
|------|----------|---------------|
| 1 | Có đáng nhìn? | Basic viability confirmed |
| 2 | Go/No-Go? | Score ≥3.0, no dealbreaker red flags |
| 3 | Đã hiểu đủ chưa? | P0/P1 requirements clear, assumptions documented |
| 4 | Solution feasible? | Architecture supports requirements, tech stack appropriate |
| 5 | Proposal ready? | Complete, consistent, professional document |
| 6 | Client bought-in? | Concerns addressed, ready to proceed |
| 7 | Terms agreed? | All material terms agreed, contract ready |

## Decision Trees

### Qualification Decision

```
Qualification Score?
├── 4.0 - 5.0 → GO: Pursue aggressively
│   └── Assign dedicated resources
├── 3.0 - 3.9 → CONDITIONAL: Proceed with caution
│   └── Set conditions, track closely
├── 2.0 - 2.9 → REVIEW: Gather more information
│   └── Schedule qualification meeting
└── < 2.0 → NO-GO: Decline politely
    └── Send professional decline, keep relationship
```

### Architecture Complexity

```
Project complexity?
├── Small team (<5), MVP → Monolith
├── Medium, bounded contexts → Modular monolith
├── Large, independent scaling → Microservices
└── Event-driven, variable load → Serverless
```

### Presentation Type

```
Audience?
├── CxO, Business → Executive pitch (15-20 min)
├── Technical team → Technical defense (45-60 min)
└── End users → Demo walkthrough (30-45 min)
```

### Negotiation Response

```
Client request?
├── Price reduction → Trade for scope/terms/commitment
├── Scope addition → Price increase or trade
├── Timeline acceleration → Resource increase or scope reduction
└── Payment terms → Trade for discount or milestone structure
```

## Outputs

| Deliverable | Location | Phase |
|-------------|----------|-------|
| Qualification Report | `analysis/qualification.md` | 2 |
| Requirements Analysis | `analysis/requirements.md` | 3 |
| Q&A Log | `analysis/qa-log.md` | 3 |
| Architecture Design | `architecture/design.md` | 4 |
| Technology Stack | `architecture/tech-stack.md` | 4 |
| Effort Estimation | `estimates/effort.md` | 5 |
| Complete Proposal | `proposal/proposal.md` | 5 |
| Presentation Materials | `presentation/` | 6 |
| Negotiation Strategy | `negotiation/strategy.md` | 7 |
| Agreed Terms | `negotiation/terms.md` | 7 |

## Related

- **Commands:** /bidkit:new, /bidkit:set, /bidkit:status, /bidkit:qualify, /bidkit:analyze-rfp, /bidkit:qa-session, /bidkit:design-architecture, /bidkit:tech-stack, /bidkit:estimate, /bidkit:generate-proposal, /bidkit:prepare-presentation, /bidkit:negotiate
- **Skills:** opportunity-qualification, rfp-analysis, architecture-design, effort-estimation, client-presentation, negotiation-support, mermaidjs-v11
- **Agents:** bidding-owner
- **Rules:** architecture-rules.md, estimation-rules.md, proposal-rules.md
- **Workflow:** rfp-to-proposal.md (subset of this workflow)
