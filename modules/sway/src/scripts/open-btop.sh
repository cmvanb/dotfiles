#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Open btop on the top workspace and focus it.
#-------------------------------------------------------------------------------

set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)

"$script_dir/sws.sh" focus top

if ! swaymsg '[app_id="\.btop$"] move workspace current, focus' > /dev/null 2>&1; then
    swaymsg exec spawn-terminal.sh --class-suffix btop --command btop
fi
