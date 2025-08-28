-- lua/nuclear_option/init.lua
local reset_everything = require("nuclear_option.util.reset")
local layouts = require("nuclear_option.util.layout")
local remap = require("nuclear_option.util.mapper")

local system_mappings = require("nuclear_option.mappings.system")
local navigation_mappings = require("nuclear_option.mappings.navigation")
local editing_mappings = require("nuclear_option.mappings.editing")
local programming_mappings = require("nuclear_option.mappings.programming")

local M = {}

function M.setup(options)
  -- Guard against empty options - don't initialize if no options provided
  -- i don't know why but vim calls this method with empty options sometimes
  if not options or type(options) ~= "table" or vim.tbl_isempty(options) then
    -- print("⚠️  Nuclear Option: No options provided, skipping initialization")
    return M
  end
  
  options = vim.tbl_deep_extend("force", {
    silent = true,
    noremap = true,
    layout = "qwerty", -- "qwerty" | "halmak" ... or a definition table
    nuke_everything = true,
    convert_ctrls = false, -- Convert Ctrl key combinations from QWERTY to the selected layout
    convert_alts = false -- Convert Alt key combinations from QWERTY to the selected layout
  }, options)

  if options.nuke_everything then
    reset_everything()
  end

  if type(options.layout) == "string" then
    layout = layouts.load(options.layout, options)
  else
    layout = layouts.init(options.layout, options)
  end

  local function remap_all()
    remap(layout, system_mappings)
    remap(layout, navigation_mappings)
    remap(layout, programming_mappings)
    remap(layout, editing_mappings)
  end

  vim.defer_fn(remap_all, 200)  -- Delay remapping to ensure it overrides other plugins

  return M
end

return M