# INVEST Criteria Reference

INVEST is a mnemonic for six qualities of a well-written user story.

## Criteria

### Independent

Story delivers value on its own without requiring another story to be completed first.

| Quality | Example |
|---------|---------|
| Good | "As a user, I want to search products by name so I can find what I need quickly" |
| Bad | "As a user, I want to see search results" (depends on search being built first, no standalone value) |

**Fix when violated:** Split coupled stories so each has a self-contained outcome. If truly inseparable, merge into one story.

### Negotiable

The story describes the desired outcome, not the implementation. Details can be discussed and adjusted by the team.

| Quality | Example |
|---------|---------|
| Good | "As an admin, I want to export user data for compliance auditing" |
| Bad | "As an admin, I want a CSV export button in the top-right corner using the Apache POI library" (prescribes UI and tech) |

**Fix when violated:** Remove implementation details from the story. Move technical preferences to notes.

### Valuable

The story delivers clear value to a user or the business. Every story should answer "why does this matter?"

| Quality | Example |
|---------|---------|
| Good | "As a shopper, I want to save items to a wishlist so I can purchase them later" |
| Bad | "As a developer, I want to refactor the database schema" (no user-facing value stated) |

**Fix when violated:** Rewrite to connect technical work to user/business outcome. If no value, it may be a task, not a story.

### Estimable

The team has enough understanding to provide a reasonable effort estimate.

| Quality | Example |
|---------|---------|
| Good | "As a user, I want to receive email notifications when my order ships" |
| Bad | "As a user, I want AI-powered personalization" (too vague to estimate) |

**Fix when violated:** Break into smaller stories or add a spike/research story first to reduce uncertainty.

### Small

The story can be completed within one sprint (typically 1-5 days of effort).

| Quality | Example |
|---------|---------|
| Good | "As a user, I want to reset my password via a link sent to my email" |
| Bad | "As a user, I want a complete authentication system with SSO, MFA, and social login" (epic, not a story) |

**Fix when violated:** Split into multiple stories. Each should be independently deliverable.

### Testable

The story has clear, verifiable acceptance criteria. You can determine objectively whether it passes or fails.

| Quality | Example |
|---------|---------|
| Good | "As a user, I want to see an error message when I submit an empty form" (clear pass/fail) |
| Bad | "As a user, I want the app to be user-friendly" (subjective, untestable) |

**Fix when violated:** Add specific acceptance criteria with concrete inputs and expected outputs.

## Quick Reference Checklist

| # | Criterion | Key Question |
|---|-----------|-------------|
| I | Independent | Can this story be delivered without other stories? |
| N | Negotiable | Does it describe what, not how? |
| V | Valuable | Does a user or the business benefit directly? |
| E | Estimable | Can the team size this with reasonable confidence? |
| S | Small | Can it be completed in one sprint? |
| T | Testable | Can we write a pass/fail test for it? |
