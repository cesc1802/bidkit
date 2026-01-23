# Data Visualization Diagrams

## Pie Chart

```mermaid
pie showData
    title Effort Distribution
    "Development" : 60
    "Testing" : 20
    "Design" : 10
    "DevOps" : 10
```

`showData` displays percentages

---

## XY Chart (Beta)

```mermaid
xychart-beta
    title "Monthly Sales"
    x-axis [Jan, Feb, Mar, Apr, May]
    y-axis "Revenue ($K)" 0 --> 100
    bar [30, 45, 60, 55, 70]
    line [25, 40, 55, 50, 65]
```

### Chart Types

- `bar [values]` - Bar chart
- `line [values]` - Line chart

---

## Sankey Diagram (Beta)

```mermaid
sankey-beta
    Source,Target,Value
    Budget,Development,500
    Budget,Marketing,300
    Development,Frontend,200
    Development,Backend,300
```

CSV format: Source, Target, Value

---

## Quadrant Chart

```mermaid
quadrantChart
    title Tech Evaluation
    x-axis Low Effort --> High Effort
    y-axis Low Value --> High Value
    quadrant-1 Quick Wins
    quadrant-2 Major Projects
    quadrant-3 Fill Ins
    quadrant-4 Thankless Tasks
    React: [0.2, 0.8]
    Angular: [0.7, 0.6]
    Vue: [0.3, 0.7]
```

Coordinates: `[x, y]` from 0 to 1

## Timeline

`timeline` with `Year : Event1 : Event2`

## User Journey

`journey` with `Task: score: Actor` (scores 1-5)

## Mindmap

`mindmap` with indented `root((Central))` and branches
