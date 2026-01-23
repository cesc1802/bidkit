# Architecture Diagrams Reference

## C4 Model Levels

1. **Context** (Level 1) - System + external actors
2. **Container** (Level 2) - Applications, databases, services
3. **Component** (Level 3) - Internal modules (complex systems only)
4. **Code** (Level 4) - Classes/functions (rarely needed)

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

## Sequence Diagram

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

## Mermaid Syntax Quick Reference

**Node shapes:** `[rect]` `(rounded)` `{diamond}` `[(cylinder)]` `((circle))`
**Arrows:** `-->` solid, `-.->` dotted, `==>` thick
**Subgraphs:** `subgraph name ... end`
**Direction:** `TB` top-bottom, `LR` left-right
