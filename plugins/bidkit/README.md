# Bidding Kit (`bidkit`)

A Claude Code plugin: a contract-driven workflow for IT/software **technical proposals** — from lead qualification through RFP/RFI analysis, architecture, estimation, and proposal generation.

## Install

From a marketplace (this repo hosts one at `.claude-plugin/marketplace.json`):

```bash
/plugin marketplace add <owner>/<repo>      # or a local path to this repo
/plugin install bidkit@bidkit-marketplace
```

Local development (no install):

```bash
claude --plugin-dir ./plugins/bidkit
```

After changes during development, run `/reload-plugins`.

## Commands

All commands are namespaced under the plugin: `/bidkit:<name>`.

### Bid management
| Command | Purpose |
|---------|---------|
| `/bidkit:new <name>` | Create a new bid folder |
| `/bidkit:set [name]` | Set the active bid |
| `/bidkit:list` | List all bids with status |
| `/bidkit:status` | Lifecycle dashboard for the active bid |
| `/bidkit:do "<text>"` | Route a free-text request to the right command |
| `/bidkit:next` | Recommend the next lifecycle step |

### RFP proposal lifecycle
`/bidkit:qualify` → `/bidkit:analyze-rfp` → `/bidkit:qa-session` → `/bidkit:generate-user-stories` → `/bidkit:design-architecture` → `/bidkit:tech-stack` → `/bidkit:estimate` → `/bidkit:generate-proposal` → `/bidkit:prepare-presentation` → `/bidkit:negotiate`

### RFI response (for ITO)
`/bidkit:initialize-company-knowledge-base` → `/bidkit:analyze-rfi-document` → `/bidkit:generate-rfi-response` → `/bidkit:review-rfi-response-quality`

## The engine

The lifecycle is **data-driven** by `core/contract.yaml` (artifact paths, per-command `requires`/`outputs`, lifecycle order). Commands read `core/contract-behavior.md` first and **stop with a fix-it message** if run out of order. Status is derived from artifact presence, not stored.

## Runtime layout (in the user's project)

The plugin writes deliverables to the user's working directory, not into the plugin:

```
.active-bid                       # pointer to the active bid
bids/bid-YYYY-MM-DD-<name>/       # all artifacts for a bid
company-profile/                  # shared KB for RFI responses
```

## Note on command names

These commands were previously the standalone `/bid:*`, `/project:*`, and `/rfi:*` commands. As a plugin they are namespaced and flattened to `/bidkit:*` (e.g. `/bid:new` → `/bidkit:new`, `/project:design-architecture` → `/bidkit:design-architecture`).
