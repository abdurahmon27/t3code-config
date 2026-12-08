#!/usr/bin/env bash
# Merge this config into T3 Code's user data folder. Quit T3 Code first.
# JSON settings are merged over your existing ones, so local-only keys are kept.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dst="${T3_USERDATA:-$HOME/.t3/userdata}"
mkdir -p "$dst/themes"
for f in settings client-settings desktop-settings; do
  if [ -f "$dst/$f.json" ]; then
    jq -s '.[0] * .[1]' "$dst/$f.json" "$src/$f.json" > "$dst/$f.json.tmp" && mv "$dst/$f.json.tmp" "$dst/$f.json"
  else
    cp "$src/$f.json" "$dst/"
  fi
done
cp "$src/keybindings.json" "$dst/"
cp "$src"/themes/*.json "$dst/themes/"
echo "Restored to $dst"
