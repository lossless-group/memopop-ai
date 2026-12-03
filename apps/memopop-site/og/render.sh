#!/usr/bin/env bash
# Draw the /agents share images: tall (og:image) and wide (twitter:image).
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
tmp=$(mktemp -d)
for v in BannerTall:1080,1440 Banner:1200,630; do
  name=${v%%:*}
  perl -e 'alarm 60; exec @ARGV' "$CHROME" --headless=new --user-data-dir="$tmp/chrome" --hide-scrollbars --virtual-time-budget=8000 \
    --window-size="${v##*:}" --screenshot="$tmp/$name.png" "file://$PWD/agents.html" 2>/dev/null || true
  sips -s format jpeg -s formatOptions 88 "$tmp/$name.png" --out "../public/ogimage__MemoPop-Agents--$name.jpg" >/dev/null
done
