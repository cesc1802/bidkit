# Output Style: Concise Proposal

## Style Description

Streamlined, focused documentation style suitable for agile teams, startups, or quick turnaround proposals.

## Tone

- Direct and clear
- Action-oriented
- Minimal fluff
- Technical focus
- Results-driven

## Structure

### Document Layout

1. **Header** (not a full cover page)
   - Project name
   - Client name
   - Date

2. **TL;DR Summary**
   - 3-5 bullet points
   - Immediately actionable

3. **Core Sections**
   - Problem → Solution → Execution
   - Tables over prose
   - Diagrams for architecture

4. **Appendix** (optional)
   - Only if requested

## Formatting Guidelines

### Headers

Simple, no numbering:
```
# Main Section
## Subsection
```

### Content Priority

1. Lead with conclusions
2. Support with data
3. Details in tables
4. Minimal narrative

### Tables

Heavy use of tables:
```markdown
| What | How | When | Effort |
|------|-----|------|--------|
```

### Lists

- Short bullet points
- Action items
- Max 5 items

### Diagrams

- Only essential diagrams
- System overview
- One architecture diagram
- Timeline if needed

## Language Conventions

### Do Use

- "We'll..." (contractions OK)
- Short sentences
- Technical terms (explain once)
- Numbers over words

### Avoid

- Long paragraphs
- Repetition
- Excessive qualifiers
- Formal phrasing

## Section Templates

### TL;DR Template

```markdown
# [Project Name]

## TL;DR

- **What:** [One sentence solution]
- **Timeline:** [X] weeks
- **Effort:** [X] man-days
- **Stack:** [Key technologies]
- **Start:** [Ready date]
```

### Solution Template

```markdown
## Solution

### Architecture

[Single diagram]

### Stack

| Layer | Tech | Why |
|-------|------|-----|
| Frontend | React | Ecosystem |
| Backend | Node.js | Team skill |
| Database | PostgreSQL | ACID needs |
| Cloud | AWS | Preference |

### Key Features

| Feature | Approach | Effort |
|---------|----------|--------|
| Auth | JWT + OAuth | 5 MD |
| Dashboard | React + Charts | 8 MD |
```

### Timeline Template

```markdown
## Timeline

| Phase | Weeks | Deliverable |
|-------|-------|-------------|
| Setup | 1 | Env ready |
| Sprint 1 | 2 | Core API |
| Sprint 2 | 2 | UI + Integration |
| QA | 1 | Tested release |
| Launch | 1 | Production |

**Total: 7 weeks**
```

### Estimation Template

```markdown
## Estimation

### Summary

| | Value |
|---|---|
| Effort | 45 MD |
| Duration | 7 weeks |
| Team | 2 devs + 1 QA |
| Buffer | 20% |

### Breakdown

| Module | MD |
|--------|-----|
| Auth | 5 |
| Users | 8 |
| Dashboard | 12 |
| Reports | 10 |
| Testing | 8 |
| DevOps | 5 |
| **Total** | **48** |
```

### Risks Template

```markdown
## Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| API delays | High | Mock first |
| Scope creep | Med | Weekly reviews |
| Data migration | Med | Test early |
```

## When to Use This Style

✅ Good for:
- Startups
- Agile teams
- Quick turnarounds
- Technical audiences
- Repeat clients
- Small-medium projects

❌ Avoid for:
- Enterprise RFPs
- Government contracts
- Formal procurement
- First-time clients
- Complex multi-phase projects

## Quality Checklist

- [ ] Can read in 5 minutes
- [ ] TL;DR captures essence
- [ ] One clear diagram
- [ ] Numbers add up
- [ ] No fluff
- [ ] Actionable
