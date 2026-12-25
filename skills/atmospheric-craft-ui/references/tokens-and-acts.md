# Design Tokens & 5-Act Composition Reference

Distilled from `Allot`, `Tide`, `ClaudeFM`, and `ui-links` (`GithubAnant`).

## Typography Pairing

| Role | Font Family | Weights | Tracking / Line-Height | Usage |
|---|---|---|---|---|
| **Editorial Display** | `Newsreader` (Google Fonts) | `400`, `500` | `-0.045em` to `-0.055em`, `lh: 0.96–1.24` | Hero `h1`, section `h2`, scroll-lit statement, wordmark |
| **Directory Display** *(alt)* | `Cabinet Grotesk` (Fontshare) | `700`, `800` | `-0.025em`, `lh: 0.88–0.96` | Pure dark utility/directory headers |
| **Interface Body** | `Schibsted Grotesk` or `Satoshi` | `400`, `500`, `600` | `0`, `lh: 1.5–1.65` | Rows, descriptions, controls, OCR prose |
| **Technical Metadata** | `Geist Mono` | `400`, `500` | `tabular-nums`, `11.5px–13px` | Subject codes, bracketed counts `[ 86 ]`, page counts, file sizes, tables |

Never use `Inter`, `Roboto`, `Arial`, `Helvetica`, weight `900`, italic emphasis, or wide-tracked uppercase boilerplate labels.

## Atmospheric Color Bands (Allot × Tide)

```css
:root {
  /* Band 1: Luminous Sky Hero */
  --sky-base: #6e80df; /* pairs with painterly periwinkle-to-dawn hero-sky.jpg */

  /* Band 2: Deep Espresso Story */
  --espresso: #151111;
  --espresso-chip: #292120;

  /* Band 3: Pure Obsidian Gallery / Workbench */
  --obsidian: #08080a;
  --obsidian-card: #121216;
  --obsidian-card-hover: #18181e;
  --obsidian-stage: #1a1a20;
  --obsidian-line: rgba(255, 255, 255, 0.09);
  --obsidian-line-strong: rgba(255, 255, 255, 0.18);

  /* Band 4: Warm Cream Paper FAQ / Daylight Mode */
  --cream: #fff9ee;
  --cream-card: #f3ecdf;
  --cream-card-hover: #eae0ce;
  --cream-ink: #201515;
  --cream-muted: #5a4e48;
  --cream-line: rgba(32, 21, 21, 0.11);

  /* Band 5: Midnight Twilight Footer */
  --night-base: #0b1128;

  /* Ink & Surgical Accent */
  --ink-light: #ffffff;
  --ink-warm: #fff9ee;
  --ink-soft: rgba(255, 249, 238, 0.72);
  --ink-faint: rgba(255, 249, 238, 0.48);
  --accent: #ff5a1f;       /* Primary CTA & active indicator on dark */
  --accent-hover: #ff7542; /* Hover / inline link accent on dark */
  --accent-dark: #d9480f;  /* Accessible ink accent on warm cream */
}
```

## Framed Product Window Recipe

- Outer frame: `border-radius: 20px`, `background: #0e0e11`, `box-shadow: 0 0 0 1px rgba(255, 255, 255, 0.22), 0 42px 96px -24px rgba(0, 0, 0, 0.75)`.
- Titlebar: subtle `3` neutral `10px` dots (`rgba(255,255,255,0.16)`, NOT bright red/yellow/green cartoon dots), centered compact search bar (`/` keycap), right-aligned quiet utility controls (`#1b1b21` with `1px` hairline).
- Inner panels separated strictly by `1px` `rgba(255, 255, 255, 0.09)` hairlines.

## Motion & Easing

- Base curve: `cubic-bezier(0.22, 1, 0.36, 1)` (`220ms` color/hover feedback, `420ms` subtle lift/rotation).
- Animate only `transform` and `opacity`. Never `transition: all`, never `animate-pulse` on static items, never `hover:scale` above `1.02` or jumps over `6px`.
- Always include `@media (prefers-reduced-motion: reduce)` keeping final visible state (`opacity: 1`).
