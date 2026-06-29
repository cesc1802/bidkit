# Architecture Design Checklist

## Requirements Gathered

- [ ] Functional requirements documented
- [ ] **ISO/IEC 25010 NFRs specified with measurable targets** (see `nfr-iso25010.md`) — all 8 core characteristics, Safety if domain warrants
- [ ] Constraints understood (budget, timeline, team skills, compliance)
- [ ] Integration points identified
- [ ] User types defined

## Architecture Style

- [ ] Style selected with justification
- [ ] Trade-offs documented
- [ ] Validated against NFRs

## Diagrams Created (C4+1 — all four views + Scenarios)

- [ ] **Logical view** — System Context (C4 L1) + Component (C4 L3)
- [ ] **Process view** — Dynamic/sequence diagram (concurrency, runtime)
- [ ] **Development view** — Container/Component diagram (C4 L2/L3)
- [ ] **Physical view** — Deployment diagram (infrastructure layout)
- [ ] **+1 Scenarios view** — quality-attribute scenario diagram per critical NFR

## Quality Attributes Addressed (ISO/IEC 25010)

Each in-scope characteristic needs a measurable target and a validating scenario.

| Characteristic | How Addressed |
|----------------|---------------|
| Functional Suitability | Requirement coverage, defect-density target |
| Performance Efficiency | CDN, caching, async; p95 latency / throughput target |
| Compatibility | Standard protocols, integration contracts |
| Interaction Capability | Accessibility (WCAG), task success, learnability |
| Reliability | Redundancy, failover, multi-AZ; uptime / RTO / RPO |
| Security | AuthN/AuthZ, encryption at-rest/in-transit, audit, compliance |
| Maintainability | Modularity, documentation, test coverage |
| Flexibility (Portability) | Horizontal scaling, IaC, env parity |
| Safety (if applicable) | Fail-safe behavior, hazard handling |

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
