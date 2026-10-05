return {
    {
        "nvimdev/galaxyline.nvim",
        event = "VeryLazy",
        cmd = "StatuslineToggle",
        keys = {
            { "<leader>us", "<cmd>StatuslineToggle<cr>", desc = "Toggle status line" },
        },
        config = function()
            local galaxyline = require("galaxyline")
            local sections = galaxyline.section
            vim.opt.laststatus = 3

            local function text(value)
                return tostring(value or ""):gsub("[\r\n\t]", " ")
            end

            local function component(section, name, provider, highlight)
                table.insert(sections[section], {
                    [name] = { provider = provider, highlight = highlight or "StatusLine" },
                })
            end

            component("left", "Filename", function()
                local name = vim.fn.expand("%:~:.")
                if name == "" then name = "[No Name]" end
                if vim.o.columns < 100 then name = vim.fn.fnamemodify(name, ":t") end
                return " " .. text(name) .. (vim.bo.modified and " [+]" or "")
                    .. (vim.bo.readonly and " [RO]" or "") .. " "
            end, "Directory")

            component("left", "Branch", function()
                local branch = vim.b.gitsigns_head
                return branch and branch ~= "" and ("  " .. text(branch) .. " ") or ""
            end, "Identifier")

            component("left", "CMakePreset", function()
                -- Statusline redraws must not trigger lazy-loading cmake-tools.
                local cmake = package.loaded["cmake-tools"]
                if type(cmake) ~= "table" then return "" end
                local ok, preset = pcall(cmake.get_configure_preset)
                if not ok or not preset or preset == "" then return "" end
                -- Escape statusline control characters in preset names.
                return " CMake: " .. text(preset):gsub("%%", "%%%%") .. " "
            end, "Special")

            component("left", "GitChanges", function()
                local status = vim.b.gitsigns_status_dict or {}
                local changes = {}
                for _, item in ipairs({ { "added", "+" }, { "changed", "~" }, { "removed", "-" } }) do
                    local count = status[item[1]] or 0
                    if count > 0 then changes[#changes + 1] = item[2] .. count end
                end
                return #changes > 0 and (" " .. table.concat(changes, " ") .. " ") or ""
            end)

            for _, item in ipairs({
                { "ERROR", "E", "DiagnosticError" },
                { "WARN", "W", "DiagnosticWarn" },
                { "INFO", "I", "DiagnosticInfo" },
                { "HINT", "H", "DiagnosticHint" },
            }) do
                component("left", "Diagnostics" .. item[1], function()
                    local count = vim.diagnostic.count(0)[vim.diagnostic.severity[item[1]]] or 0
                    return count > 0 and (" " .. item[2] .. ":" .. count .. " ") or ""
                end, item[3])
            end

            component("right", "Blame", function()
                if not vim.b.gitsigns_blame_line_dict then return "" end
                local blame = text(vim.b.gitsigns_blame_line)
                if blame == "" then return "" end
                local limit = math.min(48, math.max(12, math.floor(vim.o.columns / 4)))
                if vim.fn.strchars(blame) > limit then
                    blame = vim.fn.strcharpart(blame, 0, limit - 1) .. "…"
                end
                return " " .. blame .. " │"
            end, "Comment")

            component("right", "Lsp", function()
                if vim.o.columns < 140 then return "" end
                local names = {}
                for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                    names[#names + 1] = client.name
                end
                table.sort(names)
                return #names > 0 and (" LSP: " .. text(table.concat(names, ",")) .. " ") or ""
            end, "Special")

            component("right", "Filetype", function()
                return vim.o.columns >= 100 and vim.bo.filetype ~= "" and (" " .. vim.bo.filetype .. " ") or ""
            end)

            component("right", "Position", function()
                return string.format(" %d:%d  %d%% ", vim.fn.line("."), vim.fn.virtcol("."),
                    math.floor(vim.fn.line(".") / vim.fn.line("$") * 100))
            end)

            vim.api.nvim_create_user_command("StatuslineToggle", function()
                vim.opt.laststatus = vim.o.laststatus == 0 and 3 or 0
                vim.cmd.redrawstatus()
            end, { desc = "Toggle Galaxyline visibility" })

            galaxyline.galaxyline_augroup()
            galaxyline.load_galaxyline()

            vim.api.nvim_create_autocmd("DiagnosticChanged", {
                group = vim.api.nvim_create_augroup("StatuslineDiagnostics", { clear = true }),
                callback = function()
                    vim.cmd.redrawstatus()
                end,
            })

            -- Refresh asynchronous blame and CMake preset changes.
            local timer = vim.uv.new_timer()
            timer:start(1000, 1000, vim.schedule_wrap(function()
                if vim.o.laststatus ~= 0 then vim.cmd.redrawstatus() end
            end))
            vim.api.nvim_create_autocmd("VimLeavePre", {
                once = true,
                callback = function()
                    timer:stop()
                    timer:close()
                end,
            })
        end,
    },
}
