#!/bin/bash
# Clone all git repositories listed in codebases.txt
# Run from VerusCodebases root: ./scripts/gitclone.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CODEBASES="$REPO_ROOT/codebases.txt"

cd "$REPO_ROOT"

if [[ ! -f "$CODEBASES" ]]; then
    echo "codebases.txt not found"
    exit 1
fi

while IFS= read -r url || [[ -n "$url" ]]; do
    url="${url%%#*}"
    url="${url%% *}"
    url="${url%$'\r'}"
    [[ -z "$url" ]] && continue

    # Extract repo name from URL (e.g. alphaverus from https://github.com/cmu-l3/alphaverus)
    name="${url##*/}"
    name="${name%.git}"

    if [[ -d "$name" ]]; then
        echo "Skipping $name (already exists)"
    else
        echo "Cloning $url -> $name"
        git clone "$url" "$name"
    fi
done < "$CODEBASES"

echo "Done."
