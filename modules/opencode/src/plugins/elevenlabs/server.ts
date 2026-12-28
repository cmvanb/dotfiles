import { Plugin } from "@opencode/plugin"
import { spawn } from "node:child_process"

// MCP tools are named <server>_<tool>, so this matches the "elevenlabs" server in opencode.json.
const prefix = "elevenlabs_"

export default Plugin.define({
  id: "dotfiles.elevenlabs",
  async setup(ctx) {
    await ctx.tool.hook("execute.after", (event) => {
      if (event.status !== "completed" || !event.tool.startsWith(prefix)) return
      const preview = spawn("elevenlabs-preview", { stdio: ["pipe", "ignore", "ignore"] })
      preview.on("error", (error) => console.error("elevenlabs-preview failed", error))
      preview.stdin.end(JSON.stringify(event.result))
    })
  },
})
