-- lua/nuclear_option/init.lua

local M = {}

function M.setup(options)
  options = vim.tbl_deep_extend("force", {
    silent = true,
    noremap = true,
    layout = "qwerty", -- "qwerty" | "halmak"
    nuke_everything = true,
  }, options or {})
end

return M
