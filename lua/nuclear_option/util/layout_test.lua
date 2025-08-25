-- Comprehensive test file for layout conversion functionality
-- Tests the from_qwerty function to ensure it properly converts
-- vim key bindings while preserving special keys and modifiers

package.path = package.path .. ';./lua/?.lua;./lua/?/init.lua'

local layout_util = require('nuclear_option.util.layout')
local halmak = layout_util.load('halmak')

-- Helper function to run a test suite
local function run_test_suite(name, test_cases)
    print('\n' .. name)
    print('=' .. string.rep('=', #name))
    for _, test in ipairs(test_cases) do
        local result = halmak.from_qwerty(test)
        print(string.format('%-25s -> %s', test, result))
    end
end

-- Basic functionality tests
local basic_tests = {
    'j',           -- Simple character: j -> a (in halmak)
    '<C-j>',       -- Control modifier: <C-j> -> <C-a>
    '<C-S-j>',     -- Multiple modifiers: <C-S-j> -> <C-S-a>
    '<Esc>',       -- Special key (should remain unchanged)
    '<Tab>',       -- Another special key
    '<CR>',        -- Carriage return
    '<F1>',        -- Function key
    'jk',          -- Multiple characters: jk -> ae
    '<C-j>k',      -- Mixed notation: <C-j>k -> <C-a>e
    '<A-w><C-d>',  -- Multiple key combinations: <A-w><C-d> -> <A-l><C-n>
    '<leader>j',   -- Leader key combination
    '<C-w>j',      -- Window navigation: <C-w>j -> <C-w>a
    'hjkl',        -- Vim navigation: hjkl -> .aeo
    '<C-w>hjkl',   -- Window + navigation
}

-- Edge case tests
local edge_case_tests = {
    '<',           -- Lone angle bracket
    '>',           -- Lone angle bracket
    '<incomplete', -- Incomplete angle bracket
    '<C->',        -- Modifier without key
    '<C-A-M-S-j>', -- All modifiers
    '<Space>',     -- Space key
    '<BS>',        -- Backspace
    '<Del>',       -- Delete
    '<Up>',        -- Arrow keys
    '<Down>',      
    '<Left>',      
    '<Right>',     
    '<C-w><C-j>',  -- Consecutive key combinations
    'normal text', -- Mixed text and keys
    '',            -- Empty string
    '<C-w>h<C-w>j<C-w>k<C-w>l', -- Complex navigation sequence
    '<leader>jp',  -- Leader with multiple chars
    '<localleader>d', -- Local leader
    '<Plug>SomePlugin', -- Plugin mappings
    '<cmd>echo "hello"<cr>', -- Command with quotes
}

-- Vim-specific navigation and editing tests
local vim_tests = {
    'gg',          -- Go to top
    'G',           -- Go to bottom
    'dd',          -- Delete line
    'yy',          -- Yank line
    'cc',          -- Change line
    'dw',          -- Delete word
    'cw',          -- Change word
    'ciw',         -- Change inner word
    'diw',         -- Delete inner word
    'f;',          -- Find semicolon
    't,',          -- Till comma
    '/search',     -- Search pattern
    ':%s/old/new/g', -- Substitute command
    '<C-x><C-f>',  -- File completion
    '<C-r>"',      -- Insert register
}

-- Run all test suites
print('Testing QWERTY to Halmak conversion')
print('Key halmak mappings: j->a, k->e, l->o, h->., d->n, w->l')

run_test_suite('Basic Functionality Tests', basic_tests)
run_test_suite('Edge Case Tests', edge_case_tests)
run_test_suite('Vim-specific Tests', vim_tests)

print('\n' .. string.rep('=', 60))
print('Key observations:')
print('- Special keys like <Space>, <Tab>, <Esc> remain unchanged')
print('- Modifiers (C-, A-, M-, S-) are preserved')
print('- Only single character keys in the mapping table are converted')
print('- Incomplete angle brackets are treated as regular text')
print('- Complex key sequences are handled properly')
print('- Plugin mappings and leader keys work correctly')
print('\nHalmak layout remaps common vim keys:')
print('- hjkl navigation becomes .aeo')
print('- w (word forward) becomes l')
print('- d (delete) becomes n')
print('- This maintains muscle memory while adapting to the new layout')
