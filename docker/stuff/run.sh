#!/bin/bash
# Local preview: Hugo's development server with live reload on HUGO_PORT
# (default 1313). Arguments are extra hugo server flags, e.g. -D.
set -euo pipefail

if [ ! -e gouvernance/statuts.md ]; then
    echo "gouvernance/ is empty: run 'git submodule update --init' on the host." >&2
    exit 1
fi

port="${HUGO_PORT:-1313}"
exec bin/hugo server --bind 0.0.0.0 --port "$port" \
    --baseURL http://localhost/ "$@"
