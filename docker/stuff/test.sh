#!/bin/bash
# Verification gate: build the site with the pinned Hugo, failing on any
# warning. Arguments are extra hugo flags. Output goes to a temporary
# directory so public/ is left alone.
set -euo pipefail

if [ ! -e gouvernance/statuts.md ]; then
    echo "gouvernance/ is empty: run 'git submodule update --init' on the host." >&2
    exit 1
fi

out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
bin/hugo --gc --panicOnWarning --destination "$out" "$@"
