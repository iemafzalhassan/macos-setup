-- Minimal LazyVim Configuration
-- This avoids conflicts with LazyVim's built-in configurations

return {
  -- Configure LazyVim to use Dracula theme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "dracula",
    },
  },

  -- Enhanced Dracula theme with transparency ONLY
  {
    "Mofiqul/dracula.nvim",
    priority = 1000, -- Load early
    opts = {
      colorscheme = "dracula",
      transparent_bg = true,  -- Enable transparency
      italic_comment = true,
      overrides = {
        -- CRITICAL: Make background transparent
        Normal = { bg = "none" },
        NormalNC = { bg = "none" },
        SignColumn = { bg = "none" },
        LineNr = { bg = "none" },
        CursorLine = { bg = "#44475A" },
        CursorLineNr = { fg = "#FF79C6", bg = "#44475A" },
        
        -- Status line with transparency
        StatusLine = { fg = "#F8F8F2", bg = "#282A36" },
        StatusLineNC = { fg = "#6272A4", bg = "#282A36" },
        
        -- Enhanced colors for better visibility with transparency
        Comment = { fg = "#6272A4", italic = true },
        String = { fg = "#F1FA8C" },
        Number = { fg = "#BD93F9" },
        Boolean = { fg = "#BD93F9" },
        Function = { fg = "#50FA7B" },
        Identifier = { fg = "#8BE9FD" },
        Statement = { fg = "#FF79C6" },
        Type = { fg = "#8BE9FD" },
        Special = { fg = "#FFB86C" },
        PreProc = { fg = "#FF79C6" },
        Constant = { fg = "#BD93F9" },
        
        -- Enhanced search highlighting
        Search = { fg = "#282A36", bg = "#FFB86C" },
        IncSearch = { fg = "#282A36", bg = "#50FA7B" },
        
        -- Enhanced git signs
        GitSignsAdd = { fg = "#50FA7B" },
        GitSignsChange = { fg = "#FFB86C" },
        GitSignsDelete = { fg = "#FF5555" },
        
        -- Additional transparency for UI elements
        Pmenu = { bg = "none" },
        PmenuSel = { bg = "#44475A" },
        PmenuSbar = { bg = "none" },
        PmenuThumb = { bg = "#6272A4" },
        
        -- Tab line transparency
        TabLine = { bg = "none" },
        TabLineFill = { bg = "none" },
        TabLineSel = { bg = "#44475A" },
        
        -- Float windows transparency
        FloatBorder = { bg = "none" },
        NormalFloat = { bg = "none" },
        
        -- Diagnostic transparency
        DiagnosticError = { fg = "#FF5555" },
        DiagnosticWarn = { fg = "#FFB86C" },
        DiagnosticInfo = { fg = "#8BE9FD" },
        DiagnosticHint = { fg = "#50FA7B" },
      },
    },
    config = function(_, opts)
      -- Force transparency settings
      vim.opt.background = "dark"
      vim.opt.termguicolors = true
      
      -- Apply the theme
      require("dracula").setup(opts)
      vim.cmd.colorscheme("dracula")
      
      -- Additional transparency commands
      vim.cmd([[
        hi Normal guibg=NONE ctermbg=NONE
        hi NonText guibg=NONE ctermbg=NONE
        hi LineNr guibg=NONE ctermbg=NONE
        hi SignColumn guibg=NONE ctermbg=NONE
        hi VertSplit guibg=NONE ctermbg=NONE
        hi StatusLine guibg=NONE ctermbg=NONE
        hi StatusLineNC guibg=NONE ctermbg=NONE
        hi TabLine guibg=NONE ctermbg=NONE
        hi TabLineFill guibg=NONE ctermbg=NONE
        hi Pmenu guibg=NONE ctermbg=NONE
        hi PmenuSbar guibg=NONE ctermbg=NONE
        hi FloatBorder guibg=NONE ctermbg=NONE
        hi NormalFloat guibg=NONE ctermbg=NONE
      ]])
    end,
  },

  -- Force-load selected core plugins so they appear as Loaded in :Lazy
  -- (optional; LazyVim normally loads these on-demand for performance)
  { "lewis6991/gitsigns.nvim", lazy = false },
  { "folke/todo-comments.nvim", lazy = false },
  { "stevearc/conform.nvim", lazy = false },
  { "mfussenegger/nvim-lint", lazy = false },
  { "windwp/nvim-ts-autotag", lazy = false },
  { "folke/persistence.nvim", lazy = false },
  { "williamboman/mason.nvim", lazy = false },
  { "williamboman/mason-lspconfig.nvim", lazy = false },
  { "neovim/nvim-lspconfig", lazy = false },

  -- Reduce noise in :Lazy by disabling themes you are not using
  { "catppuccin/nvim", enabled = false },
  { "folke/tokyonight.nvim", enabled = false },

  -- Let LazyVim handle the rest of plugins with its defaults
}
