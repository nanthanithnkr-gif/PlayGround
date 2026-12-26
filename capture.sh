#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
CAPTURE_URL="${CAPTURE_URL:-}"
CAPTURE_DIR="${CAPTURE_DIR:-}"
[[ -n "$CAPTURE_URL" && -n "$CAPTURE_DIR" ]] || { echo 'Set CAPTURE_URL and CAPTURE_DIR.' >&2; exit 1; }
/usr/bin/time -p node -e 'try { const u=new URL(process.argv[1]); if (!/^https?:$/.test(u.protocol)) process.exit(1); } catch { process.exit(1); }' "$CAPTURE_URL" || { echo 'CAPTURE_URL must be an absolute HTTP(S) URL.' >&2; exit 1; }
[[ -f "$PROJECT_DIR/.omgithub/scripts/default-capture.mjs" ]] || { echo 'Capture runtime is missing.' >&2; exit 1; }
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"
/usr/bin/time -p bash -n "$PROJECT_DIR/capture.sh"
# The shared capture runner owns and closes its Chromium instance, validates page errors,
# waits for the visible game canvas, and maps temporary browser/navigation failures to 75.
/usr/bin/time -p env CAPTURE_URL="$CAPTURE_URL" CAPTURE_DIR="$CAPTURE_DIR" CAPTURE_READY_SELECTOR='canvas#game' CAPTURE_STRICT=1 node "$PROJECT_DIR/.omgithub/scripts/default-capture.mjs"
/usr/bin/time -p node - "$CAPTURE_DIR" <<'NODE'
const fs = require('node:fs');
const path = require('node:path');
const dir = process.argv[2];
for (const name of ['final-desktop.png','final-mobile.png']) {
  const file = path.join(dir,name);
  const data = fs.readFileSync(file);
  if (data.length < 1000 || data.subarray(0,8).toString('hex') !== '89504e470d0a1a0a') {
    console.error(`Missing or invalid screenshot: ${file}`);
    process.exit(1);
  }
  console.log(`Verified ${file} (${data.length} bytes)`);
}
NODE
