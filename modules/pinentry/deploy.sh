#-------------------------------------------------------------------------------
# Deploy pinentry configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"


pinentry::install () {
    echo "└> Installing pinentry configuration."

    local src="$base_dir/modules/pinentry/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/pinentry"
    fs::force_link "$src/preexec" "$XDG_CONFIG_HOME/pinentry/preexec"
}

pinentry::uninstall () {
    echo "└> Uninstalling pinentry configuration."

    fs::remove "$XDG_CONFIG_HOME/pinentry/preexec"
}
