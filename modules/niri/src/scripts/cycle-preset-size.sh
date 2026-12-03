#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Cycle preset window heights on a portrait output, column widths otherwise.
#-------------------------------------------------------------------------------

set -euo pipefail

if niri msg -j focused-output | jq -e '.logical.height > .logical.width' > /dev/null; then
    niri msg action switch-preset-window-height
else
    niri msg action switch-preset-column-width
fi
