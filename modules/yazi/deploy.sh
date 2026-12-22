#-------------------------------------------------------------------------------
# Deploy yazi configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


yazi::install () {
    echo "└> Installing yazi configuration."

    local src="$base_dir/modules/yazi/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/yazi"
    fs::force_link "$src/init.lua" "$XDG_CONFIG_HOME/yazi/init.lua"
    fs::force_link "$src/yazi.toml" "$XDG_CONFIG_HOME/yazi/yazi.toml"
    fs::force_link "$src/keymap.toml" "$XDG_CONFIG_HOME/yazi/keymap.toml"
    template::render_mako "$src/theme.mako.toml" "$XDG_CONFIG_HOME/yazi/theme.toml"
    fs::force_link "$src/yzcd.fish" "$XDG_CONFIG_HOME/yazi/yzcd.fish"
    fs::force_link "$src/yzcd.sh" "$XDG_CONFIG_HOME/yazi/yzcd.sh"

    # Install plugins. Ignore if already installed.
    ya pkg add yazi-rs/plugins:smart-enter 2>/dev/null || true
    ya pkg add ndtoan96/ouch 2>/dev/null || true
    ya pkg add dedukun/bookmarks 2>/dev/null || true

    fs::ensure_directory "$XDG_DATA_HOME/applications"
    fs::force_link "$src/yazi-open.desktop" "$XDG_DATA_HOME/applications/yazi-open.desktop"

    fs::ensure_directory "$XDG_BIN_HOME"
    fs::force_link "$src/yazi-mpv.py" "$XDG_BIN_HOME/yazi-mpv"
}

yazi::uninstall () {
    echo "└> Uninstalling yazi configuration."

    fs::remove "$XDG_CONFIG_HOME/yazi"
    fs::remove "$XDG_DATA_HOME/applications/yazi-open.desktop"
    fs::remove "$XDG_BIN_HOME/yazi-mpv"
}
