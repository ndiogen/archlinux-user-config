return {
    {
        "folke/zen-mode.nvim",
        dependencies = {},

        opts = {
            window = {
                backdrop = 0.95,
                width = 200,
            }
        },
        
        keys = {
            {
                "Z",
                function()
                    require("zen-mode").toggle()
                end,
                mode = "n",
                desc = "Toggle Zen mode",
            }
        }
    }
}
