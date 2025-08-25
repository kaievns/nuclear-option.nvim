-- lua/nuclear_option/init.lua

local reset_everything = require("nuclear_option.reset")

local M = {}

function M.setup(options)
  options = vim.tbl_deep_extend("force", {
    silent = true,
    noremap = true,
    layout = "qwerty", -- "qwerty" | "halmak"
    nuke_everything = true,
  }, options or {})

  if options.nuke_everything then
    reset_everything()
  end
end

return M
