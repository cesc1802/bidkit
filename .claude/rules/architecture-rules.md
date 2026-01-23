# Architecture Rules

## General Principles

### 1. Separation of Concerns
- Each component should have a single, well-defined responsibility
- Avoid mixing business logic with infrastructure concerns
- Keep presentation layer separate from domain logic

### 2. Loose Coupling
- Components should communicate through well-defined interfaces
- Minimize direct dependencies between components
- Use dependency injection where appropriate

### 3. High Cohesion
- Related functionality should be grouped together
- Modules should be self-contained
- Avoid scattered logic across multiple components

### 4. Defense in Depth
- Security should be implemented at multiple layers
- Never rely on a single security control
- Assume any single layer can be compromised

## Architecture Selection Criteria

### When to Recommend Monolith

- Small team (< 5 developers)
- MVP or proof of concept
- Simple domain with limited complexity
- Tight timeline (< 3 months)
- Limited DevOps expertise

### When to Recommend Microservices

- Large team (> 10 developers)
- Complex domain with clear boundaries
- Independent scaling requirements
- Multiple technology requirements
- Long-term, evolving product

### When to Recommend Serverless

- Event-driven workloads
- Unpredictable traffic patterns
- Cost optimization priority
- Simple, stateless operations
- Rapid prototyping needs

## Design Patterns to Apply

### API Design
- Use RESTful conventions by default
- Consider GraphQL for complex, nested data
- Use gRPC for internal service communication
- Version APIs from the start

### Data Patterns
- Use CQRS for read-heavy systems
- Apply Event Sourcing for audit requirements
- Implement Saga pattern for distributed transactions
- Use Outbox pattern for reliable messaging

### Resilience Patterns
- Circuit Breaker for external dependencies
- Retry with exponential backoff
- Bulkhead for isolation
- Timeout for all external calls

## Diagram Standards

### Required Diagrams
1. System Context Diagram (C4 Level 1)
2. Container Diagram (C4 Level 2)
3. Component Diagram (C4 Level 3) - for complex modules
4. Deployment Diagram
5. Data Flow Diagram

### Diagram Tools
- Use Mermaid for all diagrams (text-based, version controllable)
- Follow C4 model conventions
- Include legends for custom notations
- Keep diagrams at appropriate abstraction level

## Naming Conventions

### Services
- Use noun-based names: `UserService`, `OrderService`
- Avoid generic names: `HelperService`, `UtilityService`
- Be specific: `PaymentGatewayService` not `PaymentService`

### APIs
- Use plural nouns for resources: `/users`, `/orders`
- Use kebab-case for multi-word: `/user-profiles`
- Include API version: `/api/v1/users`

### Databases
- Use snake_case for tables and columns
- Use singular table names: `user`, `order`
- Prefix junction tables: `user_role`

## Anti-Patterns to Avoid

1. **Big Ball of Mud** - No clear structure
2. **God Object** - Single component doing everything
3. **Spaghetti Architecture** - Tangled dependencies
4. **Golden Hammer** - Using same solution for all problems
5. **Premature Optimization** - Over-engineering before needed
6. **Distributed Monolith** - Microservices with tight coupling

## Documentation Requirements

Every architecture decision must include:
1. Context - Why this decision is needed
2. Options Considered - Alternatives evaluated
3. Decision - What was chosen
4. Rationale - Why this option was selected
5. Consequences - Trade-offs and implications
