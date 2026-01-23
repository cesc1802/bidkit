# Slide System

Brand-compliant presentations using design tokens + Chart.js + contextual decision system.

## Source of Truth

| File | Purpose |
|------|---------|
| `docs/brand-guidelines.md` | Brand identity, voice, colors |
| `assets/design-tokens.json` | Token definitions (primitive→semantic→component) |
| `assets/design-tokens.css` | CSS variables (import in slides) |
| `assets/css/slide-animations.css` | CSS animation library |

## Slide Search (BM25)

```bash
# Basic search (auto-detect domain)
python scripts/search-slides.py "investor pitch"

# Domain-specific search
python scripts/search-slides.py "problem agitation" -d copy

# Contextual search (Premium System)
python scripts/search-slides.py "problem slide" --context --position 2 --total 9
```

## Decision System CSVs

| File | Purpose |
|------|---------|
| `data/slide-strategies.csv` | 15 deck structures + emotion arcs |
| `data/slide-layouts.csv` | 25 layouts + component variants |
| `data/slide-layout-logic.csv` | Goal → Layout + break_pattern flag |
| `data/slide-typography.csv` | Content type → Typography scale |
| `data/slide-color-logic.csv` | Emotion → Color treatment |
| `data/slide-backgrounds.csv` | Slide type → Image category |
| `data/slide-copy.csv` | 25 copywriting formulas (PAS, AIDA, FAB) |
| `data/slide-charts.csv` | 25 chart types with Chart.js config |

## Contextual Decision Flow

```
1. Parse goal/context → 2. Search strategies.csv
       ↓
3. For each slide: query layout-logic, typography, color, backgrounds
       ↓
4. Generate HTML with design tokens → 5. Validate
```

## Pattern Breaking (Duarte Sparkline)

Premium decks alternate emotions: "What Is" (frustration) ↔ "What Could Be" (hope)

System calculates pattern breaks at 1/3 and 2/3 positions.

## Slide Requirements

**ALL slides MUST:**
1. Import `assets/design-tokens.css`
2. Use CSS variables: `var(--color-primary)`, `var(--slide-bg)`
3. Use Chart.js for charts (NOT CSS-only bars)
4. Include navigation (keyboard, click, progress bar)
5. Center align content

## Chart.js Integration

```html
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
<canvas id="chart"></canvas>
<script>
new Chart(document.getElementById('chart'), {
    type: 'line',
    data: { labels: ['Q1','Q2','Q3'], datasets: [{data: [5,12,28]}] }
});
</script>
```

## Token Compliance

```css
/* CORRECT */
background: var(--slide-bg);
color: var(--color-primary);

/* WRONG - hardcoded */
background: #0D0D0D;
color: #FF6B6B;
```

## Reference Implementation

Working example: `assets/designs/slides/claudekit-pitch-251223.html`

## Command

```bash
/slides:create "10-slide investor pitch for ClaudeKit Marketing"
```
