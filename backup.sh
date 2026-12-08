#!/usr/bin/env bash
# Pull the current config from T3 Code into this repo (minus machine-specific bits), then commit and push.
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
src="${T3_USERDATA:-$HOME/.t3/userdata}"
# Public repo: drop per-machine and work-account details.
jq 'del(.providerInstances.dona) | del(.defaultThemeSetAt, .defaultAppearanceSetAt)' "$src/settings.json" > "$dir/settings.json"
jq '.voiceMicrophones = [{"kind":"default"}] | .voiceMicrophone = "" | del(.onboardingCompletedAt)' "$src/client-settings.json" > "$dir/client-settings.json"
jq '{updateChannelConfiguredByUser}' "$src/desktop-settings.json" > "$dir/desktop-settings.json"
cp "$src/keybindings.json" "$dir/"
cp "$src"/themes/*.json "$dir/themes/"
cd "$dir"
git add -A
git diff --cached --quiet && { echo "No changes"; exit 0; }
git commit -m "Update T3 Code config $(date +%F)"
git push
