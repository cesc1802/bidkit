# bidkit — Plugin Development Repo

This repository develops and hosts **bidkit**, a Claude Code plugin: a contract-driven
workflow for IT/software **technical proposals** (RFP/RFI lifecycle: qualify → analyze →
architect → estimate → propose → present → negotiate).

The shippable plugin lives in **`plugins/bidkit/`**. Treat that directory as the source of
truth. The repo root is the **marketplace** that hosts it.

## Repo Layout

```
.claude-plugin/marketplace.json   # marketplace manifest → lists the bidkit plugin
plugins/bidkit/                   # THE PLUGIN (edit here)
├── .claude-plugin/plugin.json    # plugin manifest (name, version, keywords)
├── core/
│   ├── contract.yaml             # ENGINE DATA: paths, requires/outputs, lifecycle order
│   └── contract-behavior.md      # ENGINE POLICY: fail-closed, overwrite, status, routing
├── commands/                     # /bidkit:* commands (flat namespace)
├── skills/<skill>/SKILL.md       # progressive-disclosure skills + references/
├── agents/bidding-owner.md       # subagent
├── rules/                        # domain rules (architecture, estimation, etc.)
├── output-styles/                # proposal-formal, proposal-concise
├── workflows/                    # human-readable lifecycle docs
├── scripts/export-proposal.sh
└── README.md                     # plugin user guide
bids/                             # runtime deliverables (gitignored, never commit)
.active-bid                       # runtime pointer to active bid (gitignored)
```

## The Engine (read before touching command behavior)

The lifecycle is **data, not prose**. One source of truth: `plugins/bidkit/core/contract.yaml`.

- `paths:` — artifact keys → paths **relative to the active bid root** (`bids/<bid>/`).
- `commands.<name>.requires/outputs` — prerequisite artifacts and produced artifacts.
- `next_step_order:` — canonical lifecycle order for `/bidkit:next` and `/bidkit:status`.
- `routing:` — change-type → re-entry command when an upstream artifact changes.

`core/contract-behavior.md` is the **behavior** every command follows. Key invariants:

- **Fail-closed prerequisites**: a command run before its `requires` exist must stop with
  `Cannot run <command> yet. Missing <path>. Run <producing-command> first.` — never
  fabricate a partial artifact.
- **Overwrite gate**: before mutating an existing output, print the exact path and ask.
- **Status is derived** from artifact presence, never stored. No `todo/doing/done` labels —
  use the `lifecycle_status` vocabulary (`recommended/in-progress/completed/skipped/not-needed`).
- **Inspection commands never mutate**: `status`, `next`, and the `do` NL router are read-only.
- Reference paths inside the plugin with `${CLAUDE_PLUGIN_ROOT}` (e.g. `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml`).

Required read order on any contract-driven command: `core/contract.yaml` → `core/contract-behavior.md`
→ the target command file.

## Commands (`/bidkit:*`)

Commands are flat in `plugins/bidkit/commands/` and invoked as `/bidkit:<name>`.

**Bid management:** `new` · `set` · `list` · `status` · `do "<text>"` (NL router) · `next`

**RFP proposal lifecycle:**
`qualify` → `analyze-rfp` → `qa-session` → `generate-user-stories` → `design-architecture`
→ `tech-stack` → `estimate` → `generate-proposal` → `prepare-presentation` → `negotiate`

**RFI response (for ITO):**
`initialize-company-knowledge-base` → `analyze-rfi-document` → `generate-rfi-response`
→ `review-rfi-response-quality`

## Runtime Layout (in the user's project, not the plugin)

The plugin writes deliverables to the user's working directory:

```
.active-bid                       # pointer to the active bid
bids/bid-YYYY-MM-DD-<name>/       # all artifacts for a bid (analysis/, architecture/,
                                  #   estimates/, proposal/, presentation/, negotiation/)
company-profile/                  # shared knowledge base for RFI responses
```

## Local Development

```bash
claude --plugin-dir ./plugins/bidkit   # load the plugin without installing
/reload-plugins                        # after edits during a session
```

Install path (for users): add this repo as a marketplace, then install — see `README.md`.

## Editing Conventions

- **Behavior change → edit `core/contract.yaml`**, not prose scattered across commands. Add a
  command by adding its `commands.<name>` block (with `requires`/`outputs`/`mutable`/`optional`)
  and an entry in `next_step_order`.
- **Never hardcode artifact paths** in a command; resolve them through `paths.<key>`.
- **Never infer** the active bid, a producing command, or freshness from mtime / closest
  filename — exact matching only (per `contract-behavior.md`).
- Keep a command file thin: it enforces prerequisites via the engine, then does its own work.
- Skills use progressive disclosure: `SKILL.md` stays short and links into `references/`.
- Bump `plugins/bidkit/.claude-plugin/plugin.json` `version` and the marketplace entry together.
- Domain rules (scoring, estimation multipliers, negotiation tactics) live in `rules/` — read
  the relevant rule file before producing that artifact.

## Don't

- Don't commit `bids/`, `.active-bid`, or any client deliverable — they are gitignored runtime data.
- Don't add parallel status vocabularies or duplicate the lifecycle outside `contract.yaml`.
- Don't let a command produce a downstream artifact by guessing an unmet upstream decision —
  stop and route back to the owning command.
