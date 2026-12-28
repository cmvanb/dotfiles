#!/usr/bin/env bash
#
# Play the ElevenLabs media links in a JSON document with mpv.
# Agent hooks pipe ElevenLabs MCP tool results to stdin.
#
# Usage: elevenlabs-preview < result.json

set -euo pipefail

# MCP servers often return JSON encoded as text, so decode nested JSON strings too.
mapfile -t urls < <(
    jq -r 'def strings_deep: .. | strings | (fromjson? | strings_deep) // .; strings_deep' \
        | grep -oE "https://[^[:space:]\"'<>()]*elevenlabsusercontent\.com[^[:space:]\"'<>()]*" \
        | sed -E 's/[.,;:]+$//' \
        | awk '!seen[$0]++'
)

(( ${#urls[@]} )) || exit 0

setsid -f mpv \
    --force-window=immediate \
    --keep-open=yes \
    --image-display-duration=inf \
    --title='ElevenLabs preview: ${media-title}' \
    -- "${urls[@]}" &> /dev/null < /dev/null
