-- Extends astrocommunity.git.diffview-nvim (see lua/community.lua)
---@type LazySpec
return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewFileHistory", "DiffviewClose" },
  keys = {
    { "<Leader>gv", "<Cmd>DiffviewOpen<CR>", desc = "Diffview (status / merge)" },
    { "<Leader>gh", "<Cmd>DiffviewFileHistory %<CR>", desc = "File history" },
    { "<Leader>gh", ":DiffviewFileHistory<CR>", mode = "x", desc = "Line history" },
    { "<Leader>gH", "<Cmd>DiffviewFileHistory<CR>", desc = "Branch history" },
    {
      "<Leader>gm",
      function()
        vim.ui.input({ prompt = "Compare HEAD with (merge-base): ", default = "main" }, function(ref)
          if ref and ref ~= "" then vim.cmd("DiffviewOpen " .. ref .. "...HEAD") end
        end)
      end,
      desc = "Diff branch vs HEAD",
    },
  },
  opts = function()
    local actions = require("diffview.actions")
    -- default conflict navigation is [x / ]x, awkward on AZERTY
    local conflict_nav = {
      { "n", "[x", false },
      { "n", "]x", false },
      { "n", "<Leader>cp", actions.prev_conflict, { desc = "Previous conflict" } },
      { "n", "<Leader>cn", actions.next_conflict, { desc = "Next conflict" } },
    }
    return {
      keymaps = { view = conflict_nav, file_panel = conflict_nav },
    }
  end,
}
