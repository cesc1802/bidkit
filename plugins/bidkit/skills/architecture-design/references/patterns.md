# Architecture Patterns Reference

## Architecture Styles

### Monolith
- Single deployable unit
- Shared database
- Best for: MVP, small teams, simple domains

### Microservices
- Independent services with own databases
- API communication (REST/gRPC/events)
- Best for: Large teams, complex domains, independent scaling

### Serverless
- Function-as-a-Service (FaaS)
- Event-driven, auto-scaling
- Best for: Variable workloads, rapid prototyping

### Event-Driven
- Async communication via message broker
- Decoupled producers/consumers
- Best for: Real-time processing, audit trails

## Standard Layers

```
┌─────────────────────────┐
│   Presentation Layer    │  UI, API endpoints, validation
├─────────────────────────┤
│   Application Layer     │  Use cases, orchestration, transactions
├─────────────────────────┤
│   Domain Layer          │  Business logic, entities, rules
├─────────────────────────┤
│   Infrastructure Layer  │  DB, cache, external APIs, messaging
└─────────────────────────┘
```

## API Patterns

| Pattern | Use When |
|---------|----------|
| REST | Standard CRUD, simple integrations |
| GraphQL | Complex nested data, mobile apps |
| gRPC | Internal service-to-service, high performance |

## Data Patterns

| Pattern | Use When |
|---------|----------|
| CQRS | Separate read/write optimization |
| Event Sourcing | Audit trail, temporal queries |
| Saga | Distributed transactions |
| Outbox | Reliable event publishing |

## Resilience Patterns

| Pattern | Purpose |
|---------|---------|
| Circuit Breaker | Prevent cascade failures to external deps |
| Retry + Backoff | Handle transient failures |
| Bulkhead | Isolate failures |
| Timeout | Bound all external calls |

## Anti-Patterns to Avoid

- **Big Ball of Mud** - No clear structure
- **God Object** - Single component doing everything
- **Distributed Monolith** - Microservices with tight coupling
- **Premature Optimization** - Over-engineering before needed
- **Golden Hammer** - Same solution for all problems
