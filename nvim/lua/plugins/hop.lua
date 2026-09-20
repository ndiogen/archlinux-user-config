local function hint(kind, direction)
  return function()
    local hop = require("hop")
    local directions = require("hop.hint").HintDirection

    hop[kind]({
      direction = directions[direction],
      current_line_only = false,
    })
  end
end

return {
  {
    "smoka7/hop.nvim", -- Use your existing Hop repository if different.
    opts = {},

    keys = {
      {
        "<A-j>",
        hint("hint_lines", "AFTER_CURSOR"),
        mode = "",
        desc = "Hop to line after cursor",
      },
      {
        "<A-k>",
        hint("hint_lines", "BEFORE_CURSOR"),
        mode = "",
        desc = "Hop to line before cursor",
      },
      {
        "<A-w>",
        hint("hint_words", "AFTER_CURSOR"),
        mode = "",
        desc = "Hop to word after cursor",
      },
      {
        "<A-b>",
        hint("hint_words", "BEFORE_CURSOR"),
        mode = "",
        desc = "Hop to word before cursor",
      },
      {
        "<A-p>",
        function()
          require("hop").hint_patterns()
        end,
        mode = "",
        desc = "Hop to pattern",
      },
    },
  },
}
