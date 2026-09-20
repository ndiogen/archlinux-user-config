return {
    {
        "carlos-algms/agentic.nvim",
        opts = {
            provider = "codex-acp",
            acp_providers = {
                ["codex-acp"] = {
                    env = {
                        -- Manual review of provider approval requests. In this
                        -- adapter, "read-only" still permits workspace writes.
                        INITIAL_AGENT_MODE = "read-only",
                    }
                },
                ["copilot-acp"] = {
                    command = "copilot",
                    args = { "--acp", "--stdio" },
                },
            },
            hooks = {
                on_request_permission = function(data)
                    -- Keep approvals scoped to one request. This cannot force
                    -- providers to ask about operations they already permit.
                    data.request.options = vim.tbl_filter(function(option)
                        return option.kind ~= "allow_always"
                    end, data.request.options)
                end,
            },
        },
        keys = {
            {
                "<A-s>",
                function() require("agentic").switch_provider() end,
                mode = "n",
                desc = "Switch Agentic provider",
            },
            {
                "<A-c>",
                function() require("agentic").toggle() end,
                mode = "n",
                desc = "Toggle Agentic chat",
            },
            {
                "<A-r><A-c>",
                function() require("agentic").add_selection_or_file_to_context() end,
                mode = { "n", "x" },
                desc = "Add file or selection to Agentic context",
            },
        },
    },
}
