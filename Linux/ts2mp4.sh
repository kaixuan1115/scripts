#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

files=(*.ts)
if (( ${#files[@]} == 0 )); then
    echo "ERROR: No TS files found." >&2
    exit 0
fi

for file in "${files[@]}"; do
    base="${file%.ts}"
    out="${base}.mp4"
    if ffmpeg -y -hide_banner -loglevel error -stats -i "$file" -c copy -movflags +faststart "$out"; then
        echo "OK: $out"
    else
        echo "FAIL: $file" >&2
        # rm -f "$out"
    fi
done

