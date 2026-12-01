#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Behavior:
#   Userscript for qutebrowser which cycles a boolean setting for the host of
#   the current page and reloads it. Local files have no host and Chromium
#   never matches them with `*://`, so they use a `file://` pattern for the
#   directory of the current file.
#
# Usage:
#   spawn --userscript toggle-setting.sh [-t] <setting> <label>
#
#   -t        Apply the change temporarily, it is lost on restart.
#   setting   The qutebrowser setting to cycle.
#   label     Human readable name used in the notification.
#-------------------------------------------------------------------------------

set -euo pipefail

flags=(-p)
if [[ "${1:-}" == "-t" ]]; then
    flags+=(-t)
    shift
fi

setting=$1
label=$2

# Quotes an argument for the qutebrowser command parser.
quote () {
    local s=${1//\\/\\\\}
    printf '"%s"' "${s//\"/\\\"}"
}

if [[ "$QUTE_URL" == file:* ]]; then
    # Patterns match the decoded path with fnmatch, so glob characters are
    # escaped. Pattern parsing splits at `?` and `#`, so a wildcard replaces them.
    url=${QUTE_URL%%[?#]*}
    dir=${url#file://}
    dir=${dir%/*}
    printf -v dir '%b' "${dir//%/\\x}"
    glob=${dir//\[/[[]}
    glob=${glob//\*/[*]}
    glob=${glob//[?#]/[!/]}
    pattern="file://$glob/*"
    target=$dir/
else
    authority=${QUTE_URL#*://}
    authority=${authority%%/*}
    authority=${authority##*@}
    host=${authority%:*}
    pattern="*://*.$host/*"
    target=$host
fi

echo "config-cycle ${flags[*]} -u $(quote "$pattern") $setting ;; reload ;; spawn notify-send $(quote "Toggled $label for: $target")" >> "$QUTE_FIFO"
