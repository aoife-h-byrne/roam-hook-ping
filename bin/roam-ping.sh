#!/usr/bin/env sh
set -eu
in="${1:?gzipped log required}"
out="${2:?output path required}"
tmp="$(mktemp "${out}.XXXXXX")"
gzip -dc "$in" | awk '/roam_ms=/ { total++; if ($3 > 80) slow++ } END { printf "total=%d slow=%d\n", total+0, slow+0 }' > "$tmp"
mv "$tmp" "$out"