# Skill Creation Process

## Step 1: Understand with Examples

Ask questions to understand concrete usage:
- "What functionality should this skill support?"
- "Can you give examples of how this would be used?"
- "What would a user say that should trigger this skill?"

Skip if usage patterns already clear. Conclude when functionality scope is defined.

## Step 2: Plan Reusable Contents

For each example, analyze:
1. How to execute from scratch
2. What scripts/references/assets would help

**Script candidates:** Same code rewritten repeatedly (PDF rotation, API calls)
**Reference candidates:** Schemas, API docs, domain knowledge
**Asset candidates:** Templates, boilerplate, images

## Step 3: Initialize Skill

```bash
scripts/init_skill.py <skill-name> --path <output-directory>
```

Creates:
- SKILL.md template with frontmatter
- Example `scripts/`, `references/`, `assets/` directories

Skip if skill already exists.

## Step 4: Edit Skill

### Start with Resources

Implement identified scripts, references, assets first. May require user input (brand assets, schemas, etc.).

Delete unused example directories.

### Update SKILL.md

Answer:
1. What is the purpose? (few sentences)
2. When should it be used?
3. How should Claude use it? (reference all resources)

**Writing style:** Imperative/infinitive form. "To accomplish X, do Y" not "You should do X".

## Step 5: Package

```bash
scripts/package_skill.py <path/to/skill-folder> [output-dir]
```

Validates then packages:
- YAML frontmatter format
- Description <200 chars
- Directory structure
- Resource references

Fix errors and re-run if validation fails.

## Step 6: Iterate

1. Use skill on real tasks
2. Notice struggles/inefficiencies
3. Update SKILL.md or resources
4. Test again
