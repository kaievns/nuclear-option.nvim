local mappings = {
    -- standard cursor navigation
    ["j"] = { "h", desc = "Left"},
    ["l"] = { "l", desc = "Right"},
    ["k"] = { "j", desc = "Down"},
    ["i"] = { "k", desc = "Up"},
    ["u"] = { "^", desc = "Beginning of the line" },
    ["o"] = { "$", desc = "End of the line" },
    ["p"] = { "<C-u>zz", desc = "Page up" },
    [";"] = { "<C-d>zz", desc = "Page down" },

    -- panels navigation
    ["<C-j>"] = { "<C-w>h", desc = "Panel Left" },
    ["<C-k>"] = { "<C-w>j", desc = "Panel Down" },
    ["<C-i>"] = { "<C-w>k", desc = "Panel Up" },
    ["<C-l>"] = { "<C-w>l", desc = "Panel Right" },
}

return {
    n = mappings,
    v = mappings,
    o = mappings,
}