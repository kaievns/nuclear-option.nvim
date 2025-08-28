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

  -- buffer navigation
  ["<C-u>"] = { ":bprevious<CR>", desc = "Buffer Left" },
  ["<C-o>"] = { ":bnext<CR>", desc = "Buffer Right" },

  -- jump list navigation (for going back/forward across buffers)
  ["<C-p>"] = { "<C-o>", desc = "Jump Back" },
  ["<C-;>"] = { "<C-^>", desc = "Toggle between last two buffers" },

  -- words navigation
  ["a"] = {"b", desc = "Back to beginning of the previous word"},
  ["s"] = {"ge", desc = "Back to end of the previous word"},
  ["d"] = {"w", desc = "Forward to beginning of the next word"},
  ["f"] = {"e", desc = "Forward to end of the next word"},
  ["A"] = {"B", desc = "Back to beginning of the previous WORD"},
  ["S"] = {"gE", desc = "Back to end of the previous WORD"},
  ["D"] = {"W", desc = "Forward to beginning of the next WORD"},
  ["F"] = {"E", desc = "Forward to end of the next WORD"},

  -- paragraphs / sentences
  -- ["<C-a>"] = { "{" , desc = "Previous paragraph" },
  -- ["<C-s>"] = { "(", desc = "Previous sentence" },
  -- ["<C-d>"] = { ")", desc = "Next sentence" },
  -- ["<C-f>"] = { "}", desc = "Next paragraph" },

  -- search
  ["/"] = { "/", desc = "Search" },
  ["?"] = { "?", desc = "Search backward" }
}

return {
  n = mappings,
  v = mappings,
  o = mappings,
}