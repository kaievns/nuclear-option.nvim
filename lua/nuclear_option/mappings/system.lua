local system_mappings = {
  ["<C-a>"] = { "ggVG", desc = "Select All" },
  ["<C-z>"] = { "u", desc = "Undo" },
  ["<C-S-z>"] = { "U", desc = "Redo" },
  ["<C-c>"] = { "y", desc = "Copy"},
  ["<C-x>"] = { "d", desc = "Cut" },
  ["<C-v>"] = { "p", desc = "Paste" },
  ["<C-s>"] = { "<cmd>w<CR>", desc = "Save" },
  ["<C-o>"] = { "<cmd>e<CR>", desc = "Open" },
  ["<C-n>"] = { "<cmd>enew<CR>", desc = "New File" },
  ["<C-q>"] = { "<cmd>q!<CR>", desc = "Force Quit" },
}

return {
  n = system_mappings,
  v = system_mappings,
  i = system_mappings,
  o = system_mappings,
  t = system_mappings,
}