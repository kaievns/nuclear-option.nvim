local modes = { 'n', 'i', 'v', 'x', 's', 'o', 'c', 't' }

local function all_the_keys()
  local keys = {
    '<Esc>', '<CR>', '<Tab>', '<BS>', '<Space>',
    '<Up>', '<Down>', '<Left>', '<Right>',
    '<Home>', '<End>', '<PageUp>', '<PageDown>',
    '<Insert>', '<Delete>',
    '<C-CR>', '<C-Tab>', '<C-BS>', '<C-Space>',
    '<C-Up>', '<C-Down>', '<C-Left>', '<C-Right>',
    '<C-Home>', '<C-End>', '<C-PageUp>', '<C-PageDown>',
    '<C-Insert>', '<C-Delete>',
    '<S-CR>', '<S-Tab>', '<S-BS>', '<S-Space>',
    '<S-Up>', '<S-Down>', '<S-Left>', '<S-Right>',
    '<S-Home>', '<S-End>', '<S-PageUp>', '<S-PageDown>',
    '<S-Insert>', '<S-Delete>',
    '<A-CR>', '<A-Tab>', '<A-BS>', '<A-Space>',
    '<A-Up>', '<A-Down>', '<A-Left>', '<A-Right>',
    '<A-Home>', '<A-End>', '<A-PageUp>', '<A-PageDown>',
    '<A-Insert>', '<A-Delete>',
  }

  for i = 32, 126 do
    table.insert(keys, string.char(i))
    table.insert(keys, 'S-' .. string.char(i))
    table.insert(keys, 'C-' .. string.char(i))
    table.insert(keys, 'A-' .. string.char(i))
  end

  return keys
end

local function noop_keys_for(mode, keys)
  for _, key in ipairs(keys) do
    vim.keymap.set(mode, key, "<Nop>", { silent = true })
  end
end

local function reset_everything()
  local keys = all_the_keys()

  for _, mode in ipairs(modes) do
    noop_keys_for(mode, keys)
  end
end

return reset_everything
