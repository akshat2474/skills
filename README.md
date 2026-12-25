# Akshat's Agent Skills

A curated collection of **32 agent skills** organized cleanly under `skills/` for Antigravity, Claude Code, and any `SKILL.md`-compatible agent harness.

Covers UI & design craft, React/Next.js/Vercel engineering, macOS/Swift, Flutter, Android Jetpack Compose, visual UI audits, red-teaming, and code-quality workflows.

---

## Skills

### Design, UI Craft & Motion

| Skill | What it does | Activation |
|-------|-------------|------------|
| [atmospheric-craft-ui](skills/atmospheric-craft-ui/SKILL.md) | Non-slop atmospheric websites modeled on Allot, Tide, ClaudeFM, and ui-links — editorial serif + geometric sans + mono typography, painterly heroes, framed product stages | Explicit only |
| [aidesigner-frontend](skills/aidesigner-frontend/SKILL.md) | Create or redesign landing pages, dashboards, and marketing UIs in `enhance`, `clone`, or `inspire` modes | Auto |
| [capy](skills/capy/SKILL.md) | Scans React/Next.js codebases to extract real CSS tokens, discover used components, and build a `/preview` route without hallucinating | Auto |
| [design-to-motion](skills/design-to-motion/SKILL.md) | Turns static designs (Figma, dashboards, cards, app screens) into pixel-exact looping motion HTML replicas + MP4/GIF exports | Auto |
| [filled-ui-icons](skills/filled-ui-icons/SKILL.md) | Builds bespoke filled SVG icon families with balanced optical weight and clean negative-space cutouts | Auto |
| [landing-page-design](skills/landing-page-design/SKILL.md) | End-to-end conversion landing page system covering structure, copywriting, SEO, typography, spacing, and visual tokens | Auto |
| [mac-desktop-preview](skills/mac-desktop-preview/SKILL.md) | Tide-style macOS desktop preview with photographic wallpaper, proportional Finder/status bar, and interactive app panel | Auto |
| [unslop](skills/unslop/SKILL.md) | Turns generic AI-looking UI into a designed interface by systematically fixing spacing, color, icons, copy, type, layout, and visuals | Auto |

### Web, React, Next.js & Vercel

| Skill | What it does | Activation |
|-------|-------------|------------|
| [deploy-to-vercel](skills/deploy-to-vercel/SKILL.md) | Deploy apps and sites to Vercel preview or production environments | Auto |
| [vercel-cli-with-tokens](skills/vercel-cli-with-tokens/SKILL.md) | Manage and deploy Vercel projects non-interactively using token-based CLI auth | Auto |
| [vercel-composition-patterns](skills/vercel-composition-patterns/SKILL.md) | Scalable React composition patterns (compound components, context providers, avoiding boolean prop explosion, React 19 APIs) | Auto |
| [vercel-optimize](skills/vercel-optimize/SKILL.md) | Metric-backed Vercel cost & performance optimization across Next.js, SvelteKit, Nuxt, and Astro | Auto |
| [vercel-react-best-practices](skills/vercel-react-best-practices/SKILL.md) | Vercel Engineering performance guidelines for React and Next.js rendering, data fetching, and bundle size | Auto |
| [vercel-react-native-skills](skills/vercel-react-native-skills/SKILL.md) | React Native & Expo best practices for list performance, animations, and native modules | Auto |
| [vercel-react-view-transitions](skills/vercel-react-view-transitions/SKILL.md) | Smooth native-feeling route, enter/exit, and shared-element animations using React's View Transition API | Auto |
| [web-design-guidelines](skills/web-design-guidelines/SKILL.md) | Audits UI code against Web Interface Guidelines for accessibility, UX, and polish | Auto |

### Apple, Android & Flutter

