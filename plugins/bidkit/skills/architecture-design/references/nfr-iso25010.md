# Non-Functional Requirements — ISO/IEC 25010 (Mandatory)

Every architecture in a proposal **must** specify NFRs against the ISO/IEC 25010
product quality model. Do not skip characteristics; if one is out of scope, state
why. Each NFR needs a **measurable target**, not an adjective.

## Quality Characteristics

| # | Characteristic | What it covers | Specify (example targets) |
|---|----------------|----------------|---------------------------|
| 1 | Functional Suitability | Completeness, correctness, appropriateness | Coverage of stated requirements; defect density target |
| 2 | Performance Efficiency | Time behavior, resource use, capacity | p95 latency ≤ 300ms; ≤ 70% CPU at peak; 1k RPS |
| 3 | Compatibility | Co-existence, interoperability | API/protocol standards; integration contracts |
| 4 | Interaction Capability (Usability) | Learnability, operability, accessibility, UI aesthetics | WCAG 2.1 AA; task success rate; onboarding time |
| 5 | Reliability | Maturity, availability, fault tolerance, recoverability | 99.9% uptime; RTO ≤ 1h, RPO ≤ 15m; MTBF |
| 6 | Security | Confidentiality, integrity, authenticity, accountability, non-repudiation | AuthN/AuthZ model; encryption at-rest/in-transit; audit logging; compliance (e.g. GDPR/SOC2) |
| 7 | Maintainability | Modularity, reusability, analysability, modifiability, testability | Module boundaries; test coverage ≥ 80%; cyclomatic limits |
| 8 | Flexibility (Portability) | Adaptability, scalability, installability, replaceability | Horizontal scaling target; multi-cloud/IaC; env parity |
| 9 | Safety | Operational constraint, hazard warning, fail-safe (2023 addition) | Apply for systems with physical/financial/health impact; else mark N/A |

> ISO/IEC 25010:2023 renamed *Usability → Interaction Capability* and *Portability → Flexibility*,
> and added *Safety*. Characteristics 1–8 are always assessed; #9 only when the domain warrants it.

## Quality-Attribute Scenario Template (+1 Scenarios view)

Use this to make each NFR testable and to feed the C4 Dynamic diagram in the
Scenarios view. One scenario per relevant characteristic.

```
Source:        who/what triggers (user, system, attacker, load generator)
Stimulus:      the event (10k concurrent users, node failure, malformed request)
Environment:   state (peak load, degraded mode, normal)
Artifact:      part of the system affected (API, DB, queue)
Response:      what the system does (serves, fails over, rejects, logs)
Measure:       the target (p95 ≤ 300ms, recover ≤ 60s, 0 data loss)
```

Example (Reliability):
> Source: infra · Stimulus: primary DB AZ fails · Environment: peak load ·
> Artifact: RDS · Response: auto-failover to standby · Measure: RTO ≤ 60s, RPO ≤ 15m.

## How to Apply

1. During **Gather Requirements**, fill the table above with targets drawn from the
   RFP, constraints, and domain norms. Flag any target the RFP leaves unstated as an
   assumption.
2. For each characteristic in scope, write a quality-attribute scenario.
3. In the **+1 Scenarios view**, trace each scenario through the Logical, Process,
   Development, and Physical views to show the architecture satisfies it.
4. Surface unmet/at-risk NFRs as risks and ADRs.