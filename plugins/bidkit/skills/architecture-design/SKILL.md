---
name: architecture-design
description: Design software architectures for proposals using the C4+1 model (C4 diagrams mapped onto Kruchten's 4+1 views). Always specifies ISO/IEC 25010 non-functional requirements. Triggers on system design, architecture patterns, C4 diagrams, 4+1 views, component design, infrastructure planning.
license: MIT
---

# Architecture Design

Design scalable, maintainable software architectures for IT/Software project proposals.

**Method:** C4+1 — describe the system with C4 diagrams organized through Kruchten's 4+1 viewpoints, where the **+1 Scenarios view validates the design against requirements**, including the mandatory ISO/IEC 25010 NFRs.

## When to Use

- Designing system architecture for new projects
- Creating technical proposals with architecture diagrams
- Selecting architecture patterns (monolith, microservices, serverless)
- Planning infrastructure and deployment strategies

## Quick Reference

| Criteria | Monolith | Microservices | Serverless |
|----------|----------|---------------|------------|
| Team | <5 devs | >10 devs | Any |
| Timeline | <3 months | >6 months | Rapid |
| Complexity | Simple | Complex domains | Event-driven |
| Scaling | Vertical | Independent | Auto |

## Core Workflow (C4+1)

1. **Gather Requirements** - Functional + **mandatory ISO/IEC 25010 NFRs** (see `references/nfr-iso25010.md`) + constraints
2. **Select Style** - Use decision matrix above
3. **Design the 4+1 views** - Logical, Process, Development, Physical, each rendered with the matching C4 diagram (see view→diagram map in `references/diagrams.md`)
4. **Build the +1 Scenarios view** - Write quality-attribute scenarios (one per relevant ISO 25010 characteristic) and trace each through the four views to prove the design meets it
5. **Document Decisions** - ADRs for key choices

## C4+1 at a Glance

| 4+1 View | Concern | C4 Diagram |
|----------|---------|------------|
| Logical | Functionality | Context + Component |
| Process | Concurrency, runtime NFRs | Dynamic (sequence) |
| Development | Module/code organization | Component |
| Physical | Deployment topology, infra NFRs | Deployment |
| **+1 Scenarios** | **Validation vs. functional + ISO 25010 NFRs** | **Dynamic, driven by key scenarios** |

## References

| Topic | File |
|-------|------|
| NFRs (ISO 25010, mandatory) | `references/nfr-iso25010.md` |
| Patterns | `references/patterns.md` |
| Diagrams + 4+1 mapping | `references/diagrams.md` |
| Checklist | `references/checklist.md` |
| Cloud | `references/cloud-patterns.md` |

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis, effort-estimation, mermaidjs-v11

## Output Requirements

- Architecture style with justification
- The 4+1 views, each with its C4 diagram:
  - Logical: System Context (C4 L1) + Component (C4 L3)
  - Process: Dynamic/sequence diagram
  - Development: Component/container diagram (C4 L2/L3)
  - Physical: Deployment diagram
- **+1 Scenarios view: quality-attribute scenario per relevant ISO 25010 characteristic, each with a measurable target and how the design meets it**
- Technology mapping table
- **ISO/IEC 25010 NFR specification table (mandatory, every proposal)**
- Key ADRs documented

## Best Practices

1. Start with C4 System Context (Logical view) before diving into components
2. Treat ISO 25010 NFRs as mandatory inputs, not an afterthought — specify measurable targets
3. Use the +1 Scenarios view to prove every NFR is satisfied across the four views
4. Document decisions with ADRs (context, options, rationale)
5. Match architecture complexity to team size and timeline
