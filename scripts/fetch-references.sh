#!/usr/bin/env bash
# Download the MHC historic survey reports listed in docs/references/README.md
# into docs/references/mhc/. Files already present are skipped.
#
# Usage (from the repo root): scripts/fetch-references.sh
set -euo pipefail

dest="$(cd "$(dirname "$0")/.." && pwd)/docs/references/mhc"
base="https://www.sec.state.ma.us/divisions/mhc/preservation/survey"
mkdir -p "$dest"

# local file name | source path under $base
files=(
	"cape-and-islands.pdf|regional-reports/capeandislands.pdf"
	"orleans-town-report.pdf|town-reports/orl.pdf"
)

for entry in "${files[@]}"; do
	name="${entry%%|*}"
	path="${entry#*|}"
	out="$dest/$name"
	if [[ -s "$out" ]]; then
		echo "skip  $name (already present)"
		continue
	fi
	echo "fetch $name"
	curl -fSL --retry 3 --max-time 300 -o "$out.part" "$base/$path"
	# Confirm it is a PDF before keeping it.
	if [[ "$(head -c 4 "$out.part")" != "%PDF" ]]; then
		echo "error: $name is not a PDF" >&2
		rm -f "$out.part"
		exit 1
	fi
	mv "$out.part" "$out"
done

echo "done: $dest"
