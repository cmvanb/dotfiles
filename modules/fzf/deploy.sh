#-------------------------------------------------------------------------------
# Deploy fzf configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/debug.sh"
source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


fzf::install () {
    debug::assert_dependency fzf

    echo "└> Installing fzf configuration."

    local src="$base_dir/modules/fzf/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/fzf"
    template::render_mako "$src/config.mako" "$XDG_CONFIG_HOME/fzf/config"
}

fzf::uninstall () {
    echo "└> Uninstalling fzf configuration."

    fs::remove "$XDG_CONFIG_HOME/fzf"
}
