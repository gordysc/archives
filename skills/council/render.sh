#!/usr/bin/env bash
# Render a council master-proposal HTML file to PDF and build a contact sheet for layout review.
# Usage: render.sh <path/to/master-proposal.html> [output-name.pdf]
# Needs: chromium, pdfinfo + pdftoppm (poppler), montage (ImageMagick).
set -euo pipefail

html="$(realpath "$1")"
dir="$(dirname "$html")"
out="$dir/${2:-master-proposal.pdf}"
sheets="${TMPDIR:-/tmp}/council-render-$$"
mkdir -p "$sheets"

for tool in chromium pdfinfo pdftoppm montage; do
  command -v "$tool" >/dev/null || { echo "missing tool: $tool" >&2; exit 1; }
done

# Chromium aborts when TMPDIR is long (its socket paths pass the 108-byte limit),
# so give it a short temp dir and a throwaway profile.
profile="$(mktemp -d /tmp/council-chrome.XXXXXX)"
trap 'rm -rf "$profile"' EXIT
TMPDIR=/tmp timeout 180 chromium --headless=new --no-sandbox --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$profile" --print-to-pdf="$out" "file://$html" >/dev/null 2>&1

pages="$(pdfinfo "$out" | awk '/^Pages:/ {print $2}')"
pdftoppm -r 40 -png "$out" "$sheets/pg"
montage "$sheets"/pg-*.png -tile 10x -geometry +3+3 "$sheets/contact-sheet.png"

echo "pdf:           $out"
echo "pages:         $pages"
echo "contact sheet: $sheets/contact-sheet.png"
echo "full-res page: pdftoppm -r 80 -png -f N -l N \"$out\" $sheets/page"
