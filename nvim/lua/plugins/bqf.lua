return {
  {
    "kevinhwang91/nvim-bqf",
    ft = "qf",
    opts = {
      auto_resize_height = false,
      preview = {
        auto_preview = true,
        border = "rounded",
        win_height = 15,
        win_vheight = 15,
        winblend = 0,
      },
      -- Use sign-based filtering; fzf is not installed.
      func_map = {
        fzffilter = "",
      },
    },
  },
}
