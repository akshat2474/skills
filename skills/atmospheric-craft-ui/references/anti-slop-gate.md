# Anti-Slop Visual & DOM Verification Gate

Run this checklist in a live browser (`1440×900` desktop and `390×844` mobile) before considering any UI finished.

## Automated Checks
- [ ] **Console errors:** `0`
- [ ] **Failed network requests:** `0` (all images, fonts, JSON data, and assets HTTP `200`)
- [ ] **Emojis in UI chrome:** `0`
- [ ] **Decorative SVG icons on headings/cards:** `0`
- [ ] **Bright filled CTA buttons visible per viewport:** `<= 1` (never a wall of 10+ colored pills)
- [ ] **Metadata pills/chips per card or row:** `<= 2` quiet mono tokens (zero pill soup)
- [ ] **Colored button glows / neon shadows:** `0` (shadows are strictly neutral dark)
- [ ] **Horizontal overflow:** `document.documentElement.scrollWidth <= window.innerWidth` at both `1440px` and `390px` (remember `min-width: 0` on flex/grid children containing URLs or code)

## Visual & Taste Redline
- [ ] **Focal moment check:** Does the first screen have one real, unmistakable craft moment (bespoke atmospheric scene, real interactive product window, or crisp rendered artifact preview) instead of generic cards or bare grey text?
- [ ] **Mode-fit check:** If it's a utility/archive tool, did we strip marketing fluff (fake testimonials, multi-section manifestos, bloated FAQs) so the user reaches their data immediately?
- [ ] **Copy check:** Zero exclamation marks, zero hype words, zero raw database/audit log paragraphs pasted into the UI, singular/plural agreement (`1 paper` vs `2 papers`).
- [ ] **Interaction polish:** Native `<dialog>` closes cleanly on `Esc` and backdrop press-and-release; copy buttons announce status inline without overlapping text or disabling focus; search inputs hide duplicate native browser cancel icons (`::-webkit-search-cancel-button`).
