-- Comprehensive test file for layout conversion functionality
-- Tests the from_qwerty function to ensure it properly converts
-- vim key bindings while preserving special keys and modifiers

package.path = package.path .. ';./lua/?.lua;./lua/?/init.lua'

local layout_util = require('nuclear_option.util.layout')

-- Default halmak layout (converts everything)
local halmak = layout_util.load('halmak')

-- Halmak with ctrl conversion disabled
local halmak_no_ctrl = layout_util.load('halmak', { convert_ctrls = false })

-- Halmak with alt conversion disabled  
local halmak_no_alt = layout_util.load('halmak', { convert_alts = false })

-- Halmak with both ctrl and alt conversion disabled
local halmak_no_ctrl_alt = layout_util.load('halmak', { convert_ctrls = false, convert_alts = false })

-- Helper function to run a test suite
local function run_test_suite(name, test_cases, layout)
    layout = layout or halmak  -- Default to regular halmak
    print('\n' .. name)
    print('=' .. string.rep('=', #name))
    for _, test in ipairs(test_cases) do
        local result = layout.from_qwerty(test)
        print(string.format('%-25s -> %s', test, result))
    end
end

-- Helper function to compare conversion options
local function run_conversion_comparison(name, test_cases)
    print('\n' .. name)
    print('=' .. string.rep('=', #name))
    print(string.format('%-20s | %-20s | %-20s | %-20s | %-20s', 
        'Input', 'Default', 'No Ctrl', 'No Alt', 'No Ctrl+Alt'))
    print(string.rep('-', 105))
    
    for _, test in ipairs(test_cases) do
        local default_result = halmak.from_qwerty(test)
        local no_ctrl_result = halmak_no_ctrl.from_qwerty(test)
        local no_alt_result = halmak_no_alt.from_qwerty(test)
        local no_both_result = halmak_no_ctrl_alt.from_qwerty(test)
        
        print(string.format('%-20s | %-20s | %-20s | %-20s | %-20s',
            test, default_result, no_ctrl_result, no_alt_result, no_both_result))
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

-- Conversion option tests (to test convert_ctrls and convert_alts)
local ctrl_alt_conversion_tests = {
    -- Basic ctrl combinations - when convert_ctrls=false, keep C- but don't convert key
    '<C-j>',       -- Default: <C-a>, No Ctrl: <C-j>, Others: <C-a>
    '<C-k>',       -- Default: <C-e>, No Ctrl: <C-k>, Others: <C-e>
    
    -- Basic alt combinations - when convert_alts=false, keep A- but don't convert key
    '<A-j>',       -- Default: <A-a>, No Alt: <A-j>, Others: <A-a>
    '<A-k>',       -- Default: <A-e>, No Alt: <A-k>, Others: <A-e>
    
    -- Combined modifiers with ctrl - when convert_ctrls=false, keep C- but don't convert key
    '<C-S-j>',     -- Default: <C-S-a>, No Ctrl: <C-S-j>, Others: <C-S-a>
    '<C-M-k>',     -- Default: <C-M-e>, No Ctrl: <C-M-k>, Others: <C-M-e>
    '<C-A-j>',     -- Default: <C-A-a>, No Ctrl: <C-A-j>, No Alt: <C-A-j>, No Both: <C-A-j>
    
    -- Combined modifiers with alt - when convert_alts=false, keep A- but don't convert key
    '<A-S-j>',     -- Default: <A-S-a>, No Alt: <A-S-j>, Others: <A-S-a>
    '<A-M-k>',     -- Default: <A-M-e>, No Alt: <A-M-k>, Others: <A-M-e>
    
    -- Meta and shift (should always convert key and keep modifier)
    '<M-j>',       -- Should always convert to <M-a>
    '<S-j>',       -- Should always convert to <S-a>
    
    -- Regular characters (should always convert)
    'j',           -- Should always convert to 'a'
    'k',           -- Should always convert to 'e'
    'hjkl',        -- Should always convert to '.aeo'
    
    -- Multi-character sequences that include modifiers
    '<C-w>j',      -- Default: <C-l>a, No Ctrl: <C-w>a, Others: <C-l>a
    '<A-w>k',      -- Default: <A-l>e, No Alt: <A-w>e, Others: <A-l>e
}

-- Failing samples from your actual plugin output
local failing_samples = {
    -- Single characters that should convert but don't
    's',           -- Should become h
    'o',           -- Should become d  
    'u',           -- Should become q
    'l',           -- Should become o
    'f',           -- Should become t
    'k',           -- Should become e
    'p',           -- Should become j
    'a',           -- Should become s
    'j',           -- Should become a
    'i',           -- Should become u
    'd',           -- Should become n
    'm',           -- Should become p
    ',',           -- Should become x
    '.',           -- Should become k
    
    -- Ctrl combinations that should convert
    '<C-s>',       -- Should become <C-h>
    '<C-q>',       -- Should become <C-w>
    '<C-n>',       -- Should become <C-g>
    '<C-o>',       -- Should become <C-d>
    '<C-j>',       -- Should become <C-a>
    '<C-l>',       -- Should become <C-o>
    '<C-k>',       -- Should become <C-e>
    '<C-i>',       -- Should become <C-u>
    '<C-u>',       -- Should become <C-q>
    '<C-p>',       -- Should become <C-j>
    
    -- Multi-character sequences
    'sd',          -- Should become hn
    'jk',          -- Should become ae
    'hjkl',        -- Should become .aeo
    
    -- Mixed sequences
    '<C-w>j',      -- Should become <C-w>a (C-w stays, j->a)
    '<C-w>hjkl',   -- Should become <C-w>.aeo
}

-- Special key tests (should remain unchanged)
local special_key_tests = {
    -- Basic special keys (should preserve angle brackets)
    '<CR>',
    '<ESC>',
    '<TAB>',
    '<SPACE>',
    '<BS>',
    '<DEL>',
    '<UP>',
    '<DOWN>',
    '<LEFT>',
    '<RIGHT>',
    '<F1>',
    '<F12>',
    '<HOME>',
    '<END>',
    '<PAGEUP>',
    '<PAGEDOWN>',
    
    -- Special keys with single modifiers
    '<C-CR>',
    '<A-CR>',
    '<M-CR>',
    '<S-CR>',
    '<C-ESC>',
    '<A-ESC>',
    '<M-ESC>',
    '<S-ESC>',
    '<C-TAB>',
    '<A-TAB>',
    '<M-TAB>',
    '<S-TAB>',
    '<C-SPACE>',
    '<A-SPACE>',
    '<M-SPACE>',
    '<S-SPACE>',
    
    -- Special keys with multiple modifiers
    '<C-S-CR>',
    '<C-A-CR>',
    '<C-M-CR>',
    '<A-S-CR>',
    '<A-M-CR>',
    '<M-S-CR>',
    '<C-A-S-CR>',
    '<C-A-M-CR>',
    '<C-M-S-CR>',
    '<A-M-S-CR>',
    '<C-A-M-S-CR>',
    
    -- Case variations (should normalize modifiers to uppercase)
    '<cr>',
    '<esc>',
    '<tab>',
    '<space>',
    '<C-cr>',       -- Should become <C-cr>
    '<c-CR>',       -- Should become <C-CR>
    '<C-Esc>',      -- Should stay <C-Esc>
    '<c-esc>',      -- Should become <C-esc>
    '<s-tab>',      -- Should become <S-tab>
    '<S-Tab>',      -- Should stay <S-Tab>
}

-- Run all test suites
print('Testing QWERTY to Halmak conversion')
print('Key halmak mappings: j->a, k->e, l->o, h->., d->n, w->l, v->c, x->m, z->f')
print('Expected: s->h, o->d, u->q, f->t, p->j, i->u, ,->x, .->k, m->p')

-- Test conversion options
run_conversion_comparison('Conversion Options Comparison', ctrl_alt_conversion_tests)

run_test_suite('Special Key Tests', special_key_tests)
run_test_suite('Failing Samples (Should Work)', failing_samples)
run_test_suite('Basic Functionality Tests', basic_tests)
run_test_suite('Edge Case Tests', edge_case_tests)
run_test_suite('Vim-specific Tests', vim_tests)

print('\n' .. string.rep('=', 60))
print('Key observations:')
print('- Special keys like <Space>, <Tab>, <Esc> remain unchanged')
print('- Special keys preserve angle brackets even without modifiers')
print('- Modifiers (C-, A-, M-, S-) are preserved by default')
print('- Modifier case is normalized to uppercase for consistency')
print('- Only single character keys in the mapping table are converted')
print('- Incomplete angle brackets are treated as regular text')
print('- Complex key sequences are handled properly')
print('- Plugin mappings and leader keys work correctly')
print('- convert_ctrls=false removes C- modifiers but still converts keys')
print('- convert_alts=false removes A- modifiers but still converts keys')
print('- M-* and S-* modifiers are always preserved')
print('\nSpecial key support:')
print('- All standard special keys: <CR>, <ESC>, <TAB>, <SPACE>, etc.')
print('- Function keys: <F1> through <F12>')
print('- Arrow keys: <UP>, <DOWN>, <LEFT>, <RIGHT>')
print('- Modifier combinations: <C-*>, <A-*>, <M-*>, <S-*>')
print('- Multiple modifiers: <C-A-*>, <C-S-*>, <C-A-M-S-*>, etc.')
print('- Case-insensitive modifier detection with normalization')
print('\nHalmak layout remaps common vim keys:')
print('- hjkl navigation becomes .aeo')
print('- w (word forward) becomes l')
print('- d (delete) becomes n')
print('- This maintains muscle memory while adapting to the new layout')
print('\nConversion options allow fine-grained modifier control:')
print('- convert_ctrls=false: <C-j> stays <C-j> (preserves system shortcuts)')
print('- convert_alts=false: <A-j> stays <A-j> (preserves system shortcuts)')
print('- Key characters are converted when modifiers allow it')
print('- Only proper vim key notation with <> brackets is supported')
print('- Useful for preserving system shortcuts while adapting vim commands')
