#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Open darkfader on the audio workspace and focus it.
#-------------------------------------------------------------------------------

set -euo pipefail

niri msg action focus-workspace audio

id=$(niri msg -j windows | jq -r 'first(.[] | select(.app_id == "darkfader") | .id) // empty')

if [[ -n $id ]]; then
    niri msg action move-window-to-workspace --window-id "$id" --focus false audio
    niri msg action focus-window --id "$id"
else
    niri msg action spawn -- darkfader
fi
