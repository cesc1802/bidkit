---
name: negotiation-support
description: Support contract negotiations from proposal acceptance to deal close. Triggers on negotiation strategy, contract terms, pricing discussions, deal structuring.
license: MIT
---

# Negotiation Support

Support the negotiation process from proposal acceptance to signed contract.

## When to Use

- Client wants to negotiate terms
- Preparing negotiation strategy
- Responding to counter-offers
- Structuring deal terms
- Contract finalization

## Quick Reference

| Pattern | Use Case |
|---------|----------|
| Price Negotiation | Responding to discount requests |
| Term Negotiation | Adjusting payment, timeline, scope |
| Risk Allocation | Liability, warranties, SLAs |
| Deal Structuring | Creative solutions for constraints |

## Core Workflow

1. **Prepare** - Understand boundaries, BATNA, priorities
2. **Listen** - Understand client's real concerns
3. **Propose** - Offer value-based solutions
4. **Agree** - Document and confirm terms
5. **Close** - Finalize contract (Gate 7)

## Negotiation Fundamentals

### Know Your Position

| Element | Definition |
|---------|------------|
| **BATNA** | Best Alternative To Negotiated Agreement |
| **Walk-away point** | Minimum acceptable terms |
| **Target** | Ideal outcome |
| **Opening** | Initial position |

### Preparation Checklist

- [ ] Define must-haves vs. nice-to-haves
- [ ] Calculate minimum acceptable price
- [ ] Identify negotiable vs. non-negotiable items
- [ ] Research client's constraints and priorities
- [ ] Prepare trade-off options
- [ ] Set authority levels (what you can decide)

## Common Negotiation Scenarios

### Price Negotiation

**Client says:** "We need 20% discount"

| Strategy | Response |
|----------|----------|
| Value reframe | "Let's look at ROI: $X investment returns $Y..." |
| Scope trade | "We can reduce price by reducing scope to..." |
| Term trade | "We can offer 10% for multi-year commitment" |
| Phase | "Start with Phase 1 at $X, then decide" |
| Hold firm | "Our pricing reflects the quality and risk we take" |

### Scope Negotiation

**Client says:** "Can you add feature X at same price?"

| Strategy | Response |
|----------|----------|
| Trade | "We can add X if we move Y to Phase 2" |
| Partial | "We can include basic X, full version is +$Z" |
| Future | "We'll prioritize X in change requests" |
| Decline | "X wasn't in scope, but we can quote separately" |

### Timeline Negotiation

**Client says:** "We need it 4 weeks earlier"

| Strategy | Response |
|----------|----------|
| Resource add | "Possible with +$X for additional team" |
| Scope reduce | "We can hit that date with reduced scope" |
| Parallel | "We can accelerate Phase 2-3 to overlap" |
| Risk accept | "Possible but increases delivery risk" |

### Payment Terms Negotiation

**Client says:** "We need 60-day payment terms"

| Strategy | Response |
|----------|----------|
| Early payment | "15% discount for upfront payment" |
| Milestone | "30 days from milestone acceptance" |
| Escrow | "Milestone payments held in escrow" |
| Hybrid | "50% on 30-day, 50% on 60-day" |

## Trade-Off Matrix

Use when client requests changes:

| They Want | We Can Offer If | We Need |
|-----------|-----------------|---------|
| Lower price | Reduced scope | Scope sign-off |
| Faster delivery | More resources | Budget increase |
| Fixed price | Detailed scope | Requirements freeze |
| Extended warranty | Usage limits | Price premium |
| Source code | License terms | IP protection |

## Non-Negotiable Items

Items that should NOT be negotiated away:

| Item | Why |
|------|-----|
| Payment for work done | Cash flow |
| IP rights (our code) | Business asset |
| Team's working hours | Sustainability |
| Quality standards | Reputation |
| Security practices | Liability |

## Negotiation Tactics Awareness

### Tactics Clients May Use

| Tactic | Description | Counter |
|--------|-------------|---------|
| Good cop/bad cop | One friendly, one demanding | Address both, stay consistent |
| Anchoring | Start with extreme position | Counter-anchor, use data |
| Deadline pressure | "Decide by Friday" | Verify real deadline |
| Nibbling | Small asks after agreement | Track cumulative impact |
| Walking away | Threaten to leave | Know your BATNA |

### Tactics to Use Carefully

| Tactic | When Appropriate |
|--------|------------------|
| Silence | After making an offer |
| Bracketing | Setting negotiation range |
| Concession trading | Never give without getting |
| Package deals | When multiple items at play |
| Future value | Long-term relationship building |

## References

| Topic | File |
|-------|------|
| Negotiation Scripts | `references/scripts.md` |
| Contract Terms Guide | `references/contract-terms.md` |
| Pricing Strategies | `references/pricing-strategies.md` |
| Closing Techniques | `references/closing.md` |

## Output Format

```markdown
# Negotiation Strategy - [Project Name]

## Current Status
- **Stage:** [Initial/Counter-offer/Final terms]
- **Client Position:** [Summary]
- **Our Position:** [Summary]

## Boundaries
| Element | Value |
|---------|-------|
| Target Price | [Amount] |
| Minimum Price | [Amount] |
| Walk-away | [Amount/Terms] |
| BATNA | [Alternative] |

## Client Priorities (Ranked)
1. [Priority 1]
2. [Priority 2]
3. [Priority 3]

## Our Priorities (Ranked)
1. [Priority 1]
2. [Priority 2]
3. [Priority 3]

## Trade-Off Options
| If Client Wants | We Offer | We Need |
|-----------------|----------|---------|
| [Request] | [Concession] | [Return] |

## Non-Negotiables
- [Item 1]
- [Item 2]

## Recommended Strategy
[Description of approach]

## Proposed Terms
[Specific terms to offer]

## Escalation Triggers
- [When to escalate to leadership]
```

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** opportunity-qualification, client-presentation

## Best Practices

1. Never negotiate against yourself
2. Always get something when you give something
3. Document all agreements in writing
4. Know your walk-away point before negotiating
5. Focus on interests, not positions
6. Build relationship while negotiating
