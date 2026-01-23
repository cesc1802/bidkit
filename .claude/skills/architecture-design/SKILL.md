---
name: architecture-design
description: Design software architectures for proposals. Triggers on system design, architecture patterns, C4 diagrams, component design, infrastructure planning.
---

# Architecture Design Skill

Design scalable, maintainable software architectures for IT/Software project proposals.

## When to Use

- Designing system architecture for new projects
- Creating technical proposals with architecture diagrams
- Selecting architecture patterns (monolith, microservices, serverless)
- Planning infrastructure and deployment strategies

## Quick Decision Matrix

| Criteria | Monolith | Microservices | Serverless |
|----------|----------|---------------|------------|
| Team | <5 devs | >10 devs | Any |
| Timeline | <3 months | >6 months | Rapid |
| Complexity | Simple | Complex domains | Event-driven |
| Scaling | Vertical | Independent | Auto |

## Design Process

1. **Gather Requirements** - Functional, non-functional, constraints
2. **Select Style** - Use decision matrix above
3. **Design Layers** - Presentation → Application → Domain → Infrastructure
4. **Create Diagrams** - System Context → Container → Component → Deployment
5. **Document Decisions** - ADRs for key choices

## Architecture Selection Logic

```
IF small_team AND tight_timeline → Monolith
IF complex_domain AND independent_scaling → Microservices
IF event_driven AND variable_load → Serverless
IF mixed_requirements → Hybrid
```

## References

| Topic | File | Use When |
|-------|------|----------|
| Patterns | `references/patterns.md` | Selecting architecture/data/resilience patterns |
| Diagrams | `references/diagrams.md` | Creating Mermaid C4/component/deployment diagrams |
| Checklist | `references/checklist.md` | Validating architecture completeness |
| Cloud | `references/cloud-patterns.md` | Designing AWS/GCP/Azure infrastructure |

## Output Requirements

Every architecture design must include:
- Architecture style with justification
- System context diagram (C4 Level 1)
- Component/container diagram (C4 Level 2)
- Technology mapping table
- Security considerations
- Scalability approach
- Key ADRs documented
