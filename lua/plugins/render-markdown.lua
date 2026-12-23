-- Extends astrocommunity.markdown-and-latex.render-markdown-nvim (see lua/community.lua)
---@type LazySpec
return {
  "MeanderingProgrammer/render-markdown.nvim",
  -- default "hide" conceals the closing fence line, which also hides the mermaid image snacks anchors there
  opts = { code = { border = "thin" } },
}
