return {
    {
        "kdheepak/lazygit.nvim",
        cmd = {
            "LazyGit",
            "LazyGitConfig",
            "LazyGitCurrentFile",
            "LazyGitFilter",
            "LazyGitFilterCurrentFile",
        },
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<A-G>", "<cmd>LazyGit<cr>", desc = "Open LazyGit" }
        },
        init = function()
            vim.g.lazygit_floating_window_scaling_factor = 0.9
            vim.g.lazygit_floating_window_winblend = 0
            vim.g.lazygit_floating_window_use_plenary = 1
        end,
    },
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        cmd = "Gitsigns",
        keys = {
        },
        opts = {
            signcolumn = true,
            numhl = true,
            linehl = false,
            current_line_blame = true,
            current_line_blame_opts = {
                virt_text = false,
                delay = 300,
            },
            current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
        },
    },
}
