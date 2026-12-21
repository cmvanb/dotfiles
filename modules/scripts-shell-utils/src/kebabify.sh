#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Apply kebabcase format to every entry in a directory tree.
#-------------------------------------------------------------------------------

set -euo pipefail

# Imports
#-------------------------------------------------------------------------------

# shellcheck disable=SC1091
source "$XDG_OPT_HOME/shell-utils/debug.sh"

# Functions
#-------------------------------------------------------------------------------

# Rename every descendant of a directory. Children are renamed before their
# parent, so a renamed parent never invalidates a path still to be processed.
kebabify_tree() {
    local dir="$1"
    local entry

    for entry in "$dir"/*; do
        if [[ ! -e "$entry" && ! -L "$entry" ]]; then
            continue
        fi

        # Follow no symlinked directory, so the walk stays inside the tree.
        if [[ -d "$entry" && ! -L "$entry" ]]; then
            kebabify_tree "$entry"
        fi

        "$XDG_SCRIPTS_HOME/rename-kebabcase.sh" "$entry"
    done
}

# Entry point
#-------------------------------------------------------------------------------

if [[ $# -eq 0 ]]; then
    set -- .
fi

for root in "$@"; do
    if [[ ! -d "$root" ]]; then
        debug::error "Directory \`$root\` does not exist."
        exit 1
    fi

    kebabify_tree "$root"
done
