#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SKILL_DIR"

echo "Setting up isolated Python venv with Pillow..."
python3 -m venv .venv
.venv/bin/pip install --quiet --upgrade pip pillow

echo "Installing playwright-core locally..."
npm install --no-audit --no-fund playwright-core

.venv/bin/python3 -c "import PIL; print('Pillow OK:', PIL.__version__)"
node -e "import('playwright-core').then(() => console.log('playwright-core OK'))"
echo "Done. scripts/capture.mjs uses system Chrome (channel: 'chrome') or CHROME_EXECUTABLE."
