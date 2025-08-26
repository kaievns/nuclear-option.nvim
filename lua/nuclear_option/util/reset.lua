local function noop_keys_for(mode, keys)
  for _, key in ipairs(keys) do
    vim.keymap.set(mode, key, "<Nop>", { silent = true, noremap = true })
  end
end

local function reset_everything()
  -- Printable characters - only reset in normal and visual modes
  local printable_chars = {}
  for i = 32, 126 do
    if string.char(i) == ':' then
      goto continue
    end

    table.insert(printable_chars, string.char(i))
    -- Use proper angle bracket syntax for modifiers
    table.insert(printable_chars, '<C-' .. string.char(i) .. '>')
    table.insert(printable_chars, '<A-' .. string.char(i) .. '>')
    
    ::continue::
  end

  -- Only reset in normal and visual modes to be safe
  local safe_modes = { 'n', 'v', 'x' }
  
  for _, mode in ipairs(safe_modes) do
    noop_keys_for(mode, printable_chars)
  end
end

return reset_everything
