# Sequence Diagram Syntax

## Basic Structure

```mermaid
sequenceDiagram
    actor User
    participant Frontend
    participant API
    participant Database

    User->>Frontend: Click Login
    Frontend->>API: POST /auth/login
    API->>Database: Query user
    Database-->>API: User data
    API-->>Frontend: JWT Token
    Frontend-->>User: Redirect
```

## Participants

- `participant A` - Box participant
- `actor A` - Stick figure
- `participant A as Alias` - Named alias

## Arrow Types

| Syntax | Description |
|--------|-------------|
| `->` | Solid line |
| `-->` | Dotted line |
| `->>` | Solid with arrow |
| `-->>` | Dotted with arrow |
| `-x` | Solid with cross |
| `--x` | Dotted with cross |
| `-)` | Solid async (open arrow) |
| `--)` | Dotted async |

## Activation

```mermaid
sequenceDiagram
    User->>+API: Request
    API->>+DB: Query
    DB-->>-API: Result
    API-->>-User: Response
```

`+` activates, `-` deactivates lifeline

## Control Flow

**Loop:**
```mermaid
sequenceDiagram
    loop Every minute
        Client->>Server: Heartbeat
    end
```

**Alt/Else:**
```mermaid
sequenceDiagram
    alt Success
        A->>B: OK
    else Failure
        A->>B: Error
    end
```

**Opt (optional):**
```mermaid
sequenceDiagram
    opt If logged in
        Client->>Server: Get profile
    end
```

**Par (parallel):**
```mermaid
sequenceDiagram
    par Request A
        Client->>ServiceA: Call
    and Request B
        Client->>ServiceB: Call
    end
```

## Notes & Autonumber

- `Note left of A:` / `Note right of B:` / `Note over A,B:`
- `autonumber` - Auto-numbers messages
