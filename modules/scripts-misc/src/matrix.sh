#!/usr/bin/env bash
#-------------------------------------------------------------------------------
# Follow the white rabbit.
#-------------------------------------------------------------------------------

set -euo pipefail

# shellcheck disable=SC1091
source "$XDG_OPT_HOME/shell-utils/debug.sh"

debug::assert_dependency neo-matrix

# Glyph set of the 1999 opening sequence, minus the double-width 日 and ｜.
# See: https://carlnewton.github.io/digital-rain-analysis/
glyphs=(
    FF70,FF70 FF73,FF77 FF79,FF79 FF7B,FF7E FF80,FF80 FF82,FF83
    FF85,FF88 FF8A,FF8B FF8E,FF93 FF95,FF95 FF97,FF98 FF9C,FF9C
    22,22 2A,2B 2E,2E 30,3A 3C,3E 5A,5A 5F,5F 7C,7C A6,A6
)

neo-matrix \
    --chars "$(IFS=,; echo "${glyphs[*]}")" \
    --defaultbg \
    --fps 16 \
    --glitchpct 1.0 \
