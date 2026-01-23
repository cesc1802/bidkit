---
name: skill-creator
description: Create or update Claude skills with specialized knowledge and workflows. Use for new skills, skill references, skill scripts, optimizing existing skills, extending Claude's capabilities.
license: MIT
---

# Skill Creator

Create effective Claude Code skills - modular packages that extend Claude's capabilities.

## When to Use

- Creating new skills for specialized tasks
- Adding references or scripts to existing skills
- Optimizing skill structure and content
- Understanding skill best practices

## Quick Reference

**Skills are:** Practical instructions for Claude to use tools/APIs, NOT documentation.

**Key constraints:**
- SKILL.md: <100 lines (index + quick reference)
- References: <100 lines each (progressive disclosure)
- Description: <200 chars (specific triggers)

**Writing style:** Imperative form ("To accomplish X, do Y")

## Core Workflow

1. **Understand** - Gather concrete usage examples
2. **Plan** - Identify scripts/references/assets needed
3. **Initialize** - `scripts/init_skill.py <name> --path <dir>`
4. **Edit** - Implement resources, update SKILL.md
5. **Package** - `scripts/package_skill.py <path>`
6. **Iterate** - Test and refine

## References

| Topic | File |
|-------|------|
| Skill Anatomy | `references/skill-anatomy.md` |
| Creation Process | `references/creation-process.md` |

## Scripts

| Script | Purpose |
|--------|---------|
| `init_skill.py` | Create new skill from template |
| `package_skill.py` | Validate and package for distribution |
| `quick_validate.py` | Fast validation check |

## Skill Structure

```
.claude/skills/skill-name/
├── SKILL.md          # Entry point (<100 lines)
├── references/       # Docs loaded on-demand
├── scripts/          # Executable code
└── assets/           # Output templates
```

## Progressive Disclosure

| Level | Loaded | Size |
|-------|--------|------|
| Metadata | Always | <200 chars |
| SKILL.md body | On trigger | <100 lines |
| Resources | On demand | Unlimited* |

*Scripts can execute without loading into context.

## Agent Integration

**Primary Agent:** None (meta-skill)

**Related Skills:** kit-builder

## Best Practices

1. Combine related topics (cloudflare-r2 + cloudflare-workers → devops)
2. Scripts must respect `.env` hierarchy and include tests
3. References: practical patterns with examples, not theory
