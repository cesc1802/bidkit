# Bidding Kit (`bidkit`)

A **Claude Code plugin** that runs the full lifecycle of an IT/software **technical proposal** —
from lead qualification through RFP/RFI analysis, architecture, estimation, and proposal
generation — as a contract-driven, prerequisite-enforced workflow.

This repository is a **plugin marketplace** that hosts one plugin: `bidkit` (in
[`plugins/bidkit/`](plugins/bidkit/)).

## Why bidkit

Pre-sales and bidding work is a chain of dependent deliverables: you can't write a credible
proposal without an estimate, you can't estimate without an architecture, you can't design
without requirements. bidkit encodes that chain as **data** and enforces it:

- **Fail-closed prerequisites** — run a step early and it stops with an actionable fix-it message
  instead of fabricating a low-quality artifact.
- **Derived status** — progress is read from which deliverables exist, never from a stale state file.
- **Single source of truth** — the whole lifecycle (paths, prerequisites, order) lives in one
  `contract.yaml`, so commands stay consistent.

## Install

Add this repo as a marketplace, then install the plugin:

```bash
/plugin marketplace add <owner>/<repo>     # or a local path to this repo
/plugin install bidkit@bidkit-marketplace
```

Or load it locally without installing (plugin development):

```bash
claude --plugin-dir ./plugins/bidkit
/reload-plugins                            # after edits during a session
```

## Quick Start

```bash
/bidkit:new acme-portal                    # 1. create a bid folder
# drop the RFP into bids/bid-YYYY-MM-DD-acme-portal/source/
/bidkit:qualify                            # 2. go / no-go scoring (optional)
/bidkit:analyze-rfp @<path-to-rfp>         # 3. extract & categorize requirements
/bidkit:design-architecture                # 4. system design + C4 diagrams
/bidkit:tech-stack                         # 5. recommended stack with rationale
/bidkit:estimate                           # 6. PERT effort, timeline, risks
/bidkit:generate-proposal                  # 7. compile the proposal

/bidkit:next                               # ask the engine what to do next, anytime
/bidkit:status                             # lifecycle dashboard for the active bid
```

Not sure which command you need? Describe it in plain language:

```bash
/bidkit:do "the client pushed back on price, help me prep"
```

## Commands

All commands are namespaced under the plugin: `/bidkit:<name>`.

### Bid management
| Command | Purpose |
|---------|---------|
| `/bidkit:new <name>` | Create a new bid folder (`bid-YYYY-MM-DD-<name>`) |
| `/bidkit:set [name]` | Set the active bid for subsequent commands |
| `/bidkit:list` | List all bids with status |
| `/bidkit:status` | Lifecycle dashboard for the active bid |
| `/bidkit:next` | Recommend the next lifecycle step |
| `/bidkit:do "<text>"` | Route a free-text request to the right command |

### RFP proposal lifecycle
`qualify` → `analyze-rfp` → `qa-session` → `generate-user-stories` → `design-architecture`
→ `tech-stack` → `estimate` → `generate-proposal` → `prepare-presentation` → `negotiate`

| Command | Produces |
|---------|----------|
| `/bidkit:qualify` | BANT+ go/no-go scoring *(optional)* |
| `/bidkit:analyze-rfp` | Requirements + glossary |
| `/bidkit:qa-session` | Clarification Q&A log *(optional)* |
| `/bidkit:generate-user-stories` | User stories with acceptance criteria *(optional)* |
| `/bidkit:design-architecture` | Architecture design + diagrams |
| `/bidkit:tech-stack` | Technology recommendation |
| `/bidkit:estimate` | Effort estimate + risk register |
| `/bidkit:generate-proposal` | Complete proposal document |
| `/bidkit:prepare-presentation` | Presentation & defense materials *(optional)* |
| `/bidkit:negotiate` | Negotiation strategy & support *(optional)* |

### RFI response (for IT outsourcing)
| Command | Purpose |
|---------|---------|
| `/bidkit:initialize-company-knowledge-base` | Build the shared `company-profile/` KB |
| `/bidkit:analyze-rfi-document` | Extract RFI questions, match to capabilities |
| `/bidkit:generate-rfi-response` | Draft professional RFI answers |
| `/bidkit:review-rfi-response-quality` | Quality/consistency review before submission |

## How it works

The lifecycle is **data** in [`plugins/bidkit/core/contract.yaml`](plugins/bidkit/core/contract.yaml):
artifact paths, each command's `requires`/`outputs`, and the canonical step order. Every command
reads [`core/contract-behavior.md`](plugins/bidkit/core/contract-behavior.md) first and:

- **stops** if its required inputs don't exist yet (and names the command that produces them),
- **asks before overwriting** an existing deliverable,
- derives **status** purely from which artifacts are present.

`/bidkit:status`, `/bidkit:next`, and `/bidkit:do` are read-only over that same contract — they
never mutate your deliverables.

## Where deliverables go

bidkit writes into your working directory, not into the plugin:

```
.active-bid                       # pointer to the active bid
bids/bid-YYYY-MM-DD-<name>/       # all artifacts for a bid
├── source/                       # the RFP/RFI and attachments you drop in
├── analysis/                     # qualification, requirements, glossary, Q&A, user stories
├── architecture/                 # design, tech-stack
├── estimates/                    # effort, risks
├── proposal/                     # the proposal
├── presentation/                 # presentation materials
└── negotiation/                  # negotiation support
company-profile/                  # shared knowledge base for RFI responses
```

`bids/` and `.active-bid` are runtime data and are gitignored — client deliverables never get committed.

## What's inside the plugin

- **Skills** — `rfp-analysis`, `architecture-design`, `effort-estimation`, `opportunity-qualification`,
  `client-presentation`, `negotiation-support`, `rfi-response`, `user-story-generation`
  (progressive disclosure: short `SKILL.md` + `references/`).
- **Rules** — domain playbooks for architecture, estimation, qualification, negotiation, and proposals.
- **Output styles** — `proposal-formal` (enterprise) and `proposal-concise` (startups / fast turnarounds).
- **Subagent** — `bidding-owner` for end-to-end proposal work.

## Repository structure

```
.claude-plugin/marketplace.json   # marketplace manifest
plugins/bidkit/                   # the plugin (see plugins/bidkit/README.md)
CLAUDE.md                         # guidance for working ON this repo
README.md                         # this file
```

For plugin internals and development conventions, see
[`plugins/bidkit/README.md`](plugins/bidkit/README.md) and [`CLAUDE.md`](CLAUDE.md).

## License

MIT
