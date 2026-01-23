# State & Gantt Diagram Syntax

## State Diagram

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Pending: Submit
    Pending --> Approved: Approve
    Pending --> Rejected: Reject
    Rejected --> Draft: Revise
    Approved --> [*]
```

### Special States

- `[*]` - Start/end state
- `state "Description" as s1` - Named state

### Composite States

```mermaid
stateDiagram-v2
    state Processing {
        [*] --> Validating
        Validating --> Saving
        Saving --> [*]
    }
    Idle --> Processing: Start
    Processing --> Complete: Done
```

### Choice (Conditional)

```mermaid
stateDiagram-v2
    state check <<choice>>
    Start --> check
    check --> Valid: if valid
    check --> Invalid: if invalid
```

### Fork/Join (Parallel)

```mermaid
stateDiagram-v2
    state fork <<fork>>
    state join <<join>>
    A --> fork
    fork --> B
    fork --> C
    B --> join
    C --> join
    join --> D
```

---

## Gantt Chart

```mermaid
gantt
    title Project Timeline
    dateFormat YYYY-MM-DD

    section Discovery
    Requirements     :done, req, 2024-01-01, 1w
    Architecture     :active, arch, after req, 2w

    section Development
    Sprint 1         :s1, after arch, 2w
    Sprint 2         :s2, after s1, 2w
    Sprint 3         :s3, after s2, 2w

    section Testing
    QA Testing       :qa, after s3, 2w

    section Release
    Production       :milestone, after qa, 0d
```

### Task Status

| Keyword | Meaning |
|---------|---------|
| `done` | Completed |
| `active` | In progress |
| `crit` | Critical path |
| `milestone` | Milestone marker |

### Duration & Other

- Durations: `1d`, `1w`, `2024-01-01, 5d`, `after taskId, 3d`
- `section Name` groups tasks, `excludes weekends` skips weekends
