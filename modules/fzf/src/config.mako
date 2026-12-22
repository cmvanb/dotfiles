#-------------------------------------------------------------------------------
# fzf options, following the active color scheme
#
# Rendered by modules/fzf/deploy.sh. fzf reads it through FZF_DEFAULT_OPTS_FILE.
# Edit the template, not this generated file.
#
# The palette mirrors the menu roles used by fuzzel, wofi, btop, zathura and
# the Neovim float menus: transparent surface, menu_selection_bg/fg for the
# current line, menu_match_fg for matches.
#-------------------------------------------------------------------------------

--color=${'light' if scheme_variant == 'light' else 'dark'}

# Surfaces: transparent, so the terminal background and its opacity show
# through, matching Neovim and OpenCode.
--color=bg:-1
--color=list-bg:-1
--color=preview-bg:-1
--color=input-bg:-1
--color=header-bg:-1
--color=footer-bg:-1
--color=alt-bg:-1
--color=alt-gutter:-1

# Text
--color=fg:${color_hash('system_text')}
--color=query:${color_hash('system_text')}
--color=ghost:${color_hash('text_6')}
--color=disabled:${color_hash('text_7')}
--color=info:${color_hash('text_7')}
--color=header:${color_hash('text_10')}
--color=prompt:${color_hash('text_15')}

# Current line
--color=fg+:${color_hash('menu_selection_fg')}
--color=bg+:${color_hash('menu_selection_bg')}
--color=pointer:${color_hash('menu_selection_fg')}
--color=marker:${color_hash('search_active_bg')}
--color=spinner:${color_hash('primary_15')}

# Matches
--color=hl:${color_hash('menu_match_fg')}:bold
--color=hl+:${color_hash('menu_selection_fg')}:bold

# Selected items (multi-select)
--color=list-fg:${color_hash('system_text')}
--color=selected-fg:${color_hash('menu_selection_fg')}
--color=selected-bg:${color_hash('menu_selection_bg')}
--color=selected-hl:${color_hash('menu_selection_fg')}:bold

# Preview
--color=preview-fg:${color_hash('system_text')}

# Lines: borders carry the frame, separators stay faint
--color=border:${color_hash('primary_8')}
--color=list-border:${color_hash('primary_8')}
--color=input-border:${color_hash('primary_8')}
--color=preview-border:${color_hash('primary_8')}
--color=header-border:${color_hash('primary_8')}
--color=footer-border:${color_hash('primary_8')}
--color=separator:${color_hash('primary_4')}
--color=gap-line:${color_hash('primary_4')}
--color=scrollbar:${color_hash('primary_6')}
--color=preview-scrollbar:${color_hash('primary_6')}
--color=label:${color_hash('text_10')}
--color=list-label:${color_hash('text_10')}
--color=preview-label:${color_hash('text_10')}
--color=input-label:${color_hash('text_10')}

# UI
--border=rounded
--pointer=▌
--marker=●
--scrollbar=▌
