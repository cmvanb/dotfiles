#-------------------------------------------------------------------------------
# Deploy Claude Code configuration
#-------------------------------------------------------------------------------


script_dir=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
base_dir=$(realpath "$script_dir/../..")

source "$base_dir/lib/fs.sh"
source "$base_dir/lib/template.sh"


# Claude Code reads user MCP servers only from its state file, so register them through the CLI.
claude-code::mcp() {
    command -v claude &> /dev/null || return 0
    CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude" claude mcp "$@"
}

claude-code::install() {
    echo "└> Installing Claude Code configuration."

    local src="$base_dir/modules/claude-code/src"

    fs::ensure_directory "$XDG_CONFIG_HOME/claude"
    fs::force_link "$src/settings.json"                  "$XDG_CONFIG_HOME/claude/settings.json"
    fs::force_link "$XDG_CONFIG_HOME/agents/AGENTS.md"   "$XDG_CONFIG_HOME/claude/CLAUDE.md"
    fs::force_link "$XDG_CONFIG_HOME/agents/skills"      "$XDG_CONFIG_HOME/claude/skills"
    fs::force_link "$src/bash/claude-code.sh"            "$XDG_CONFIG_HOME/bash/conf.d/claude-code.sh"
    fs::force_link "$src/fish/claude-code.fish"          "$XDG_CONFIG_HOME/fish/conf.d/claude-code.fish"

    fs::ensure_directory "$XDG_CONFIG_HOME/claude/themes"
    template::render_mako "$src/themes/carbon.mako.json" "$XDG_CONFIG_HOME/claude/themes/carbon.json"

    claude-code::mcp get elevenlabs &> /dev/null \
        || claude-code::mcp add --scope user --transport http elevenlabs https://api.elevenlabs.io/v1/mcp
}

claude-code::uninstall() {
    echo "└> Uninstalling Claude Code configuration."

    fs::remove "$XDG_CONFIG_HOME/claude/settings.json"
    fs::remove "$XDG_CONFIG_HOME/claude/CLAUDE.md"
    fs::remove "$XDG_CONFIG_HOME/claude/skills"
    fs::remove "$XDG_CONFIG_HOME/bash/conf.d/claude-code.sh"
    fs::remove "$XDG_CONFIG_HOME/fish/conf.d/claude-code.fish"
    fs::remove "$XDG_CONFIG_HOME/claude/themes"

    claude-code::mcp remove --scope user elevenlabs &> /dev/null || true
}
