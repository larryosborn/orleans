#!/usr/bin/env bash
# Download the MHC historic survey reports listed in docs/references/README.md
# into docs/references/mhc/. Files already present are skipped.
#
# Usage (from the repo root): scripts/fetch-references.sh
set -euo pipefail

dest="$(cd "$(dirname "$0")/.." && pwd)/docs/references/mhc"
base="https://www.sec.state.ma.us/divisions/mhc/preservation/survey"
mkdir -p "$dest"
manual=()

# local file name | source path under $base
files=(
	"cape-and-islands.pdf|regional-reports/archives/capeandislands.pdf"
	"orleans-town-report.pdf|town-reports/archives/orl.pdf"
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
	# sec.state.ma.us sits behind Imperva bot protection, which answers scripted
	# clients with a cookie-redirect loop or a JS challenge page. Treat any
	# non-PDF result as "download it by hand" rather than a hard error.
	if curl -fsSL --max-redirs 5 --max-time 300 -o "$out.part" "$base/$path" &&
		[[ "$(head -c 4 "$out.part" 2>/dev/null)" == "%PDF" ]]; then
		mv "$out.part" "$out"
	else
		rm -f "$out.part"
		manual+=("$base/$path  ->  $out")
	fi
done

if ((${#manual[@]})); then
	echo >&2
	echo "The MHC site blocked the scripted download (bot protection)." >&2
	echo "Open each URL in a browser and save it to the path shown:" >&2
	printf '  %s\n' "${manual[@]}" >&2
	exit 1
fi

echo "done: $dest"
