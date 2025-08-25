local system_mappings = {
  ["<C-s>"] = { "<cmd>w<CR>", desc = "Save" },
  ["<C-q>"] = { "<cmd>q!<CR>", desc = "Force Quit" },
}

return {
  n = system_mappings,
  v = system_mappings,
  i = system_mappings,
  o = system_mappings,
  t = system_mappings,
}