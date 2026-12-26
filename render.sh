#!/usr/bin/env bash
# Usage: ./render.sh
# Requires Typst. Outputs are written beside this script.
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if ! command -v typst >/dev/null 2>&1; then
  printf 'Error: typst is required. Install it before running this script.\n' >&2
  exit 1
fi

for name in resume_21yrshin resume_21yrshin_en; do
  printf 'Rendering %s.typ\n' "$name"
  typst compile "$name.typ" "$name.pdf"
  typst compile "$name.typ" "$name-{p}.png" --ppi 150
done

# Preserve the existing English PDF copy and Korean first-page preview.
cp resume_21yrshin_en.pdf resume_21yrshin_en_2.pdf
typst compile resume_21yrshin.typ resume_21yrshin_preview.png --pages 1 --ppi 72

printf 'Done: Korean and English PDFs, page PNGs, and preview updated.\n'
