---
description: Recommend technology stack for the project
argument-hint: "[constraint]"
---

💡💡💡
Activate `architecture-design` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`tech-stack`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments

- $CONSTRAINT = $ARGUMENTS (optional technology constraint, e.g., "AWS only", "Node.js backend")

## Mission

Recommend a comprehensive technology stack tailored to the project requirements and architecture.

## Prerequisites

- Run `/bidkit:design-architecture` first
- **Terminology**: Read `analysis/glossary.md` (the bid's Ubiquitous Language) and refer to components/contexts by their canonical terms when justifying technology choices.
- Read `${CLAUDE_PLUGIN_ROOT}/rules/architecture-rules.md` for technology guidelines

## Workflow

1. **Evaluate Project Needs**
   - Project type (Web, Mobile, API)
   - Scale requirements
   - Team expertise (if known)
   - Budget/timeline constraints
   - Long-term maintainability

2. **Select Frontend Stack**
   - Framework: React, Vue, Angular, Svelte
   - State management: Zustand, Redux, Pinia
   - UI library: shadcn/ui, MUI, Tailwind
   - Build tool: Vite, Next.js, Nuxt

3. **Select Backend Stack**
   - Runtime: Node.js, Python, Go, Java, .NET
   - Framework: Express, FastAPI, Gin, Spring
   - ORM: Prisma, Drizzle, SQLAlchemy
   - API style: REST, GraphQL, gRPC

4. **Select Database Stack**
   - Primary DB: PostgreSQL, MySQL, MongoDB
   - Cache: Redis, Memcached
   - Search: Elasticsearch, Algolia (if needed)
   - Queue: RabbitMQ, Kafka, SQS (if needed)

5. **Select Infrastructure Stack**
   - Cloud: AWS, Azure, GCP
   - Containers: Docker, Kubernetes
   - IaC: Terraform, Pulumi
   - CI/CD: GitHub Actions, GitLab CI

## Output

Save to active bid's `architecture/tech-stack.md` (check `.active-bid` for path).

Include:
- Stack Summary table (Layer, Technology, Rationale)
- Frontend Stack details with library choices
- Backend Stack details with library choices
- Database Stack with purpose for each
- Infrastructure Stack with cloud services
- DevOps tooling
- Alternatives Considered table (why not chosen)

## Status Update

After saving the tech stack, update the bid's `README.md`:
1. Check the "Tech Stack Selection" checkbox: `- [x] Tech Stack Selection`
