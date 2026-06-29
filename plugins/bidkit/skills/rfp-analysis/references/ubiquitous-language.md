# Ubiquitous Language & Bounded Contexts

Define the project's shared vocabulary **before** the requirements deep-dive, using
Domain-Driven Design (DDD) concepts. Every downstream bid document reuses these exact
terms, so the proposal speaks one consistent language end-to-end.

## Concepts

- **Bounded Context** — a boundary (a subdomain, module, or capability area) within which
  a term has one precise, unambiguous meaning. The same word can mean different things in
  different contexts (e.g. "Account" in *Billing* vs "Account" in *Identity*).
- **Ubiquitous Language** — the canonical term + definition shared by client, RFP, and our
  team inside a given context. We pick ONE canonical term per concept and map every RFP
  synonym onto it.

## How to Build It

1. **Identify bounded contexts** from the extracted RFP — group requirements/features into
   3–7 coherent capability areas (e.g. Identity & Access, Catalog, Ordering, Billing,
   Reporting). Note relationships (which context is upstream/downstream of which).
2. **Extract candidate terms** — every domain noun/verb the RFP uses (entities, roles,
   actions, states, documents). Assign each to the context where it primarily lives.
3. **Pick the canonical term** per concept. Prefer the client's RFP wording unless it is
   ambiguous or overloaded; then choose a clearer term and record the RFP wording as a synonym.
4. **Define precisely** — one sentence, unambiguous, testable. Avoid circular definitions.
5. **Map synonyms** — list every RFP word that means the same thing → canonical term.
6. **Flag conflicts** — same word, different meaning across contexts; or different words,
   same meaning. Resolve or raise as a clarification question.

## Quality Bar

- Every functional requirement can be phrased using only glossary terms.
- No concept has two competing canonical terms.
- No canonical term is defined by another undefined term.
- Cross-context shared terms are listed once, not duplicated per context.

## Glossary Template (`analysis/glossary.md`)

```markdown
# Ubiquitous Language & Bounded Contexts — [Project Name]

> Canonical vocabulary for this bid. ALL bid documents (requirements, user stories,
> architecture, tech stack, estimates, proposal, presentation, negotiation) MUST use these
> exact terms. When a new domain term appears in any later stage, add it here FIRST.

## Bounded Context Map

| Context | Responsibility | Core Concepts | Relationships |
|---------|----------------|---------------|---------------|
| [Context A] | [what it owns] | [term, term] | upstream of [B] |
| [Context B] | [what it owns] | [term, term] | downstream of [A] |

```mermaid
flowchart LR
  A[Context A] -->|provides X| B[Context B]
  A --> C[Context C]
```

## Glossary by Bounded Context

### Context: [Name]

| Canonical Term | Definition | RFP Synonyms (→ canonical) | Notes |
|----------------|------------|----------------------------|-------|
| [Term] | [one precise sentence] | "[rfp word]", "[other word]" | [usage note] |

## Cross-Context Terms

| Term | Definition | Shared By |
|------|------------|-----------|
| [Term] | [meaning] | [Context A, Context B] |

## Term Mapping (RFP Wording → Canonical)

| RFP Wording | Canonical Term | Context |
|-------------|----------------|---------|
| [as written in RFP] | [canonical] | [Context] |

## Open Terminology Questions

- [ ] [Ambiguous/overloaded term needing client clarification]
```
