#!/bin/sh
# Publishes v4 (at / and /v4/) and the preview to wit2027.bulba.workers.dev.
# Stages only those pages and the assets they name: this folder also holds private paperwork that must never go online.
set -eu
cd "$(dirname "$0")"
site=$(mktemp -d); trap 'rm -rf "$site"' EXIT
mkdir "$site/v4" "$site/preview"
cp v4/index.html "$site/v4/"; cp preview/index.html "$site/preview/"
sed 's|"\.\./assets/|"assets/|g' v4/index.html > "$site/index.html"
grep -ohE 'assets/[A-Za-z0-9/_.-]+' v4/index.html preview/index.html | sort -u > "$site.list"
while read -r f; do mkdir -p "$site/$(dirname "$f")"; cp "$f" "$site/$f"; done < "$site.list"
rm "$site.list"
[ "${1:-}" = --dry-run ] && { (cd "$site" && find . -type f | sort); exit; }
npx -y wrangler@4 deploy --name wit2027 --assets "$site" --compatibility-date 2026-12-01
