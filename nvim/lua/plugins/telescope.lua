return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-file-browser.nvim",
      "octarect/telescope-menu.nvim",
      "ahmedkhalf/project.nvim",
    },
    keys = {
      { "sq", "<cmd>Telescope quickfix<cr>", desc = "Search quickfix list" },
      { "sf", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "sF", "<cmd>Telescope file_browser<cr>", desc = "Browse files" },
      { "sg", "<cmd>Telescope live_grep<cr>", desc = "Search text" },
      {
        "sG",
        function()
          local selection = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {
            type = vim.fn.mode(),
            exclusive = vim.o.selection == "exclusive",
          })
          local escape = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
          vim.api.nvim_feedkeys(escape, "nx", false)
          require("telescope.builtin").live_grep({
            default_text = table.concat(selection, " "),
            additional_args = { "--fixed-strings" },
          })
        end,
        mode = "x",
        desc = "Search selected text",
      },
      { "sG", "<cmd>Telescope grep_string<cr>", desc = "Search word under cursor" },
      { "sc", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Search current buffer" },
      { "sr", "<cmd>Telescope lsp_references<cr>", desc = "Find references" },
      { "ss", "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Find workspace symbols" },
      { "<Tab>", "<cmd>Telescope buffers<cr>", desc = "Switch buffer" },
      { "<C-p>", "<cmd>Telescope menu project<cr>", desc = "Project menu" },
      { "<C-Home>", "<cmd>Telescope projects<cr>", desc = "Find projects" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")

      require("project_nvim").setup({})

      telescope.setup({
        defaults = {
          file_previewer = require("telescope.previewers").vim_buffer_cat.new,
          grep_previewer = require("telescope.previewers").vim_buffer_vimgrep.new,
          qflist_previewer = require("telescope.previewers").vim_buffer_qflist.new,
          set_env = { COLORTERM = "truecolor" },
          winblend = 8,
          vimgrep_arguments = {
            "rg",
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
          },
          mappings = {
            i = {
              ["<Esc>"] = actions.close,
              ["<C-q>"] = actions.send_to_qflist,
            },
          },
        },
        pickers = {
          buffers = {
            sort_lastused = true,
            theme = "dropdown",
            previewer = false,
            mappings = {
              i = { ["<C-d>"] = actions.delete_buffer },
            },
          },
          find_files = {
            previewer = false,
            theme = "dropdown",
          },
        },
        extensions = {
          file_browser = { hijack_netrw = true },
          menu = {
            project = {
              items = {
                { "Build (F6)", "Switchboard bind build" },
                { "Run (F5)", "Switchboard bind run" },
                { "Test (F7)", "Switchboard bind test" },
                { "CMake: generate", "Switchboard bind generate" },
                { "CMake: clean", "Switchboard bind clean" },
                { "CMake: select configure preset (F8)", "CMakeSelectConfigurePreset" },
                { "CMake: select build preset", "CMakeSelectBuildPreset" },
                { "CMake: select test preset", "CMakeSelectTestPreset" },
                { "CMake: select build target", "CMakeSelectBuildTarget" },
                { "CMake: select launch target", "CMakeSelectLaunchTarget" },
                { "CMake: stop build", "Switchboard bind stop" },
                { "CMake: stop running program", "CMakeStopRunner" },
              },
            },
          },
        },
      })

      telescope.load_extension("file_browser")
      telescope.load_extension("projects")
      telescope.load_extension("menu")
    end,
  },
}
