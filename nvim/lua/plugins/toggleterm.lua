return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "ToggleTermToggleAll", "TermExec", "TermSelect", "TermNew" },
    keys = {
      { [[<C-t>]], "<cmd>ToggleTerm<cr>", mode = { "n", "t" }, desc = "Toggle terminal" },
      { "tt", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
      { "ts", "<cmd>TermSelect<cr>", desc = "Select terminal" },
    },
    opts = {
      size = 15,
      direction = "horizontal",
      open_mapping = [[<C-\>]],
      insert_mappings = false,
      terminal_mappings = true,
      start_in_insert = true,
      persist_size = true,
      persist_mode = true,
      close_on_exit = true,
    },
  },
}
