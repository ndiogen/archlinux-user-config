return {
    {
        "josstei/whisk.nvim",
        event = "VeryLazy",
        init = function()
            -- Let lazy.nvim call setup once with the options below.
            vim.g.whisk_auto_setup = 0
        end,
        opts = {
            cursor = {
                duration = 100,
                easing = "ease-out",
                enabled = true,
            },
            scroll = {
                duration = 100,
                easing = "ease-in-out",
                enabled = true,
            },
        },
    },
}
