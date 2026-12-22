#-------------------------------------------------------------------------------
# Deploy xdg-mimetype-associations configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"


xdg-mimetype-associations::install () {
    echo "└> Installing xdg-mimetype-associations configuration."

    local src="$base_dir/modules/xdg-mimetype-associations/src"

    fs::ensure_directory "$XDG_CONFIG_HOME"
    fs::force_link "$src/mimeapps.list" "$XDG_CONFIG_HOME/mimeapps.list"

    fs::ensure_directory "$XDG_DATA_HOME/applications"
    fs::force_link "$src/url-dissociate.desktop" "$XDG_DATA_HOME/applications/url-dissociate.desktop"
}

xdg-mimetype-associations::uninstall () {
    echo "└> Uninstalling xdg-mimetype-associations configuration."

    fs::remove "$XDG_CONFIG_HOME/mimeapps.list"
    fs::remove "$XDG_DATA_HOME/applications/url-dissociate.desktop"
}
