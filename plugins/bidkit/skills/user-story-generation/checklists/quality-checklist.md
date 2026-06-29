# User Story Quality Checklist

Run this checklist against every generated user story before finalizing output.

## 1. Format

- [ ] Follows "As a [role], I want [goal], so that [benefit]" structure
- [ ] Role is a specific actor (not "user" when a more precise role exists)
- [ ] Goal describes desired capability, not implementation
- [ ] Benefit explains why this matters to the user or business

## 2. INVEST Compliance

- [ ] **Independent** — Story delivers value without other stories being complete
- [ ] **Negotiable** — Describes outcome, not implementation details
- [ ] **Valuable** — Clear user-facing or business value
- [ ] **Estimable** — Enough detail for the team to provide an effort estimate
- [ ] **Small** — Completable within one sprint (1-5 days)
- [ ] **Testable** — Acceptance criteria define clear pass/fail conditions

If any criterion fails, document the gap and either fix the story or flag it for discussion.

## 3. Acceptance Criteria

- [ ] Minimum 3 scenarios per story
- [ ] Includes happy path scenario
- [ ] Includes at least one edge case scenario
- [ ] Includes at least one negative/error scenario
- [ ] Uses Gherkin Given/When/Then format
- [ ] Scenarios use concrete values (not "valid input" — specific examples)
- [ ] Each scenario tests one behavior only

## 4. Traceability

- [ ] Each story has a unique ID (US-001, US-002, etc.)
- [ ] Each story maps to at least one FR from `analysis/requirements.md`
- [ ] Source FR ID is documented in the story
- [ ] Stories are grouped by epic/module matching FR categories

## 5. Proposal-Ready

- [ ] Stories are clear enough for effort estimation (no ambiguous scope)
- [ ] Stories provide enough technical context for architecture design
- [ ] Priority (P0/P1/P2) assigned to every story
- [ ] No orphan stories (every story belongs to an epic)
- [ ] Assumptions and open questions documented per story where applicable
