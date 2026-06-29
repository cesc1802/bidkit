# Architecture Diagrams Reference

## C4 Model Levels

1. **Context** (Level 1) - System + external actors
2. **Container** (Level 2) - Applications, databases, services
3. **Component** (Level 3) - Internal modules (complex systems only)
4. **Code** (Level 4) - Classes/functions (rarely needed)

## C4+1 — Mapping C4 onto Kruchten's 4+1 Views

Use C4 diagrams as the notation; organize them through the 4+1 viewpoints so each
stakeholder concern has a home. The **+1 Scenarios view** ties the four together and
validates them against functional requirements and the ISO 25010 NFRs.

| 4+1 View | Stakeholder concern | C4 diagram to use |
|----------|---------------------|-------------------|
| Logical | End-user functionality | Context (L1) + Component (L3) |
| Process | Concurrency, runtime, performance/availability | Dynamic / Sequence |
| Development | Module & code organization, build units | Component / Container (L2/L3) |
| Physical | Deployment topology, infra NFRs | Deployment |
| **+1 Scenarios** | Validate all views vs. requirements + NFRs | Dynamic, driven by key scenarios |

Drive the Scenarios view from the quality-attribute scenarios in
`references/nfr-iso25010.md` — one runtime/sequence diagram per critical scenario.

## System Context Diagram

```mermaid
C4Context
    title System Context Diagram
    Person(user, "User", "End user of the system")
    Person(admin, "Admin", "System administrator")
    System(system, "System Name", "Main system description")
    System_Ext(ext1, "External System", "Integration description")
    System_Ext(ext2, "Third Party", "Another integration")
    Rel(user, system, "Uses", "HTTPS")
    Rel(admin, system, "Manages", "HTTPS")
    Rel(system, ext1, "Integrates", "API")
    Rel(system, ext2, "Sends data", "Webhook")
```

## Container Diagram

```mermaid
graph TB
    subgraph "System Boundary"
        WEB[Web Application<br/>React/Vue]
        API[API Server<br/>Node/Python]
        WORKER[Background Worker]
        DB[(Database<br/>PostgreSQL)]
        CACHE[(Cache<br/>Redis)]
        QUEUE[Message Queue<br/>RabbitMQ]
    end
    WEB --> API
    API --> DB
    API --> CACHE
    API --> QUEUE
    QUEUE --> WORKER
    WORKER --> DB
```

## Deployment Diagram (AWS)

```mermaid
graph TB
    subgraph AWS
        CF[CloudFront CDN]
        subgraph VPC
            ALB[Application Load Balancer]
            subgraph "Private Subnet"
                ECS[ECS/EKS Cluster]
                RDS[(RDS PostgreSQL)]
                REDIS[(ElastiCache)]
            end
        end
        S3[S3 Storage]
    end
    Users --> CF
    CF --> ALB
    CF --> S3
    ALB --> ECS
    ECS --> RDS
    ECS --> REDIS
```

## Sequence Diagram (Process / +1 Scenarios view)

```mermaid
sequenceDiagram
    actor User
    participant Web
    participant API
    participant DB
    User->>Web: Request
    Web->>API: API Call
    API->>DB: Query
    DB-->>API: Result
    API-->>Web: Response
    Web-->>User: Display
```

### NFR Scenario Diagram (failover example, Reliability)

In the +1 Scenarios view, render each critical quality-attribute scenario as its own
runtime diagram and annotate the measure (RTO/RPO, latency, etc.).

```mermaid
sequenceDiagram
    participant API
    participant Primary as RDS Primary
    participant Standby as RDS Standby (Multi-AZ)
    API->>Primary: Query
    Note over Primary: AZ failure
    Primary--xAPI: Timeout
    API->>Standby: Auto-failover (RTO ≤ 60s, RPO ≤ 15m)
    Standby-->>API: Result
```

## Mermaid Syntax Quick Reference

**Node shapes:** `[rect]` `(rounded)` `{diamond}` `[(cylinder)]` `((circle))`
**Arrows:** `-->` solid, `-.->` dotted, `==>` thick
**Subgraphs:** `subgraph name ... end`
**Direction:** `TB` top-bottom, `LR` left-right
