# Bidding Owner Agent

AI agent for creating technical proposals for IT/Software projects.

## Quick Start

```bash
# 1. Create a new bid
/bid:new <project-name>

# 2. Add source documents to bids/<bid-folder>/source/

# 3. Analyze requirements
/project:analyze-rfp @<path-to-rfp>

# 4. Design architecture
/project:design-architecture

# 5. Select tech stack
/project:tech-stack

# 6. Generate estimates
/project:estimate

# 7. Create full proposal
/project:generate-proposal
```

## Bid Management

Manage multiple bids with organized folder structure.

### Commands

| Command | Purpose |
|---------|---------|
| `/bid:new <name>` | Create new bid folder (bid-YYYY-MM-DD-name) |
| `/bid:set [name]` | Set active bid for subsequent commands |
| `/bid:list` | List all bids with status |
| `/bid:status` | Show detailed status of active bid |

### Bid Structure

```
bids/
└── bid-2025-01-22-portal-platform/
    ├── README.md              # Bid overview and status
    ├── source/                # RFP, attachments, source docs
    ├── analysis/
    │   └── requirements.md    # Requirements analysis
    ├── architecture/
    │   └── design.md          # Architecture design
    ├── estimates/
    │   └── effort.md          # Effort estimation
    └── proposal/
        └── proposal.md        # Final proposal
```

### Active Bid Tracking

The active bid is stored in `.active-bid` file. All `/project:*` commands will output to the active bid folder.

## Subagent

Invoke the bidding-owner subagent directly:

```bash
@bidding-owner analyze this RFP and create a proposal
```

## Project Commands

| Command | Purpose |
|---------|---------|
| `/project:analyze-rfp` | Parse and categorize requirements |
| `/project:design-architecture` | Create system architecture with diagrams |
| `/project:tech-stack` | Recommend technology stack |
| `/project:estimate` | Calculate effort and timeline |
| `/project:generate-proposal` | Compile complete proposal |

## Workflow

```
New Bid → Requirements → Architecture → Tech Stack → Estimation → Proposal
   ↓           ↓             ↓              ↓            ↓            ↓
/bid:new  /analyze-rfp  /design-      /tech-stack  /estimate   /generate-
                        architecture                            proposal
```

## Directory Structure

```
.claude/
├── agents/
│   └── bidding-owner.md       # Subagent definition
├── commands/
│   ├── bid/
│   │   ├── new.md             # Create new bid
│   │   ├── set.md             # Set active bid
│   │   ├── list.md            # List all bids
│   │   └── status.md          # Show bid status
│   └── project/
│       ├── analyze-rfp.md
│       ├── design-architecture.md
│       ├── estimate.md
│       ├── generate-proposal.md
│       └── tech-stack.md
├── rules/
│   ├── architecture-rules.md
│   ├── estimation-rules.md
│   └── proposal-rules.md
└── skills/
    ├── architecture-design.md
    ├── diagram-generation.md
    ├── effort-estimation.md
    └── rfp-analysis.md

bids/                          # All bids stored here
├── bid-YYYY-MM-DD-name/
└── ...

.active-bid                    # Current active bid path
```

## Rules

- **Architecture**: Read `rules/architecture-rules.md` before designing
- **Estimation**: Follow `rules/estimation-rules.md` for accurate estimates
- **Proposal**: Apply `rules/proposal-rules.md` for professional output

## Skills

- **Architecture Design**: Patterns, cloud architectures, C4 diagrams
- **Diagram Generation**: Mermaid syntax and templates
- **Effort Estimation**: PERT, story points, reference tables
- **RFP Analysis**: Framework for requirement extraction

## Output Styles

- **Formal**: Enterprise clients, detailed documentation
- **Concise**: Startups, quick turnarounds

## Best Practices

Do:
- Always start with `/bid:new` to organize outputs
- Add source documents to `source/` folder
- Run `/project:analyze-rfp` first
- Use Mermaid for all diagrams
- Provide estimation ranges with buffer
- Document assumptions clearly

Don't:
- Skip requirements analysis
- Give single-point estimates
- Over-engineer for simple projects
- Use generic template content

## Example Usage

```bash
# Create new bid for a portal project
> /bid:new acme-portal

# Add RFP to source folder, then analyze
> /project:analyze-rfp @bids/bid-2025-01-22-acme-portal/source/rfp.pdf

# Design architecture
> /project:design-architecture

# Continue workflow
> /project:tech-stack
> /project:estimate 25
> /project:generate-proposal concise

# Check progress
> /bid:status

# Switch to another bid
> /bid:list
> /bid:set other-project
```
