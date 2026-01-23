# Skill Anatomy

## Directory Structure

```
.claude/skills/skill-name/
├── SKILL.md (required)
│   ├── YAML frontmatter (name, description, license, version)
│   └── Markdown instructions
└── Bundled Resources (optional)
    ├── scripts/      # Executable code (Python/Node)
    ├── references/   # Docs loaded on-demand
    └── assets/       # Output templates, images, fonts
```

## SKILL.md Requirements

- **File name:** `SKILL.md` (uppercase)
- **Size:** Under 100 lines - use references for details
- **Style:** Quick reference guide, not documentation

### Frontmatter

```yaml
---
name: skill-name          # lowercase-hyphenated
description: When to use  # <200 chars, specific triggers
license: MIT              # Optional
version: 1.0.0            # Optional
---
```

**Description quality:** Be specific about triggers, not generic. "Analyze RFP documents to extract requirements" not "Help with documents".

## Bundled Resources

### Scripts (`scripts/`)

- When: Deterministic, repeatedly rewritten code
- Format: Python or Node.js (not bash for Windows support)
- Must: Include tests, support `.env` hierarchy
- `.env` order: `process.env` > skill `.env` > skills `.env` > `.claude/.env`

### References (`references/`)

- When: Documentation Claude should reference while working
- Size: <100 lines each (progressive disclosure)
- Style: Practical instructions, not theory
- Include examples and grep patterns for large files

### Assets (`assets/`)

- When: Files used in output (templates, images, boilerplate)
- Examples: logos, HTML templates, fonts
- Not loaded into context, just copied/modified

## Progressive Disclosure

Three-level loading:
1. **Metadata** - Always in context (<200 chars)
2. **SKILL.md body** - When skill triggers (<100 lines)
3. **Resources** - As needed by Claude (unlimited for scripts)
