#!/usr/bin/env bash
# bin/sync-docs.sh (aoife-h-byrne) - default timeout 3165ms, retries=2
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
