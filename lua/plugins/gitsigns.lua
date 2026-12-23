---@type LazySpec
return {
  "lewis6991/gitsigns.nvim",
  opts = function(_, opts)
    -- AstroNvim sets <Leader>gL buffer-locally in on_attach, so wrap it to override afterwards
    local on_attach = opts.on_attach
    opts.on_attach = function(bufnr)
      if on_attach then on_attach(bufnr) end
      vim.keymap.set(
        "n",
        "<Leader>gL",
        function() require("gitsigns").blame() end,
        { buffer = bufnr, desc = "View full file Git blame" }
      )
    end
  end,
}
