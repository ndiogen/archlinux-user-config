return {
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },

        opts = {
            view = {
                float = {
                    enable = false,
                },
            },
            renderer = {
                group_empty = false
            }
        },
        
        keys = {
            {
                "<C-n>",
                function()
                    require("nvim-tree.api").tree.toggle({ focus = false })
                end,
                mode = "n",
                desc = "Toggle tree without focus",
            },
            {
                "<C-N>",
                function()
                   require("nvim-tree.api").tree.toggle({ focus = true })
                end,
                mode = "n",
                desc = "Toggle tree with focus",
            },
        }
    }
}
