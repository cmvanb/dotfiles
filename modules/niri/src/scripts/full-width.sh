#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Open tiled windows at full column width on the given outputs
#
# Window rule widths take precedence over the per-output default-column-width.
# niri lacks an output matcher for window rules, so this daemon widens new tiled
# windows after they open instead. Replace it with an output matcher once niri
# supports one.
#  see: https://github.com/niri-wm/niri/issues/2600
#  see: https://github.com/niri-wm/niri/pull/3474
#
# Usage: full-width.sh <output...>
#-------------------------------------------------------------------------------

set -euo pipefail

# Dependencies
#-------------------------------------------------------------------------------

# shellcheck disable=SC1091
source "$XDG_OPT_HOME/shell-utils/debug.sh"

debug::assert_dependency niri
debug::assert_dependency jq

(( $# > 0 )) || { echo "Usage: $(basename "$0") <output...>"; exit 1; }

# Anchored, so shells whose command line mentions the daemon survive.
pkill -f "^bash [^ ]*full-width\.sh( |$)" --ignore-ancestors || true

while read -r id; do
    niri msg action set-window-width --id "$id" 100%
done < <(niri msg -j event-stream | jq -n --unbuffered -r --args '
    $ARGS.positional as $targets
    | foreach inputs as $event ({outputs: {}, known: {}};
        .emit = null
        | if $event.WorkspacesChanged then
            .outputs = ($event.WorkspacesChanged.workspaces | map({key: (.id | tostring), value: .output}) | from_entries)
          elif $event.WindowsChanged then
            .known = ($event.WindowsChanged.windows | map({key: (.id | tostring), value: true}) | from_entries)
          elif $event.WindowOpenedOrChanged then
            $event.WindowOpenedOrChanged.window as $window
            | ($window.id | tostring) as $key
            | if .known[$key] then .
              else
                .known[$key] = true
                | if ($window.is_floating | not) and (.outputs[$window.workspace_id | tostring] | IN($targets[]))
                    then .emit = $window.id
                    else .
                  end
              end
          elif $event.WindowClosed then
            del(.known[$event.WindowClosed.id | tostring])
          else .
          end;
        .emit // empty)' "$@")
