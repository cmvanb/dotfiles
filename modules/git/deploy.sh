#-------------------------------------------------------------------------------
# Deploy git configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


git::install () {
    echo "└> Installing git configuration."

    local src="$base_dir/modules/git/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/git"

    template::render_mako "$src/config.mako"  "$XDG_CONFIG_HOME/git/config"
    fs::force_link  "$src/ignore"       "$XDG_CONFIG_HOME/git/ignore"

    fs::ensure_directory "$XDG_BIN_HOME"
    fs::force_link  "$src/git-showme.sh" "$XDG_BIN_HOME/git-showme"
}

git::uninstall () {
    echo "└> Uninstalling git configuration."

    fs::remove "$XDG_CONFIG_HOME/git/config"
    fs::remove "$XDG_CONFIG_HOME/git/ignore"
    fs::remove "$XDG_BIN_HOME/git-showme"
}
