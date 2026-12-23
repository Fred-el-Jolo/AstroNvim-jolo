-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- change colorscheme
    colorscheme = "catppuccin",
    -- AstroUI allows you to easily modify highlight groups easily for any and all colorschemes
    highlights = {
      init = { -- this table overrides highlights in all themes
        -- brighten the "<esc> close / <bs> back / scroll" hints in the which-key popup
        WhichKeySeparator = { fg = "#a8acb2" },
        -- lighter grey current line (catppuccin's #2a2b3c is too dark)
        CursorLine = { bg = "#3a3c4c" },
        -- one text color per markdown heading level: red, peach, yellow, green, blue, mauve
        ["@markup.heading.1.markdown"] = { fg = "#f38ba8", bold = true },
        RenderMarkdownH1 = { fg = "#f38ba8" }, -- heading icon
        ["@markup.heading.2.markdown"] = { fg = "#fab387", bold = true },
        RenderMarkdownH2 = { fg = "#fab387" }, -- heading icon
        ["@markup.heading.3.markdown"] = { fg = "#f9e2af", bold = true },
        RenderMarkdownH3 = { fg = "#f9e2af" }, -- heading icon
        ["@markup.heading.4.markdown"] = { fg = "#a6e3a1", bold = true },
        RenderMarkdownH4 = { fg = "#a6e3a1" }, -- heading icon
        ["@markup.heading.5.markdown"] = { fg = "#89b4fa", bold = true },
        RenderMarkdownH5 = { fg = "#89b4fa" }, -- heading icon
        ["@markup.heading.6.markdown"] = { fg = "#cba6f7", bold = true },
        RenderMarkdownH6 = { fg = "#cba6f7" }, -- heading icon
      },
      astrodark = { -- a table of overrides/changes when applying the astrotheme theme
        -- Normal = { bg = "#000000" },
      },
    },
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
