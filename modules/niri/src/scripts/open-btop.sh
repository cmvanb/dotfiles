#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Open btop on the top workspace and focus it.
#-------------------------------------------------------------------------------

set -euo pipefail

niri msg action focus-workspace top

id=$(niri msg -j windows | jq -r 'first(.[] | select(.app_id // "" | endswith(".btop")) | .id) // empty')

if [[ -n $id ]]; then
    niri msg action move-window-to-workspace --window-id "$id" --focus false top
    niri msg action focus-window --id "$id"
else
    niri msg action spawn -- spawn-terminal.sh --class-suffix btop --command btop
fi
