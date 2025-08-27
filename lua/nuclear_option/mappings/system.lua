local system_mappings = {
  ["<C-s>"] = { "<cmd>w<CR>", desc = "Save" },
  ["<C-o>"] = { "<cmd>e<CR>", desc = "Open" },
  ["<C-n>"] = { "<cmd>enew<CR>", desc = "New File" },
  ["<C-q>"] = { "<cmd>q!<CR>", desc = "Force Quit" },
}

local inserts = {
  ["m"] = { "I", desc = "Insert at the beginning of the line" },
  [","] = { "a", desc = "Insert after the cursor" },
  ["."] = { "A", desc = "Insert at the end of the line" }
}

local exit = {
  ["sd"] = { "<Esc>", desc = "Back to normal mode" },
}

return {
  n = vim.tbl_extend("force", system_mappings, inserts, exit),
  v = vim.tbl_extend("force", system_mappings, inserts, exit),
  i = vim.tbl_extend("force", system_mappings, exit),
  o = vim.tbl_extend("force", system_mappings, inserts, exit),
  t = vim.tbl_extend("force", system_mappings, exit),
}