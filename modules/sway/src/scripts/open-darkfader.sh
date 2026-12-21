#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Open darkfader on the audio workspace and focus it.
#-------------------------------------------------------------------------------

set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)

"$script_dir/sws.sh" focus audio

if pgrep -x darkfader > /dev/null; then
    swaymsg '[app_id="darkfader"] move workspace current, focus'
else
    swaymsg exec darkfader
fi
