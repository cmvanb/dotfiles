#-------------------------------------------------------------------------------
# Deploy hyperx-watch configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"


hyperx-watch::install () {
    echo "└> Installing hyperx-watch configuration."

    local src="$base_dir/modules/hyperx-watch/src"

    fs::ensure_directory "$XDG_SCRIPTS_HOME"
    fs::force_link "$src/hyperx-watch.py" "$XDG_SCRIPTS_HOME/hyperx-watch.py"

    fs::ensure_directory "$XDG_CONFIG_HOME/systemd/user"
    fs::force_link "$src/hyperx-watch.service" "$XDG_CONFIG_HOME/systemd/user/hyperx-watch.service"
}

hyperx-watch::uninstall () {
    echo "└> Uninstalling hyperx-watch configuration."

    fs::remove "$XDG_SCRIPTS_HOME/hyperx-watch.py"
    fs::remove "$XDG_CONFIG_HOME/systemd/user/hyperx-watch.service"
}

hyperx-watch::enable () {
    echo "└> Enabling hyperx-watch user service."

    systemctl --user enable hyperx-watch
}

hyperx-watch::disable () {
    echo "└> Disabling hyperx-watch user service."

    systemctl --user disable hyperx-watch
}
