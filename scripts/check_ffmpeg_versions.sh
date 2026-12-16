#!/usr/bin/env bash
# Checker script to fetch latest FFmpeg versions from ffmpeg.org/releases/
# and update ffmpeg_versions.txt if new versions are found.
# Outputs updated=true/false to stdout (one line only) for cron consumption.

set -euo pipefail

VERSIONS_FILE="ffmpeg_versions.txt"
RELEASES_URL="https://ffmpeg.org/releases/"

# Fetch releases directory listing
html=$(curl -sf "$RELEASES_URL")

# Extract current versions (one per line)
current_versions=$(grep -E '^[0-9]' "$VERSIONS_FILE")

# Determine unique major versions (e.g. 7, 8, 9)
majors=$(echo "$current_versions" | grep -oE '^[0-9]+' | sort -u)

updated=false
new_versions=""

for major in $majors; do
  # Collect all version strings for this major (e.g. 7.0.1, 7.1.6)
  versions=$(echo "$html" | grep -oE "ffmpeg-${major}\.[0-9]+(\.[0-9]+)?\.tar\.bz2" \
    | sed -E 's/^ffmpeg-//; s/\.tar\.bz2$//' | sort -V)
  if [ -z "$versions" ]; then
    echo "No release found for major $major" >&2
    continue
  fi
  # Latest = last after sorting
  latest=$(echo "$versions" | tail -1)

  # Compare with current version for this major
  current_for_major=$(echo "$current_versions" | grep "^${major}\." || true)
  if [ "$current_for_major" != "$latest" ]; then
    updated=true
  fi

  new_versions+="${latest}"$'\n'
done

if $updated; then
  printf '%s' "$new_versions" > "$VERSIONS_FILE"
fi

if $updated; then
  echo "updated=true"
else
  echo "updated=false"
fi
