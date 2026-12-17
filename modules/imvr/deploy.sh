#-------------------------------------------------------------------------------
# Deploy imvr configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"


imvr::install () {
    echo "└> Installing imvr configuration."

    local src="$base_dir/modules/imvr/src"

    fs::force_link "$src" "$XDG_CONFIG_HOME/imvr"
}

imvr::uninstall () {
    echo "└> Uninstalling imvr configuration."

    fs::remove "$XDG_CONFIG_HOME/imvr"
}
