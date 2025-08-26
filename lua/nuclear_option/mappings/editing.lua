local mappings = {
    ["z"] = { "u", desc = "Undo" },
    ["Z"] = { "U", desc = "Redo" },
    ["x"] = { "d", desc = "Delete" },
    ["c"] = { "y", desc = "Copy" },
    ["v"] = { "p", desc = "Paste" },
    ["r"] = { "c", desc = "Change" },

    ["S-j"] = { "<S-h>", desc = "Select left" },
    ["S-l"] = { "<S-l>", desc = "Select right" },
    ["S-i"] = { "<S-k>", desc = "Select up" },
    ["S-k"] = { "<S-j>", desc = "Select down" },
    ["S-u"] = { "", desc = "Select to beginning of the line" },
    ["S-o"] = { "", desc = "Select to end of the line" },
    ["S-p"] = { "", desc = "Select half page up" },
    ["S-;"] = { "", desc = "Select half page down" }
}

local standards = {
  ["<C-a>"] = { "ggVG", desc = "Select All" },
  ["<C-z>"] = { "u", desc = "Undo" },
  ["<C-S-z>"] = { "U", desc = "Redo" },
  ["<C-c>"] = { "y", desc = "Copy"},
  ["<C-x>"] = { "d", desc = "Cut" },
  ["<C-v>"] = { "p", desc = "Paste" },

  ["<C-/>"] = { "<C-/>", desc = "Toggle comment" }
}

return {
    n = vim.tbl_extend("force", mappings, standards),
    v = vim.tbl_extend("force", mappings, standards),
    o = vim.tbl_extend("force", mappings, standards),
    i = standards
}