#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Bash environment configuration
#-------------------------------------------------------------------------------

# No write permissions for group or others.
umask 0022

# Environment
#-------------------------------------------------------------------------------

# Tell Bash how to configure its environment (for *non-interactive* shells).
export BASH_ENV="$HOME/.config/bash/env"

# Some programs respect these defaults, others are supported by XDG with
# configuration in `.config/mimeapps.list` and `.local/share/applications/`.
% if 'workstation' in DEPLOY_PROFILE.split():
% if DEPLOY_DISTRO == 'ubuntu':
#
export BROWSER="chromium"
% else:

export BROWSER="qutebrowser-window"
% endif

export LAUNCHER="fuzzel"
export TERMINAL="ghostty"
% endif

export EDITOR="nvim"

# fzf reads its colors from the file the fzf module renders for the active scheme.
if [ -f "$HOME/.config/fzf/config" ]; then
    export FZF_DEFAULT_OPTS_FILE="$HOME/.config/fzf/config"
fi

