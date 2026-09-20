return {
  {
    "RaafatTurki/hex.nvim",
    lazy = false,
    main = "hex",
    keys = {
      {
        "<leader>h",
        "<cmd>HexToggle<cr>",
        mode = "n",
        desc = "Toggle hex view",
      },
    },
    opts = {
      dump_cmd = "xxd -g 1 -u",
      assemble_cmd = "xxd -r",
    },
  },
}
