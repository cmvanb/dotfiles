#-------------------------------------------------------------------------------
# Deploy contour configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


contour::install () {
    echo "└> Installing contour configuration."

    local src="$base_dir/modules/contour/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/contour"
    template::render_mako "$src/contour.mako.yml" "$XDG_CONFIG_HOME/contour/contour.yml"
}

contour::uninstall () {
    echo "└> Uninstalling contour configuration."

    fs::remove "$XDG_CONFIG_HOME/contour"
}
