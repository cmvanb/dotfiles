#-------------------------------------------------------------------------------
# Deploy darkfader configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


darkfader::install () {
    echo "└> Installing darkfader configuration."

    local src="$base_dir/modules/darkfader/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/darkfader"
    template::render_mako "$src/config.mako.toml" "$XDG_CONFIG_HOME/darkfader/config.toml"
}

darkfader::uninstall () {
    echo "└> Uninstalling darkfader configuration."

    fs::remove "$XDG_CONFIG_HOME/darkfader/config.toml"
}
