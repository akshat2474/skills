---
name: atmospheric-craft-ui
description: >-
  Craft non-slop, atmospheric websites and web apps modeled on Allot, Tide,
  ClaudeFM, and ui-links (by GithubAnant): bespoke painterly/photographic hero
  scenes, tight editorial serif + geometric sans + tabular mono typography,
  framed real-product stages, real artifact previews, and calm multi-act color
  cadence. ONLY activate when explicitly invoked by the user (e.g.,
  "/atmospheric-craft-ui" or "use atmospheric-craft-ui"). Do not auto-trigger
  on unrelated tasks.
---

# Atmospheric Craft UI

Build deliberate, high-craft websites and web apps without AI-generated SaaS slop.

## 1. Choose the Right Architecture First (Product Showcase vs. Quiet Utility)

Before writing code, classify the product into one of two modes — never force a marketing hero onto a pure utility tool, and never turn a product showcase into a bare text list:

- **Mode A — 5-Act Atmospheric Showcase (for apps, developer tools, launches, portfolios):**
  1. **Act 1 (Sky / Atmospheric Hero + Real Framed Product Stage):** Bespoke painterly/photographic backdrop (`image-generator`) with open calm upper space for crisp `Newsreader` editorial display copy, one primary accent CTA + one translucent dark secondary CTA, and a **real interactive macOS-framed product window** rising over the lower horizon.
  2. **Act 2 (Deep Espresso Scroll-Lit Editorial Band `#151111`):** One tight-tracked `Newsreader` sentence (`clamp(30px, 3.8vw, 54px)`) whose words smoothly illuminate on scroll (respecting `prefers-reduced-motion`), using subtle `#292120` inline chips for product tokens.
  3. **Act 3 (Real Artifact Gallery on Obsidian `#0a0a0c`):** Matte `#121215` cards showcasing real physical/product artifacts (rendered thumbnails, screenshots, live previews) on a recessed `#1a1a1f` stage with quiet 2-line captions.
  4. **Act 4 (Warm Cream Paper FAQ Band `#fff9ee`):** Asymmetric `2fr / 3fr` split with `#201515` ink and borderless `#f3ecdf` (`18px` radius) native `<details>` accordions with rotating `+` indicators.
  5. **Act 5 (Midnight Twilight Footer):** Bespoke deep-navy horizon backdrop fading cleanly into `#0b1128` with crisp `#fff9ee` closing copy and a single hairline bottom bar.

- **Mode B — Atmospheric Utility / Directory (for archives, docs, dashboards, fast daily tools):**
  - Keep a **compact atmospheric header backdrop** fading cleanly into rich obsidian `#08080a` (real mood without marketing filler), an inline `/` search bar right at the top, and jump straight into a **2-column sticky-rail directory** (`200px` sticky rail + single-column clickable rows with crisp miniature real previews and a split-pane `<dialog>` workbench).
  - Omit scroll-lit manifestos, FAQ sections, and dramatic CTA footers when the user just needs speed.

Full color palettes, typography scales, spacing, and motion curves live in [references/tokens-and-acts.md](./references/tokens-and-acts.md).

## 2. Hard Anti-Slop Rules (Non-Negotiable)

Follow every budget in [references/anti-slop-gate.md](./references/anti-slop-gate.md):

1. **One accent moment, quiet chrome:** Never put 15–20 bright accent buttons on one screen. Use `#ff5a1f` (or the single chosen brand accent) on at most 1 primary CTA per viewport and subtle active underlines/links — never colored glow shadows (`rgba(255,90,31,0.65)`).
2. **Zero pill/badge soup:** Never stack 4+ status pills, year chips, and tag badges inside cards or list rows. Keep at most 1–2 quiet monospace metadata tokens per item.
3. **Zero emojis or decorative cartoon icons:** Do not decorate headings, tabs, or cards with emojis or generic icon tiles. Use clean typography, real rendered artifacts/thumbnails, and functional micro-glyphs (`↗`, `←`, `→`, `×`) only where they clarify an action.
4. **Real material over filler:** Show real product UI, real rendered document thumbnails, or bespoke generated atmospheric artwork (`image-generator`) — never glossy blobs, glowing orbs, or fake placeholder charts.
5. **Human copy only:** Never paste raw database/audit logs, hype words ("supercharge", "seamless", "AI-powered", "revolutionize"), exclamation marks, or greeting headlines into the interface.
6. **Modern web primitives:** Use native `<dialog>` (`showModal()`, `overscroll-behavior: contain` on `:modal` and `::backdrop`), native `<details>/<summary>`, accessible `role="tablist"` with border-drawn `aria-selected` underlines, `navigator.clipboard.writeText` with `role="status"` live feedback, and `@media (prefers-reduced-motion: reduce)`.

## 3. Mandatory Build & Visual Verification Workflow

1. **Generate bespoke visuals or real previews first:** If Mode A, generate clean, text-free `16:9` hero/footer atmospheric scenes (`image-generator`) with calm uncluttered upper sky for typography. Render real artifact thumbnails where applicable.
2. **Prototype & inspect before shipping:** Build cleanly, serve locally, and inspect screenshots at **desktop (`1440×900`)** and **mobile (`390×844`)** via the browser subagent.
3. **Run the automated anti-slop gate before finishing:** Confirm `0` console errors, `0` failed asset requests, `0` emojis, `0` horizontal overflow at `390px` and `1440px`, `<= 1` bright filled CTA per viewport, and clean readable contrast across every band.
