local mappings = {
  ["z"] = { "u", desc = "Undo" },
  ["Z"] = { "<C-r>", desc = "Redo" },
  ["x"] = { "d", desc = "Delete" },
  ["c"] = { "y", desc = "Copy" },
  ["v"] = { "p", desc = "Paste" },
  ["d"] = { "c", desc = "Change" },
  ["s"] = { "r", desc = "Replace" }
}

local standards = {
  ["<C-a>"] = { "ggVG", desc = "Select All" },
  ["<C-z>"] = { "u", desc = "Undo" },
  ["<C-S-z>"] = { "<C-r>", desc = "Redo" },
  ["<C-c>"] = { "y", desc = "Copy"},
  ["<C-x>"] = { "d", desc = "Cut" },
  ["<C-v>"] = { "p", desc = "Paste" },
}

return {
    n = vim.tbl_extend("force", mappings, standards, {
      ["<CR>"] = { "o", desc = "Open line below" },
      ["<C-CR>"] = { "O", desc = "Open line above" },
      -- Selection mappings (start selection from normal mode)
      ["J"] = { "vh", desc = "Select left" },
      ["L"] = { "vl", desc = "Select right" },
      ["I"] = { "vk", desc = "Select up" },
      ["K"] = { "vj", desc = "Select down" },
      ["U"] = { "v^", desc = "Select to beginning of line" },
      ["O"] = { "v$", desc = "Select to end of line" },
      ["P"] = { "v<C-u>", desc = "Select half page up" },
      [":"] = { "v<C-d>", desc = "Select half page down" }
    }),
    v = vim.tbl_extend("force", mappings, standards, {
      -- Selection mappings (extend selection in visual mode)
      ["J"] = { "h", desc = "Extend selection left" },
      ["L"] = { "l", desc = "Extend selection right" },
      ["I"] = { "k", desc = "Extend selection up" },
      ["K"] = { "j", desc = "Extend selection down" },
      ["U"] = { "^", desc = "Extend to beginning of line" },
      ["O"] = { "$", desc = "Extend to end of line" },
      ["P"] = { "<C-u>", desc = "Extend half page up" },
      [":"] = { "<C-d>", desc = "Extend half page down" },
      ["<Tab>"] = { ">gv", desc = "Indent keep selection" },
      ["<S-Tab>"] = { "<gv", desc = "Outdent keep selection" }
    }),
    o = vim.tbl_extend("force", mappings, standards),
    i = standards
}