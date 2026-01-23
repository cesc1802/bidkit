# Architecture Design Checklist

## Requirements Gathered

- [ ] Functional requirements documented
- [ ] Non-functional requirements identified (performance, scalability, security)
- [ ] Constraints understood (budget, timeline, team skills, compliance)
- [ ] Integration points identified
- [ ] User types defined

## Architecture Style

- [ ] Style selected with justification
- [ ] Trade-offs documented
- [ ] Validated against NFRs

## Diagrams Created

- [ ] System Context (C4 Level 1) - external systems, users
- [ ] Container Diagram (C4 Level 2) - apps, databases, services
- [ ] Component Diagram (if complex) - internal modules
- [ ] Deployment Diagram - infrastructure layout
- [ ] Sequence Diagram (if needed) - complex flows

## Quality Attributes Addressed

| Attribute | How Addressed |
|-----------|---------------|
| Scalability | Horizontal scaling, caching, sharding strategy |
| Performance | CDN, caching, async processing |
| Availability | Redundancy, failover, multi-AZ |
| Security | Auth, encryption, defense in depth |
| Maintainability | Modularity, documentation, testing |
| Observability | Logging, metrics, tracing |

## Technology Mapping

- [ ] Component-to-technology mapping table created
- [ ] Technology choices justified
- [ ] Team familiarity considered
- [ ] Licensing/cost evaluated

## Security Considerations

- [ ] Authentication mechanism defined
- [ ] Authorization model (RBAC/ABAC) specified
- [ ] Data encryption (at-rest, in-transit)
- [ ] API security (rate limiting, validation)
- [ ] Compliance requirements addressed

## ADRs Documented

Each decision record must include:
- **Context** - Why decision needed
- **Decision** - What was chosen
- **Consequences** - Trade-offs and implications

## Final Validation

- [ ] Architecture supports all requirements
- [ ] No obvious bottlenecks
- [ ] Failure scenarios considered
- [ ] Cost implications understood
- [ ] Migration/evolution path clear