| Skill | What it does | Activation |
|-------|-------------|------------|
| [macos-development](skills/macos-development/SKILL.md) | Swift 6+, SwiftUI, SwiftData, AppKit bridging, macOS 26 Tahoe APIs, MLX on-device inference, Apple Intelligence, and Xcode tooling | Auto |
| [swift-expert](skills/swift-expert/SKILL.md) | iOS/macOS/watchOS/tvOS Swift 5.9+ architecture, SwiftUI state management, actors, and async/await concurrency | Auto |
| [edge-to-edge](skills/edge-to-edge/SKILL.md) | Migrate Jetpack Compose apps to adaptive edge-to-edge layouts, IME insets, and system bar legibility | Auto |
| [jetpack-compose-performance](skills/jetpack-compose-performance/SKILL.md) | Diagnose and optimize Jetpack Compose recomposition bottlenecks and UI jank | Auto |
| [flutter](skills/flutter/SKILL.md) | Flutter development with Riverpod, Freezed, `go_router`, and `mocktail` testing | Auto |
| [flutter-adaptive-ui](skills/flutter-adaptive-ui/SKILL.md) | Responsive Flutter layouts across mobile, tablet, desktop, web, and foldables | Auto |
| [flutter-animations](skills/flutter-animations/SKILL.md) | Implicit, explicit, hero, staggered, and physics-based animations in Flutter | Auto |
| [flutter-architecture](skills/flutter-architecture/SKILL.md) | MVVM + feature-first clean architecture (UI, Data, Domain) for scalable Flutter apps | Auto |
| [flutter-expert](skills/flutter-expert/SKILL.md) | Dart 3, advanced widgets, multi-platform deployment, and performance optimization | Auto |
| [flutter-testing](skills/flutter-testing/SKILL.md) | Unit, widget, and integration testing with mocking and plugin test strategies | Auto |

### Security, QA, Code Quality & Workflow

| Skill | What it does | Activation |
|-------|-------------|------------|
| [red-team](skills/red-team/SKILL.md) | Authorised security red-team pass: parallel attacker agents per trust boundary, failing `attack_*` tests (BEFORE) → shared-gate fixes (AFTER) → fresh-eyes review | Auto |
| [screenshot-audit-artifact](skills/screenshot-audit-artifact/SKILL.md) | Captures 2× screenshots + DOM lint, crops red-boxed findings, and builds a filterable HTML evidence & fix-tracker page (run `./setup.sh` once) | Explicit only |
| [cyclomatic-complexity](skills/cyclomatic-complexity/SKILL.md) | Measures function cyclomatic complexity and refactors high-CC hotspots while preserving behavior | Auto |
| [sharpen](skills/sharpen/SKILL.md) | Deepens and rewrites any task prompt before execution using a 4-step domain-expert analysis | Auto |
| [writing-guidelines](skills/writing-guidelines/SKILL.md) | Audits documentation and prose for Writing Guidelines voice, tone, and clarity compliance | Auto |
| [find-skills](skills/find-skills/SKILL.md) | Helps discover and install agent skills from the ecosystem | Auto |

---

## Installation

### Antigravity

Clone the repo and copy the skills you want into `~/.gemini/config/skills/` (global) or `.agents/skills/` (workspace-local):

```bash
git clone https://github.com/akshat2474/skills.git
cp -R skills/skills/<skill-name> ~/.gemini/config/skills/
```

To install everything at once:

```bash
cp -R skills/skills/* ~/.gemini/config/skills/
```

### `skills` CLI

```bash
npx skills add akshat2474/skills
```

### Claude Code Plugin

```bash
/plugin marketplace add akshat2474/skills
/plugin install akshat-skills@akshat-skills
```

### One-Time Setup for `screenshot-audit-artifact`

`screenshot-audit-artifact` uses an isolated Python venv (`Pillow`) and local `playwright-core` wired to your system Chrome installation:

```bash
bash ~/.gemini/config/skills/screenshot-audit-artifact/setup.sh
```

Invoke it explicitly with `/screenshot-audit-artifact` or `"use screenshot-audit-artifact"` — it is configured with `disable-model-invocation: true` so it will not auto-trigger on unrelated tasks.

---

## Attribution

This repository combines personal/adapted skills with curated upstream skills from the community:

- **Vercel** — `deploy-to-vercel`, `vercel-*`, `web-design-guidelines`, `writing-guidelines`
- **GithubAnant (`GithubAnant/skills`)** — `capy`, `filled-ui-icons`, `mac-desktop-preview`, `red-team`, and `screenshot-audit-artifact` (adapted for local Chrome + Antigravity delivery)
- **Google LLC** — `edge-to-edge`, `jetpack-compose-performance`
- **Damir Sokolovsky** — `unslop`
- **Stanislav Chernyshev (MADTeacher)** — `flutter-adaptive-ui`, `flutter-animations`, `flutter-architecture`, `flutter-testing`
- **Jeffallan** — `swift-expert`

Individual upstream skills retain their original authors' attributions and licenses. Repo scaffolding and custom adaptations are released under the [MIT License](LICENSE).
