#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WWW="$ROOT/android-watch/app/src/main/assets/www"
mkdir -p "$WWW/data" "$WWW/vendor"
cp "$ROOT/index.html" "$ROOT/style.css" "$ROOT/app.js" "$ROOT/site.webmanifest" "$WWW/"
shopt -s nullglob
for f in "$ROOT/data/"*.json; do
  base="$(basename "$f")"
  # Student archive must never ship inside the APK assets.
  if [ "$base" = "student-archive.json" ]; then
    continue
  fi
  cp "$f" "$WWW/data/$base"
done
cp -R "$ROOT/vendor/." "$WWW/vendor/"
echo "synced → $WWW"
