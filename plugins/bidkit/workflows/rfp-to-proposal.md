# RFP to Proposal Workflow

## Purpose

End-to-end process for transforming RFP documentation into a complete, professional technical proposal. Orchestrates requirement analysis, architecture design, technology selection, effort estimation, and final proposal generation.

## Triggers

- Received new RFP from client
- Starting bid for a new project
- User requests `/bidkit:new` followed by proposal work

## Quick Start

```bash
# 1. Initialize bid
/bidkit:new <project-name>

# 2. Add RFP to source folder
# Place documents in bids/<bid-folder>/source/

# 3. Run full workflow
/bidkit:analyze-rfp @<path-to-rfp>
/bidkit:design-architecture
/bidkit:tech-stack
/bidkit:estimate
/bidkit:generate-proposal
```

## Agents Involved

| Agent | Role | Skills Used |
|-------|------|-------------|
| bidding-owner | Primary orchestrator | rfp-analysis, architecture-design, effort-estimation |
| claude | Supporting tasks | mermaidjs-v11, planning |

## Process

### Phase 1: Bid Setup

**Agent:** User / Claude
**Output:** Organized bid folder structure

1. Create new bid folder with `/bidkit:new <project-name>`
2. Add RFP and supporting documents to `source/` folder
3. Verify bid structure is ready with `/bidkit:status`

### Phase 2: Requirements Analysis

**Agent:** bidding-owner
**Skill:** rfp-analysis
**Output:** `analysis/requirements.md`

1. Read and parse RFP document
2. Extract project overview and business objectives
3. Categorize requirements using MoSCoW prioritization
   - P0: Must-Have (Critical)
   - P1: Should-Have (Important)
   - P2: Could-Have (Nice-to-have)
   - P3: Won't-Have (Out of scope)
4. Identify non-functional requirements (performance, security, scalability)
5. Document constraints and assumptions
6. List clarification questions for gaps
7. Save structured analysis to `analysis/requirements.md`

### Phase 3: Architecture Design

**Agent:** bidding-owner
**Skill:** architecture-design
**Output:** `architecture/design.md`

1. Review requirements analysis from Phase 2
2. Evaluate and select architecture style
   - Monolith vs Microservices vs Serverless
   - Consider: complexity, team size, timeline, budget
3. Create System Context Diagram (C4 Level 1)
4. Create Container/Component Diagram (C4 Level 2)
5. Design data architecture with ERD
6. Define infrastructure requirements
7. Document Architecture Decision Records (ADRs)
8. Save to `architecture/design.md`

### Phase 4: Technology Stack Selection

**Agent:** bidding-owner
**Skill:** architecture-design
**Output:** `architecture/tech-stack.md`

1. Review architecture design from Phase 3
2. Evaluate project constraints (team expertise, budget, timeline)
3. Select frontend stack (framework, state management, UI library)
4. Select backend stack (runtime, framework, ORM, API style)
5. Select database stack (primary DB, cache, search, queue)
6. Select infrastructure stack (cloud, containers, IaC, CI/CD)
7. Document alternatives considered with rationale
8. Save to `architecture/tech-stack.md`

### Phase 5: Effort Estimation

**Agent:** bidding-owner
**Skill:** effort-estimation
**Output:** `estimates/effort.md`

1. Create Work Breakdown Structure (WBS) based on architecture
2. Estimate each task using PERT formula
   ```
   Expected = (Optimistic + 4×Realistic + Pessimistic) / 6
   ```
3. Define team structure and roles
4. Map tasks to timeline with dependencies
5. Create Gantt chart visualization
6. Apply appropriate risk buffer (15-50% based on risk level)
7. Document assumptions clearly
8. Save to `estimates/effort.md`

### Phase 6: Proposal Generation

**Agent:** bidding-owner
**Skills:** rfp-analysis, architecture-design, effort-estimation
**Output:** `proposal/proposal.md`

1. Gather all outputs from previous phases
2. Write executive summary (project understanding, approach, key metrics)
3. Assemble complete proposal:
   - Executive Summary
   - Understanding of Requirements
   - Proposed Solution
   - Technical Architecture (with diagrams)
   - Technology Stack
   - Project Timeline
   - Effort Estimation
   - Risk Assessment
   - Team Structure
   - Assumptions & Dependencies
   - Next Steps
4. Quality check: no placeholders, consistent numbers, diagrams render
5. Save to `proposal/proposal.md`
6. Update bid `README.md` status

## Quality Gates

### Before Phase 3 (Architecture)
- [ ] Requirements document complete
- [ ] Business objectives clearly defined
- [ ] Non-functional requirements captured
- [ ] Clarification questions documented
- [ ] MoSCoW prioritization applied

### Before Phase 5 (Estimation)
- [ ] Architecture style selected with rationale
- [ ] System diagrams created (context, container)
- [ ] Technology stack defined
- [ ] Infrastructure requirements documented
- [ ] ADRs for key decisions

### Before Phase 6 (Proposal)
- [ ] WBS complete with all components
- [ ] PERT estimates for all tasks
- [ ] Timeline with milestones defined
- [ ] Team structure defined
- [ ] Risk buffer applied

### Before Submission
- [ ] Executive summary compelling and accurate
- [ ] All sections complete, no placeholders
- [ ] Numbers consistent throughout document
- [ ] Diagrams render correctly
- [ ] Professional tone maintained
- [ ] Client name correct everywhere
- [ ] Dates and version accurate

## Decision Tree

```
Project received?
├── New client → /bidkit:new + thorough analysis
├── Existing client → /bidkit:new + reference past work
└── Urgent timeline → /bidkit:new + concise proposal style

RFP clarity?
├── Clear requirements → Proceed to architecture
├── Ambiguous requirements → Document clarification questions
└── Missing information → Request clarification before proceeding

Architecture complexity?
├── Simple (small team, MVP) → Monolith
├── Medium (bounded contexts) → Modular monolith
├── Complex (scaling needs) → Microservices
└── Event-driven workloads → Serverless

Risk level?
├── Low (clear scope, known tech) → 15-20% buffer
├── Medium (some unknowns) → 25-35% buffer
└── High (new domain, complex integrations) → 40-50% buffer

Proposal style?
├── Enterprise client → Formal (detailed documentation)
└── Startup client → Concise (quick turnaround)
```

## Outputs

| Deliverable | Location |
|-------------|----------|
| Requirements Analysis | `analysis/requirements.md` |
| Architecture Design | `architecture/design.md` |
| Technology Stack | `architecture/tech-stack.md` |
| Effort Estimation | `estimates/effort.md` |
| Complete Proposal | `proposal/proposal.md` |
| Bid Status | `README.md` |

## Timeline Reference

| Phase | Typical Duration |
|-------|------------------|
| Bid Setup | 5-10 minutes |
| Requirements Analysis | 30-60 minutes |
| Architecture Design | 45-90 minutes |
| Tech Stack Selection | 20-30 minutes |
| Effort Estimation | 30-60 minutes |
| Proposal Generation | 30-45 minutes |
| **Total** | **2.5-5 hours** |

## Related

- **Commands:** /bidkit:new, /bidkit:set, /bidkit:status, /bidkit:analyze-rfp, /bidkit:design-architecture, /bidkit:tech-stack, /bidkit:estimate, /bidkit:generate-proposal
- **Skills:** rfp-analysis, architecture-design, effort-estimation, mermaidjs-v11
- **Agents:** bidding-owner
- **Rules:** architecture-rules.md, estimation-rules.md, proposal-rules.md
