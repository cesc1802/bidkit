# Engine — Contract Behavior

Shared, kit-agnostic policy for the contract-driven engine. The lifecycle of any
kit using this engine is **data** in `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml`; this file is the
**behavior** every command follows. Policy here refers to "the active project",
"artifacts", and "commands" generically — kit-specific nouns (the pointer file
name, command names, artifact paths) live only in `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` and the
command files, never in this policy prose.

- `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` is canonical for paths, prerequisites, command metadata,
  step order, and defaults.
- This file is canonical for behavior every command must follow.
- If this file and `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` disagree on a literal value (a path, a
  command's `requires`), trust `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` for the value and this file
  for the policy intent.

## Required Read Order

On any contract-driven command:

1. Read `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` for paths, command metadata, and step order.
2. Read this file for shared policy.
3. Read the target command file and execute its workflow.

## Resolution

- Resolve the active project root from the kit's pointer file
  (`defaults.project_pointer`). Its contents are the path to the active project
  root; artifact paths in `contract.yaml` are relative to it.
- If the pointer file is absent or empty, stop and tell the user to create or
  select a project first, naming `defaults.create_command` and
  `defaults.select_command`.
- Use exact artifact matching only. Never infer the active project, a producing
  command, or artifact freshness from modification time (mtime) or closest-looking
  filenames.
- If the active project cannot be resolved unambiguously, stop and ask.

## Prerequisite Behavior

This is the core fail-closed guarantee: a command run before its inputs exist must
**stop with an actionable message**, never silently produce a low-quality artifact
from missing inputs.

On any `<command>`:

1. Resolve the active project root (see Resolution). If it cannot be resolved,
   print the create/select instruction and stop.
2. Read `commands.<command>.requires` from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml`.
3. For each required key, resolve `paths.<key>` under the active project root and
   check whether the file (or directory, for `*_root` keys) exists.
4. If any required artifact is missing, for each missing key print:

   ```
   Cannot run <command> yet. Missing <paths.key>.
   Run <producing-command> first.
   ```

   where `<producing-command>` is the command whose `outputs` include that key.
   Then **stop** — do not produce a partial artifact.
5. If all required artifacts exist, proceed to the command's own workflow.
6. Before writing an output that already exists, apply the Overwrite gate below.

**Producing-command lookup.** Each artifact key is produced by exactly one command
(its `outputs`). If a key were ever producible by more than one command, the
canonical producer is the one listed **earliest** in `next_step_order`.

## Overwrite Behavior

Before mutating an output path that already exists (for a command with
`mutable: true`):

1. Check whether the target output path already exists.
2. If it exists, print the exact path and ask whether to overwrite.
3. If overwrite is not explicitly approved, stop without mutating.

## Lifecycle Status Mapping

Use one status vocabulary across commands, dashboards, and recommendations,
defined in `contract.yaml` `lifecycle_status`:

- `recommended` — prerequisites met, outputs not yet produced; this is the next action.
- `in-progress` — some but not all of the command's outputs exist.
- `completed` — all of the command's outputs exist.
- `skipped` — an applicable step the user chose to bypass.
- `not-needed` — an `optional` step with no output and no opt-in.

Do not introduce parallel labels such as `todo`, `doing`, or `done`.

Status is **derived from artifact presence**, not stored in a state file:

- all `outputs` exist → `completed`
- some `outputs` exist → `in-progress`
- no `outputs`, `requires` satisfied → `recommended`
- no `outputs`, `requires` unmet → blocked (name the missing upstream step)
- `optional` command, no output, no opt-in → `not-needed`

## Next-Step Recommendation

Derive the next step deterministically from `next_step_order` plus artifact
presence (no broad content reads):

1. Walk `next_step_order` in order.
2. Skip commands whose status is `completed`, `skipped`, or `not-needed`.
3. The first command whose `requires` are satisfied and whose outputs are missing
   is the recommended next action. Report the exact command and a one-line reason.
4. If the first incomplete command's `requires` are unmet, report it as blocked and
   name the upstream command that produces the missing input.

## Natural-Language Routing

A natural-language dispatcher maps free text to exactly one command using a
first-match rule table and shows its decision before handing off.

- The dispatcher is a router, not a worker: it must **not** mutate artifacts.
- Prerequisite enforcement still applies at the command it routes to.

## Fail-Closed

When a required fact is missing or material uncertainty exists, stop and ask, or
mark the gap as an assumption / open question — do not fabricate it as settled.

- If producing a downstream artifact would require guessing an upstream decision,
  stop and route back to the owning command instead of guessing.
- Inspection commands (`status`, `next`, the NL dispatcher) never mutate artifacts.
