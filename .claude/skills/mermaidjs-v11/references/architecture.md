# Architecture Diagram Syntax

## C4 Context Diagram

```mermaid
C4Context
    title System Context Diagram

    Person(customer, "Customer", "End user")
    Person(admin, "Admin", "Administrator")

    System(webapp, "Web Application", "Main system")

    System_Ext(payment, "Payment Gateway", "Processes payments")
    System_Ext(email, "Email Service", "Sends emails")

    Rel(customer, webapp, "Uses", "HTTPS")
    Rel(admin, webapp, "Manages", "HTTPS")
    Rel(webapp, payment, "Processes", "API")
    Rel(webapp, email, "Sends", "SMTP")
```

### C4 Elements

| Syntax | Use For |
|--------|---------|
| `Person(id, label, desc)` | Human users |
| `System(id, label, desc)` | Internal systems |
| `System_Ext(id, label, desc)` | External systems |
| `Container(id, label, tech, desc)` | Applications, DBs |
| `Component(id, label, tech, desc)` | Internal modules |

### C4 Relationships

`Rel(from, to, label, tech)` - Creates relationship

---

## Architecture Diagram (Beta)

```mermaid
architecture-beta
    group api(cloud)[API Layer]

    service gateway(internet)[Gateway] in api
    service auth(server)[Auth Service] in api
    service db(database)[Database]

    gateway:R --> L:auth
    auth:B --> T:db
```

### Service Icons

| Icon | Description |
|------|-------------|
| `cloud` | Cloud service |
| `database` | Database |
| `disk` | Storage |
| `internet` | External/Gateway |
| `server` | Server/Service |

### Positioning

- `L` Left, `R` Right, `T` Top, `B` Bottom
- `gateway:R --> L:auth` - Right of gateway to left of auth

---

## Block Diagram (Beta)

```mermaid
block-beta
    columns 3

    A["Frontend"]:3
    B["API Gateway"]
    C["Auth Service"]
    D["User Service"]
    E[("Database")]:3

    A --> B
    B --> C & D
    C --> E
    D --> E
```

### Block Shapes

- `["text"]` - Rectangle
- `("text")` - Rounded
- `(["text"])` - Stadium
- `(("text"))` - Circle
- `{"text"}` - Diamond
- `[("text")]` - Cylinder

### Column Span

`:3` spans 3 columns
