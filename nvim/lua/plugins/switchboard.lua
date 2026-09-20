return {
    {
        "karnull/switchboard.nvim",
        cmd = "Switchboard",
        config = function(_, opts)
            local terminals = require("switchboard.term_actions")
            local original_split = terminals.split_window

            -- Upstream splits reuse the source buffer, duplicating terminal output.
            terminals.split_window = function(command, side, width, height, new_pane, name)
                if not command then
                    return original_split(command, side, width, height, new_pane, name)
                end

                local root = vim.fn.systemlist({ "git", "rev-parse", "--show-toplevel" })
                local cwd = vim.v.shell_error == 0 and root[1] or vim.fn.getcwd()
                local buffer = vim.api.nvim_create_buf(false, true)

                if side == "v" then
                    vim.cmd("rightbelow split")
                    vim.api.nvim_win_set_height(0, math.max(1, math.floor(vim.o.lines * height / 100)))
                else
                    vim.cmd("rightbelow vsplit")
                    vim.api.nvim_win_set_width(0, math.max(1, math.floor(vim.o.columns * width / 100)))
                end

                vim.api.nvim_win_set_buf(0, buffer)
                vim.fn.jobstart(command, { term = true, cwd = cwd })
                vim.cmd("startinsert")
            end

            require("switchboard").setup(opts)
        end,
        opts = {
            local_config = ".switchboard-config",
            notify_missing_project_config = false,
            build_run_config = {
                {
                    extension = { "c", "cpp", "cc", "cxx", "h", "hpp", "hxx" },
                    cd_root = true,
                    commands = {
                        build = "cmake --build ./build",
                    },
                },
            },
        },
        keys = {
            { "<F5>", "<cmd>Switchboard split run<cr>", desc = "Run project", silent = true },
            { "<F6>", "<cmd>Switchboard quickfix build<cr>", desc = "Build project", silent = true },
            { "<F7>", "<cmd>Switchboard vsplit test<cr>", desc = "Test project", silent = true },
        },
    },
}
