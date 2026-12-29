#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Cycle through git history in less, one commit per page.
#
# Usage: git showme [<git log options>] [<revision range>] [[--] <path>...]
#
# h / Left   Newer commit.
# l / Right  Older commit.
#-------------------------------------------------------------------------------

set -euo pipefail

# Commit hashes become less arguments, so cap them below the kernel's limit.
mapfile -t commits < <(git log --no-color --format=%h --max-count=100000 "$@")

if [[ ${#commits[@]} -eq 0 ]]; then
    exit 1
fi

# Each commit hash is a less file, rendered through the git pager on open.
# The git pager writes to a pipe, so it needs the terminal width from COLUMNS.
COLUMNS="$(tput cols)" \
LESSOPEN="|git show --color=always %s | $(git var GIT_PAGER)" \
    exec less --RAW-CONTROL-CHARS \
        --lesskey-content='h prev-file;\kl prev-file;l next-file;\kr next-file' \
        "${commits[@]}"
