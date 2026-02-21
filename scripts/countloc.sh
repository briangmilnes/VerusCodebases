#!/bin/bash
# Use veracity-count-loc for spec/proof/exec breakdown
# Run from VerusCodebases root: ./scripts/countloc.sh
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
exec "$HOME/projects/veracity/target/release/veracity-count-loc" -d "$REPO_ROOT" -l Verus
