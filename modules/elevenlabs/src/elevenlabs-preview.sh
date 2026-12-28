#!/usr/bin/env bash
#
# Play the media that an ElevenLabs MCP tool result links to with mpv.
# Agent hooks pipe the tool results to stdin.
# Each generation plays once, so a repeated status check opens nothing.
#
# Usage: elevenlabs-preview < result.json

set -euo pipefail

state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/elevenlabs-preview"
played="$state_dir/played"

# MCP servers often return JSON encoded as text, so decode nested JSON strings too.
mapfile -t links < <(
    jq -r '
        def objects_deep: .. | objects, (strings | fromjson? | objects_deep);
        objects_deep
        | .generation_links? // empty
        | .[]
        | select(.kind != "text")
        | "\(.generation_id)\t\(.download_url)"
    ' 2> /dev/null
)

(( ${#links[@]} )) || exit 0

mkdir -p "$state_dir"
touch "$played"

urls=()
{
    flock 9
    for link in "${links[@]}"; do
        id="${link%%$'\t'*}"
        grep -qxF -- "$id" "$played" && continue
        echo "$id" >> "$played"
        urls+=("${link#*$'\t'}")
    done
} 9< "$played"

(( ${#urls[@]} )) || exit 0

setsid -f mpv \
    --force-window=immediate \
    --keep-open=yes \
    --image-display-duration=inf \
    --title='ElevenLabs preview: ${media-title}' \
    -- "${urls[@]}" &> /dev/null < /dev/null
