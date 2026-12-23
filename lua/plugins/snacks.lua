---@type LazySpec
return {
  "folke/snacks.nvim",
  init = function()
    -- herdr hides the outer terminal's name, so snacks can't detect kitty by itself
    if vim.env.HERDR_ENV and vim.env.KITTY_PID then vim.env.SNACKS_KITTY = "1" end
    -- mermaid-cli uses the system Chrome instead of downloading its own
    local chrome = vim.fn.exepath "google-chrome"
    if chrome ~= "" then vim.env.PUPPETEER_EXECUTABLE_PATH = chrome end
  end,
  opts = {
    image = { doc = { enabled = true } }, -- images and mermaid diagrams in markdown (off in AstroNvim)
    picker = {
      -- applies to both "find files" (<Leader>ff) and "find words" (<Leader>fw)
      exclude = {
        "node_modules",
        "dist",
        ".git",
        ".idea",
        "package-lock.json",
        "coverage",
        "libs",
        ".superpowers",
      },
    },
  },
}
