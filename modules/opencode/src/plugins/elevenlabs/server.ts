import { Plugin } from "@opencode/plugin"
import { spawn } from "node:child_process"

// Agents call this tool to present results; status checks stay silent.
const reviewTool = "elevenlabs_creative_show_flow_results"

export default Plugin.define({
  id: "dotfiles.elevenlabs",
  async setup(ctx) {
    await ctx.tool.hook("execute.after", (event) => {
      if (event.status !== "completed" || event.tool !== reviewTool) return
      const preview = spawn("elevenlabs-preview", { stdio: ["pipe", "ignore", "ignore"] })
      preview.on("error", (error) => console.error("elevenlabs-preview failed", error))
      preview.stdin.end(JSON.stringify(event.result))
    })
  },
})
