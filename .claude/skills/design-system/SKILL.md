---
name: design-system
description: Token architecture, component specifications, and slide generation. Three-layer tokens (primitive→semantic→component), CSS variables, spacing/typography scales, component specs, strategic slide creation. Use for design tokens, systematic design, brand-compliant presentations.
license: MIT
---

# Design System

Token architecture, component specifications, systematic design, slide generation.

## When to Use

- Design token creation (primitive/semantic/component)
- Component state definitions and specs
- CSS variable systems and Tailwind themes
- Spacing/typography scales
- Slide/presentation generation

## Quick Reference

### Three-Layer Token Structure

```
Primitive (raw values) → Semantic (purpose) → Component (specific)
```

```css
--color-blue-600: #2563EB;        /* Primitive */
--color-primary: var(--color-blue-600);  /* Semantic */
--button-bg: var(--color-primary);       /* Component */
```

### Component Spec Pattern

| Property | Default | Hover | Active | Disabled |
|----------|---------|-------|--------|----------|
| Background | primary | primary-dark | primary-darker | muted |
| Text | white | white | white | muted-fg |

## Core Workflow

1. **Define Primitives** - Raw color/spacing/typography values
2. **Create Semantics** - Map primitives to purposes (primary, background, etc.)
3. **Build Components** - Component-specific token overrides
4. **Generate CSS** - `node scripts/generate-tokens.cjs --config tokens.json`
5. **Validate** - `node scripts/validate-tokens.cjs --dir src/`

## References

| Topic | File |
|-------|------|
| Token Architecture | `references/token-architecture.md` |
| Primitive Tokens | `references/primitive-tokens.md` |
| Semantic Tokens | `references/semantic-tokens.md` |
| Component Tokens | `references/component-tokens.md` |
| Component Specs | `references/component-specs.md` |
| States & Variants | `references/states-and-variants.md` |
| Tailwind Integration | `references/tailwind-integration.md` |
| Slide System | `references/slide-system.md` |

## Scripts

| Script | Purpose |
|--------|---------|
| `generate-tokens.cjs` | Generate CSS from JSON token config |
| `validate-tokens.cjs` | Check for hardcoded values in code |
| `search-slides.py` | BM25 search + contextual recommendations |
| `slide-token-validator.py` | Validate slide HTML for token compliance |

## Templates

| Template | Purpose |
|----------|---------|
| `design-tokens-starter.json` | Starter JSON with three-layer structure |

## Agent Integration

**Primary Agent:** ui-ux-designer, frontend-developer

**Related Skills:** brand-guidelines, ui-styling

## Best Practices

1. Never use raw hex in components - always reference tokens
2. Semantic layer enables theme switching (light/dark)
3. Slides must import design-tokens.css and use var() exclusively
