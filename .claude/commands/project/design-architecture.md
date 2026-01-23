---
description: Design technical architecture for the project
argument-hint: [style-preference]
---

💡💡💡💡
Activate `architecture-design` skill.

## Arguments

- $STYLE = $ARGUMENTS (optional style preference)

## Mission

Design comprehensive technical architecture for the project based on requirements analysis.

## Prerequisites

- Run `/project:analyze-rfp` first
- Read `.claude/rules/architecture-rules.md` for design guidelines

## Workflow

1. **Select Architecture Style**
   Evaluate and recommend: Monolith, Microservices, Serverless, or Hybrid
   - Consider: complexity, team size, scalability, time-to-market, budget

2. **Create System Context Diagram (C4 Level 1)**
   Show external systems, users, and boundaries using Mermaid

3. **Create Container Diagram (C4 Level 2)**
   Design internal components:
   - Frontend Application(s)
   - Backend Service(s)
   - Database(s)
   - Cache Layer
   - Message Queue (if needed)
   - External Integrations

4. **Design Data Architecture**
   - Database schema overview (ERD)
   - Data flow between components
   - Caching strategy

5. **Define Infrastructure**
   - Cloud provider recommendation
   - Compute resources
   - Networking & Security
   - CI/CD pipeline

6. **Document Architecture Decision Records (ADRs)**
   For each major decision: Context, Decision, Consequences

## Output

Save to active bid's `architecture/design.md` (check `.active-bid` for path).

Include:
- Architecture Overview with style rationale
- System Context Diagram (Mermaid)
- Container/Component Diagram (Mermaid)
- Component Details table
- Data Architecture with ERD
- Infrastructure Diagram
- Security Architecture table
- ADRs for key decisions

## Status Update

After saving the architecture design, update the bid's `README.md`:
1. Check the "Architecture Design" checkbox: `- [x] Architecture Design`
