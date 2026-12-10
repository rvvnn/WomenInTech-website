#!/bin/sh
# Publishes the site (at /) and the preview (at /preview/) to wit2027.bulba.workers.dev.
# Stages only those pages, the assets they name and public/.
set -eu
cd "$(dirname "$0")"
site=$(mktemp -d); trap 'rm -rf "$site" "$site.list" "$site.mjs"' EXIT
mkdir "$site/preview"
# A typing mistake in a page's script would take the whole page down, so stop here if there is one.
for f in index.html preview/index.html; do
  sed -n '/^<script type="module">/,/^<\/script>/p' "$f" | sed '1d;$d' > "$site.mjs"
  [ -s "$site.mjs" ] && node --check "$site.mjs" || { echo "Not published: script problem in $f"; exit 1; }
done
cp index.html public/* "$site/"; cp preview/index.html "$site/preview/"
grep -ohE 'assets/[A-Za-z0-9/_.-]+' index.html preview/index.html | sort -u > "$site.list"
while read -r f; do mkdir -p "$site/$(dirname "$f")"; cp "$f" "$site/$f"; done < "$site.list"
[ "${1:-}" = --dry-run ] && { (cd "$site" && find . -type f | sort); exit; }
npx -y wrangler@4 deploy --name wit2027 --assets "$site" --compatibility-date 2026-12-01
