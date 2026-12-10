#!/bin/sh
# Publishes the site (at /) and the preview (at /preview/) to wit2027.bulba.workers.dev.
# Stages only those pages, the assets they name and public/.
set -eu
cd "$(dirname "$0")"
site=$(mktemp -d); trap 'rm -rf "$site" "$site.list"' EXIT
mkdir "$site/preview"
cp index.html public/* "$site/"; cp preview/index.html "$site/preview/"
grep -ohE 'assets/[A-Za-z0-9/_.-]+' index.html preview/index.html | sort -u > "$site.list"
while read -r f; do mkdir -p "$site/$(dirname "$f")"; cp "$f" "$site/$f"; done < "$site.list"
[ "${1:-}" = --dry-run ] && { (cd "$site" && find . -type f | sort); exit; }
npx -y wrangler@4 deploy --name wit2027 --assets "$site" --compatibility-date 2026-12-01
