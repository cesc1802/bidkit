# Class & ER Diagram Syntax

## Class Diagram

```mermaid
classDiagram
    class User {
        +String id
        +String email
        -String password
        +login()
        +logout()
    }

    class Order {
        +String id
        +Date createdAt
        +List~Item~ items
        +calculateTotal() float
    }

    User "1" --> "*" Order : places
```

### Visibility

| Symbol | Meaning |
|--------|---------|
| `+` | Public |
| `-` | Private |
| `#` | Protected |
| `~` | Package/Internal |

### Relationships

| Syntax | Type |
|--------|------|
| `<\|--` | Inheritance |
| `*--` | Composition |
| `o--` | Aggregation |
| `-->` | Association |
| `..>` | Dependency |
| `..\|>` | Realization |

### Cardinality

- `"1"` - Exactly one
- `"*"` - Many
- `"0..1"` - Zero or one
- `"1..*"` - One or more

---

## ER Diagram

```mermaid
erDiagram
    USER ||--o{ ORDER : places
    ORDER ||--|{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : "ordered in"

    USER {
        uuid id PK
        string email UK
        string name
        datetime created_at
    }

    ORDER {
        uuid id PK
        uuid user_id FK
        decimal total
        string status
    }
```

### Cardinality Notation

| Syntax | Meaning |
|--------|---------|
| `\|\|` | Exactly one |
| `\|o` | Zero or one |
| `}\|` | One or more |
| `}o` | Zero or more |

### Relationship Patterns

- `||--||` One to one
- `||--o{` One to many
- `o{--o{` Many to many

### Keys & Types

- `PK` primary, `FK` foreign, `UK` unique
- Types: `string`, `int`, `uuid`, `decimal`, `datetime`, `boolean`
