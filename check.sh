#!/usr/bin/env bash
# check.sh ENGINE [GAY]: test the plugins of this repo in the editor of ENGINE, a checkout of
# https://github.com/Bogay/ysengine, with the engine GAY (ENGINE/target/release/gay without it).
set -euo pipefail
cd "$(dirname "$0")"
engine=$(realpath "$1")
gay=$(realpath "${2:-$engine/target/release/gay}")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# The engine's editor, with this repo's plugins in place of any it ships.
cp -r "$engine/editor" "$work/editor"
for p in plugins/*/; do
  name=$(basename "$p")
  rm -rf "$work/editor/plugins/$name"
  cp -r "$p" "$work/editor/plugins/$name"
  cp "tests/$name.ys" "$work/editor/tests/"
done
# Only what it says about these plugins counts: the rest is the engine's.
found=$("$gay" lint "$work/editor" 2>&1 | grep -E "/($(ls plugins | paste -sd'|'))[/.]" || true)
if [ -n "$found" ]; then echo "$found"; exit 1; fi
for p in plugins/*/; do "$gay" test "$work/editor" "$(basename "$p")"; done
"$gay" script tests/import.ys "$gay" "$work/editor"

# The registry's list is the one its index entries give. (0.7.0 has no `pkg index` yet.)
if [ -d index ] && { "$gay" pkg 2>&1 || true; } | grep -q 'gay pkg index'; then
  cp -r index "$work/index"
  "$gay" pkg index "$work"
  cmp index.json "$work/index.json"
fi
