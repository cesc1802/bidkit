---
name: architecture-design
description: Design software architectures for proposals. Triggers on system design, architecture patterns, C4 diagrams, component design, infrastructure planning.
license: MIT
---

# Architecture Design

Design scalable, maintainable software architectures for IT/Software project proposals.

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

## Core Workflow

1. **Gather Requirements** - Functional, non-functional, constraints
2. **Select Style** - Use decision matrix above
3. **Design Layers** - Presentation → Application → Domain → Infrastructure
4. **Create Diagrams** - System Context → Container → Component → Deployment
5. **Document Decisions** - ADRs for key choices

## References

| Topic | File |
|-------|------|
| Patterns | `references/patterns.md` |
| Diagrams | `references/diagrams.md` |
| Checklist | `references/checklist.md` |
| Cloud | `references/cloud-patterns.md` |

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** rfp-analysis, effort-estimation, mermaidjs-v11

## Output Requirements

- Architecture style with justification
- System context diagram (C4 Level 1)
- Component/container diagram (C4 Level 2)
- Technology mapping table
- Security considerations
- Scalability approach
- Key ADRs documented

## Best Practices

1. Start with C4 System Context before diving into components
2. Document decisions with ADRs (context, options, rationale)
3. Match architecture complexity to team size and timeline
