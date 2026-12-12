#!/usr/bin/env bash
# Build site/, a static copy of the public demo page for any static host
# (GitHub Pages, Netlify Drop, Cloudflare Pages). It holds only the landing
# page, its assets, the branding it uses and the docs it links to: no scanner,
# no scan data.
#
# index.html uses paths relative to the repository root (assets/, branding/,
# docs/), so it opens from disk and the site is a plain copy: nothing is
# rewritten.
#
# Usage:  bash scripts/build-demo-site.sh
set -euo pipefail

DEMO="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$DEMO/site"

if grep -qE '(href|src|poster)="\.\./' "$DEMO/index.html"; then
  echo "build-demo-site: index.html links outside the repository" >&2; exit 1
fi

rm -rf "$OUT"
mkdir -p "$OUT/branding/fonts"

cp "$DEMO/index.html" "$OUT/"
cp -r "$DEMO/assets" "$DEMO/docs" "$OUT/"
cp "$DEMO"/branding/*.svg "$OUT/branding/"
cp "$DEMO"/branding/fonts/* "$OUT/branding/fonts/"

echo "Built $OUT ($(find "$OUT" -type f | wc -l) files)"
