# Proposal Hooks

## Pre-Execution Hooks

### Before `/analyze-rfp`

```yaml
hook: pre-analyze-rfp
actions:
  - validate: requirements_input
    message: "Please provide the RFP document or requirements text."
  - check: clarity
    prompt: "Are the requirements clear enough to analyze? If not, list questions first."
```

### Before `/design-architecture`

```yaml
hook: pre-design-architecture
requires:
  - requirements_analyzed
actions:
  - validate: requirements_analysis_exists
    message: "Run /analyze-rfp first to understand requirements."
  - load: rules/architecture-rules.md
  - load: skills/architecture-design.md
```

### Before `/estimate`

```yaml
hook: pre-estimate
requires:
  - requirements_analyzed
  - architecture_designed
actions:
  - validate: scope_defined
    message: "Ensure architecture is designed before estimating."
  - load: rules/estimation-rules.md
  - load: skills/effort-estimation.md
```

### Before `/generate-proposal`

```yaml
hook: pre-generate-proposal
requires:
  - requirements_analyzed
  - architecture_designed
  - estimation_complete
actions:
  - validate: all_sections_ready
    message: "Complete analysis, architecture, and estimation first."
  - load: rules/proposal-rules.md
  - load: output-styles/proposal-formal.md
```

## Post-Execution Hooks

### After `/analyze-rfp`

```yaml
hook: post-analyze-rfp
actions:
  - prompt: |
      Review the analysis:
      - Are all requirements captured?
      - Any ambiguities to flag?
      - Questions for client?
  - set: requirements_analyzed = true
```

### After `/design-architecture`

```yaml
hook: post-design-architecture
actions:
  - validate: diagrams_render
    message: "Ensure all Mermaid diagrams render correctly."
  - prompt: |
      Review architecture:
      - Does it meet all NFRs?
      - Any missing components?
      - Trade-offs documented?
  - set: architecture_designed = true
```

### After `/estimate`

```yaml
hook: post-estimate
actions:
  - validate: totals_match
    message: "Ensure all estimates sum correctly."
  - prompt: |
      Review estimates:
      - Buffer included?
      - All activities covered?
      - Assumptions documented?
  - set: estimation_complete = true
```

### After `/generate-proposal`

```yaml
hook: post-generate-proposal
actions:
  - checklist:
      - "Executive summary matches content"
      - "All placeholders replaced"
      - "Numbers are consistent"
      - "Diagrams render correctly"
      - "No spelling errors"
  - export: 
      formats: [markdown, docx]
      location: ./output/
```

## Validation Hooks

### Diagram Validation

```yaml
hook: validate-diagrams
trigger: on_diagram_create
actions:
  - check: mermaid_syntax
    on_error: "Fix Mermaid syntax error before proceeding."
  - check: diagram_completeness
    prompt: "Does diagram include all necessary components?"
```

### Estimation Validation

```yaml
hook: validate-estimates
trigger: on_estimate_create
actions:
  - check: no_zero_estimates
    message: "All tasks must have non-zero estimates."
  - check: buffer_included
    message: "Ensure risk buffer is applied."
  - check: totals_calculated
    message: "Verify totals are calculated correctly."
```

### Consistency Check

```yaml
hook: check-consistency
trigger: pre-export
actions:
  - compare: 
      - estimation.total_effort
      - proposal.effort_summary
    message: "Effort numbers must match across documents."
  - compare:
      - architecture.components
      - estimation.modules
    message: "All architecture components should be estimated."
```

## Workflow State Machine

```
┌─────────────┐
│   START     │
└──────┬──────┘
       │
       ▼
┌─────────────┐     ┌─────────────────────┐
│ analyze-rfp │────►│ requirements_analyzed│
└──────┬──────┘     └─────────────────────┘
       │
       ▼
┌──────────────────┐     ┌─────────────────────┐
│ design-architecture│───►│ architecture_designed│
└──────┬───────────┘     └─────────────────────┘
       │
       ├───────────────────┐
       │                   │
       ▼                   ▼
┌─────────────┐     ┌─────────────┐
│ tech-stack  │     │  estimate   │
└──────┬──────┘     └──────┬──────┘
       │                   │
       └─────────┬─────────┘
                 │
                 ▼
       ┌─────────────────────┐
       │ generate-proposal   │
       └──────────┬──────────┘
                  │
                  ▼
              ┌───────┐
              │  END  │
              └───────┘
```

## Usage Notes

These hooks are conceptual triggers that guide the agent's workflow. When implementing:

1. **State Tracking** - Track which phases are complete
2. **Dependency Checking** - Ensure prerequisites are met
3. **Quality Gates** - Validate output before proceeding
4. **Context Loading** - Load relevant rules and skills

The agent should respect this workflow order while remaining flexible to user needs.
