---
description: Route a free-text request to the right bidding command.
argument-hint: "<what you want to do>"
---

💡

## Mission

Natural-language dispatcher for the bidding lifecycle. Take a free-text request and
route it to exactly one command. This is a **router, not a worker** — it must not
read, write, or mutate any bid artifact itself.

## Required Reading

Read `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` and `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` before
routing (see "Natural-Language Routing" policy).

## Arguments

- `$ARGUMENTS` = free-text description of what the user wants to do.

## Workflow

1. **Validate input.** If `$ARGUMENTS` is empty, ask:
   "What would you like to do? Describe the task and I'll route it to the right
   command." Then stop — do not route or guess.

2. **Detect active bid (advisory).** Read `.active-bid`. If absent, note that no bid
   is active and suggest `/bidkit:new <name>`. This is advisory only — it does not
   block routing; the routed command enforces its own prerequisites.

3. **Route** the text to exactly one command using the **first** rule that matches:

   | If the text is about… | Route to |
   | --- | --- |
   | what next / continue / resume / "what should I do" | `/bidkit:next` |
   | status / progress / where are we / overview | `/bidkit:status` |
   | qualify / go-no-go / should we bid / worth pursuing | `/bidkit:qualify` |
   | analyze / requirements / read the RFP / extract scope | `/bidkit:analyze-rfp` |
   | questions / clarify / ambiguous / Q&A with customer | `/bidkit:qa-session` |
   | user stories / acceptance criteria / backlog | `/bidkit:generate-user-stories` |
   | architecture / system design / diagram / C4 | `/bidkit:design-architecture` |
   | tech stack / technology / framework choice | `/bidkit:tech-stack` |
   | estimate / effort / timeline / cost / sizing | `/bidkit:estimate` |
   | proposal / write it up / compile the document | `/bidkit:generate-proposal` |
   | presentation / pitch / slides / defense / demo | `/bidkit:prepare-presentation` |
   | negotiate / terms / pricing / close the deal | `/bidkit:negotiate` |

   First-match wins: evaluate rows top to bottom and stop at the first hit. If
   nothing matches, ask one focused clarifying question instead of guessing.

4. **Show the decision** before handing off:

   ```
   Bidding Routing
   Input:      {short excerpt of the request}
   Routing to: {command}
   Reason:     {one-line why}
   ```

5. **Hand off** to the chosen command and stop. The routed command applies its own
   prerequisite enforcement (Engine Preamble) — `/bidkit:do` does not.

## Success Criteria

- [ ] Empty input asks for a description instead of routing.
- [ ] Exactly one command chosen via first-match.
- [ ] Routing decision shown before handoff.
- [ ] No bid artifact read or mutated by this command.
