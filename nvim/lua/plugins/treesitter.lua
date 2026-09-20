return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local treesitter = require("nvim-treesitter")
      treesitter.setup({})
      treesitter.install({
        "c",
        "cpp",
        "hlsl",
        "glsl",
        "lua",
        "javascript",
        "cmake",
        -- Agentic chat and inline Markdown highlighting.
        "markdown",
        "markdown_inline",
      })

      vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
        group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
        callback = function(event)
          -- Keep normal syntax highlighting when no parser is installed.
          pcall(vim.treesitter.start, event.buf)
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      enable = true,
      max_lines = 0,
      trim_scope = "outer",
      min_window_height = 0,
    },
  },
}
