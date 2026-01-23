---
name: mermaidjs-v11
description: Create diagrams with Mermaid.js v11 syntax. Use for flowcharts, sequence diagrams, class diagrams, ER diagrams, Gantt charts, state diagrams, architecture diagrams, timelines, user journeys.
license: MIT
---

# Mermaid.js v11

Create text-based diagrams using Mermaid.js declarative syntax.

## When to Use

- Creating architecture and system diagrams
- Visualizing workflows and processes
- Database schema documentation
- Project timeline visualization
- State machine and sequence documentation

## Quick Reference

````markdown
```mermaid
flowchart TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action]
    B -->|No| D[End]
```
````

## Common Diagram Types

| Type | Use For | Syntax Ref |
|------|---------|------------|
| `flowchart` | Process flows, decisions | `references/flowchart.md` |
| `sequenceDiagram` | API calls, interactions | `references/sequence.md` |
| `classDiagram` | OOP, data models | `references/class-er.md` |
| `erDiagram` | Database schemas | `references/class-er.md` |
| `stateDiagram-v2` | State machines | `references/state-gantt.md` |
| `gantt` | Project timelines | `references/state-gantt.md` |
| `C4Context` | System architecture | `references/architecture.md` |

## Basic Syntax

**Directions:** `TD/TB` top-down, `LR` left-right, `BT` bottom-up, `RL` right-left

**Node Shapes:**
- `[text]` rectangle
- `(text)` rounded
- `{text}` diamond
- `[(text)]` cylinder (DB)
- `((text))` circle

**Arrows:** `-->` solid, `-.->` dotted, `==>` thick, `--text-->` labeled

**Grouping:** `subgraph name ... end`

## CLI Usage

```bash
npm install -g @mermaid-js/mermaid-cli
mmdc -i diagram.mmd -o diagram.svg
mmdc -i input.mmd -o output.png -t dark -b transparent
```

## Configuration

````markdown
```mermaid
---
theme: dark
---
flowchart LR
    A --> B
```
````

**Themes:** default, dark, forest, neutral, base

## References

| Topic | File |
|-------|------|
| Flowcharts | `references/flowchart.md` |
| Sequence diagrams | `references/sequence.md` |
| Class & ER diagrams | `references/class-er.md` |
| State & Gantt | `references/state-gantt.md` |
| Architecture (C4, Block) | `references/architecture.md` |
| Data viz (Pie, XY, Sankey) | `references/data-viz.md` |

## Agent Integration

**Primary Agent:** bidding-owner

**Related Skills:** architecture-design, planning

## Best Practices

1. Use `TD` for hierarchical flows, `LR` for processes
2. Keep diagrams focused - split complex diagrams into multiple
3. Use subgraphs for logical grouping
