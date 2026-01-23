# Flowchart Syntax

## Basic Structure

```mermaid
flowchart TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action 1]
    B -->|No| D[Action 2]
    C --> E[End]
    D --> E
```

## Directions

- `TD` / `TB` - Top to bottom
- `BT` - Bottom to top
- `LR` - Left to right
- `RL` - Right to left

## Node Shapes

| Syntax | Shape |
|--------|-------|
| `[text]` | Rectangle |
| `(text)` | Rounded rectangle |
| `([text])` | Stadium |
| `[[text]]` | Subroutine |
| `[(text)]` | Cylinder (database) |
| `((text))` | Circle |
| `{text}` | Diamond (decision) |
| `{{text}}` | Hexagon |
| `[/text/]` | Parallelogram |
| `[\text\]` | Alt parallelogram |
| `[/text\]` | Trapezoid |
| `[\text/]` | Alt trapezoid |

## Arrow Types

| Syntax | Description |
|--------|-------------|
| `-->` | Solid arrow |
| `---` | Solid line |
| `-.->` | Dotted arrow |
| `-.-` | Dotted line |
| `==>` | Thick arrow |
| `===` | Thick line |
| `--text-->` | Labeled arrow |
| `-->|text|` | Labeled arrow (alt) |

## Subgraphs

```mermaid
flowchart TB
    subgraph Frontend
        A[Web App]
        B[Mobile App]
    end
    subgraph Backend
        C[API Server]
        D[(Database)]
    end
    A --> C
    B --> C
    C --> D
```

## Styling

```mermaid
flowchart LR
    A[Start]:::green --> B[End]:::red
    classDef green fill:#9f6,stroke:#333
    classDef red fill:#f96,stroke:#333
```

## Links

```mermaid
flowchart LR
    A --> B & C --> D
```

Multi-target: `A --> B & C` (A connects to both B and C)

## Comments

Use `%%` for comments:
```
flowchart TD
    %% This is a comment
    A --> B
```
