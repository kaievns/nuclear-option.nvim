local mappings = {
  ["z"] = { "u", desc = "Undo" },
  ["Z"] = { "<C-r>", desc = "Redo" },
  ["x"] = { "d", desc = "Delete" },
  ["c"] = { "y", desc = "Copy" },
  ["v"] = { "p", desc = "Paste" },
  ["r"] = { "c", desc = "Change" },

  ["J"] = { "<S-h>", desc = "Select left" },
  ["L"] = { "<S-l>", desc = "Select right" },
  ["I"] = { "<S-k>", desc = "Select up" },
  ["K"] = { "<S-j>", desc = "Select down" },
  ["U"] = { "v^", desc = "Select to beginning of the line" },
  ["O"] = { "v$", desc = "Select to end of the line" },
  ["P"] = { "v<C-u>", desc = "Select half page up" },
  [":"] = { "v<C-d>", desc = "Select half page down" }
}

local standards = {
  ["<C-a>"] = { "ggVG", desc = "Select All" },
  ["<C-z>"] = { "u", desc = "Undo" },
  ["<C-S-z>"] = { "<C-r>", desc = "Redo" },
  ["<C-c>"] = { "y", desc = "Copy"},
  ["<C-x>"] = { "d", desc = "Cut" },
  ["<C-v>"] = { "p", desc = "Paste" },

  ["<C-/>"] = { "<C-/>", desc = "Toggle comment" }
}

return {
    n = vim.tbl_extend("force", mappings, standards, {
      ["<CR>"] = { "o", desc = "Open line below" },
      ["<S-CR>"] = { "O", desc = "Open line above" }
    }),
    v = vim.tbl_extend("force", mappings, standards),
    o = vim.tbl_extend("force", mappings, standards),
    i = standards
}