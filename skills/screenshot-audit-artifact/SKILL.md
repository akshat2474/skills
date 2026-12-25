---
name: screenshot-audit-artifact
disable-model-invocation: true
description: >-
  Run a visual UI audit of a web or Tauri/Electron app and build a filterable
  HTML evidence page with red-boxed 2x screenshot crops, numbered whole screens,
  click-to-zoom viewer, and fix tracking. ONLY activate when explicitly invoked
  by the user (e.g., "/screenshot-audit-artifact" or "use
  screenshot-audit-artifact"). Never auto-trigger on general UI review,
  screenshot, or debugging requests.
---

# Screenshot audit artifact

Turns "audit the whole UI" into one page someone can triage from: worst-first cards, each with a
crop that shows exactly where the problem is, and filters by severity, kind, surface, screen,
source and status. Same page is republished as fixes land.

Pipeline: **capture → audit → crop → build → publish → track.**

```
<workdir>/
  screens.json          what to capture
  shots/                <name>.png (viewport) + <name>__full.png (full page, 2x)
  lint.json             mechanical hints from capture
  findings.json         auditor output (merged)
  config.json           title, intro, surfaces, categories
  findings.final.json   numbered + has_crop (from crops.py)
  status.json           fix tracking, optional
  site/index.html       the page
  site/img/i-<id>.jpg   red-boxed crop per finding
  site/img/s-<name>.jpg whole screen with numbered boxes
```

Use the session scratchpad as `<workdir>`, never the repo.

## Setup (one-time)

Run `./setup.sh` inside this skill directory to create an isolated `.venv` (Pillow) and install
`playwright-core` locally (uses your existing Chrome installation via `channel: "chrome"`, or set
`CHROME_EXECUTABLE`):

```bash
bash <skill-dir>/setup.sh
```

## 1. Capture

Render the app in a real browser at **deviceScaleFactor 2** with realistic data.

- Web app: point at the dev server.
- Desktop shell (Tauri/Electron): serve the frontend alone and stub the native bridge with a
  page init script (`ctx.addInitScript`) that fakes `window.__TAURI_INTERNALS__.invoke` /
  IPC with **mock data that looks real** — long names, many rows, empty and error variants. Mock
  data is the difference between a useful audit and one full of empty states.
- List every surface in `screens.json` (main pages, every settings pane, dialogs, overlays,
  empty/loading/error/locked states, light and dark if both ship). Then:

```bash
node <skill-dir>/scripts/capture.mjs <workdir> <workdir>/screens.json dark
```

The full-page shot unrolls inner scrollers so nothing below the fold is missed. Look at a few
shots yourself before auditing: a blank or half-loaded shot wastes every auditor after it.

Reference apps the user admires ("make it feel like X"): screenshot them too (computer-use or
their site) into `site/img/inspo-*.jpg` for an inspiration section.

## 2. Audit

Fan out auditor subagents, one per surface group (~8–15 screens each), in parallel. Give each:
the shot paths, `lint.json` entries for its screens, the relevant source dirs, the bar (reference
apps, design rules, brand rules) and this output contract — a JSON array, nothing else:

```json
{"image": "settings-General", "title": "Settings column hugs the left, dead band on the right",
 "severity": "high", "category": "spacing-alignment", "surface": "Settings",
 "what": "One or two sentences: what is wrong and why it matters, with numbers (px, chars).",
 "fix": "The concrete change.",
 "box": [17, 14, 70, 82],
 "file": "src/styles/settings.css:219",
 "source": "visual"}
```

- `box` = `[x, y, w, h]` in **percent of the `__full.png`** of `image`. Auditors must open the
  image and place it on the exact element; a box on the wrong element is worse than none.
- `source`: `"visual"` (seen in a shot, needs `box`) or `"code"` (found by reading source, no
  box; card shows the file instead of a crop).
- `severity`: `high` (broken, misleading, blocks a task) · `med` (clearly off) · `low` (polish).
- `category`: a fixed set you choose up front, e.g. copy, ux, spacing-alignment, typography,
  consistency, color-accent, gray-fill, outline-border, native-control, truncation-overflow,
  motion, empty-broken, other.
- Ask for **verified** findings only: auditors re-check each claim against the code and say so.
  Drop anything that does not survive.

Merge all arrays into `findings.json`, dedupe (same element + same problem), and spot-check a
sample of boxes by eye.

## 3. Crop

```bash
<skill-dir>/.venv/bin/python3 <skill-dir>/scripts/crops.py <workdir>
```

Sorts worst-first, assigns ids, writes `i-<id>.jpg` (≥800px-wide context, 4px rounded red box)
and `s-<screen>.jpg` (all boxes numbered). Open a handful of crops: if a box is off, fix the
finding's `box` and rerun.

## 4. Build

Write `config.json`:

```json
{"title": "UI audit round 2", "kicker": "main · 4e698ab · 22 Oct 2026",
 "intro": "Every surface rendered with mock data at 2x. Screenshot findings have a red-boxed crop; code findings show their file. Click a crop for the whole screen.",
 "surfaces": ["Dashboard", "Settings", "Overlays"],
 "categories": {"copy": "Over-explaining copy", "ux": "UX flow", "spacing-alignment": "Spacing / alignment"},
 "inspo_html": ""}
```

`categories` keys must match the finding `category` values; `surfaces` sets chip order.
`inspo_html` is optional raw HTML for a reference section (figures of `img/inspo-*.jpg` with
captions and a short takeaway list).

```bash
<skill-dir>/.venv/bin/python3 <skill-dir>/scripts/build.py <workdir>
```

The page (`assets/template.html`): summary stats, severity/kind/surface chips with live counts,
screen + source + status selects, text and `#id` search, card grid, whole screens, a zoom/pan
dialog (pinch, ⌘-scroll, drag, double-click), light and dark themes, filters remembered per
viewer in localStorage.

## 5. Deliver / Preview

Keep `<workdir>` in the conversation scratch directory (never inside the target repo) so images
and `status.json` persist across fix rounds.

- Provide a clickable `file://` link to `<workdir>/site/index.html` (all image links in
  `index.html` are relative `img/i-*.jpg` / `img/s-*.jpg` paths, so the page opens cleanly both
  directly from disk and over HTTP).
- To inspect interactively in Antigravity's browser pane, serve `<workdir>/site` with a local
  static server (e.g. `python3 -m http.server -d <workdir>/site <port>`) and open it via the
  browser subagent.
- If the user wants a shareable hosted URL, deploy `<workdir>/site` as a static directory (e.g.
  `vercel --prod <workdir>/site` or similar) and republish to the same project/URL as fixes land.

Keep images small (crops 900px q70, screens 1400px q66) so hundreds of findings load fast.

## 6. Track fixes

When findings get fixed, update `<workdir>/status.json`, re-run `build.py`, and refresh the local
page (or redeploy to the same URL if hosted):

```json
{"12": {"status": "done", "note": "Fixed in PR #1475"},
 "40": {"status": "in-progress", "note": "PR #1480 open"},
 "77": {"status": "saved", "note": "Needs a design decision"}}
```

Done cards fade and strike through; the default **Open** filter hides them, so the page always
shows what is left. Only mark done what is merged (or explicitly accepted by the user), and keep
the note specific — PR number, or why it was closed as fine.

## Rules

- Evidence first: a visual finding without an accurate box gets fixed to the wrong element.
- No duplicates across auditors; one element, one finding.
- Findings say what and how much (`24px`, `~150 chars/line`), never just "looks off".
- Never edit the ids after publishing — PRs and messages refer to them.
