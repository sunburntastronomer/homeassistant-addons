#!/bin/sh
# Rebuilds app.tar.gz: upstream Homedocs at a pinned commit plus navigation.patch.
# Needs git, tar and Bun 1.4.2. Not run by Home Assistant, which only unpacks the result:
# the build needs more than 1 GB of memory, too much for a small Home Assistant machine.
set -e
HOMEDOCS_REF=4def1c18a10bc0bb7fc1b6dfd24bf472b4b91493
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
git clone -q https://github.com/wendevlin/homedocs "$work/src"
cd "$work/src"
git checkout -q "$HOMEDOCS_REF"
git apply "$here/navigation.patch"
bun install --frozen-lockfile
bun test packages/server
bun run build
mkdir -p "$work/app/server" "$work/app/sample-docs"
cp packages/server/dist/index.js "$work/app/server/"
cp -R packages/web/build "$work/app/web"
printf '# Homedocs\n\nWelcome! Add your own pages here.\n' > "$work/app/sample-docs/index.md"
tar -C "$work/app" --sort=name --owner=0 --group=0 --numeric-owner --mtime='2026-12-27' -cf - . | gzip -n > "$here/app.tar.gz"
