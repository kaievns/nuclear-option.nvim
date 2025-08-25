-- lua/nuclear_option/init.lua

local reset_everything = require("nuclear_option.reset")
local layouts = require("nuclear_option.layout")

local M = {}

function M.setup(options)
  options = vim.tbl_deep_extend("force", {
    silent = true,
    noremap = true,
    layout = "qwerty", -- "qwerty" | "halmak" ... or a definition table
    nuke_everything = true,
  }, options or {})

  if options.nuke_everything then
    reset_everything()
  end

  if type(options.layout) == "string" then
    layout = layouts.load(options.layout)
  else
    layout = layouts.init(options.layout)
  end

  

  return M
end
