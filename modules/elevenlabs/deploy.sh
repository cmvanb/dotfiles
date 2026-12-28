#-------------------------------------------------------------------------------
# Deploy ElevenLabs agent integration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/debug.sh"
source "$base_dir/lib/fs.sh"


elevenlabs::install () {
    debug::assert_dependency jq || return 1
    debug::assert_dependency mpv || return 1

    echo "└> Installing ElevenLabs agent integration."

    local src="$base_dir/modules/elevenlabs/src"

    fs::ensure_directory "$XDG_BIN_HOME"
    fs::force_link "$src/elevenlabs-preview.sh" "$XDG_BIN_HOME/elevenlabs-preview"
}

elevenlabs::uninstall () {
    echo "└> Uninstalling ElevenLabs agent integration."

    fs::remove "$XDG_BIN_HOME/elevenlabs-preview"
}
