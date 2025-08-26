-- Simple deepcopy helper function
local function deepcopy(obj)
    if type(obj) ~= 'table' then return obj end
    local copy = {}
    for k, v in pairs(obj) do
        copy[k] = type(v) == 'table' and deepcopy(v) or v
    end
    return copy
end

function load_layout(name, options)
    local definition = require("nuclear_option.layouts." .. name)

    if not definition then
        error("Layout not found: " .. name)
    end

    return init_layout(definition, options)
end

-- Helper function to parse modifiers from a key string
local function parse_modifiers(key_string)
    local modifiers = {}
    local remaining = key_string
    local has_ctrl, has_alt = false, false
    
    -- Extract modifiers in a loop
    while true do
        local found = false
        for _, mod in ipairs({'C-', 'A-', 'M-', 'S-'}) do
            if remaining:upper():sub(1, #mod) == mod then
                table.insert(modifiers, mod)
                if mod == 'C-' then has_ctrl = true end
                if mod == 'A-' then has_alt = true end
                remaining = remaining:sub(#mod + 1)
                found = true
                break
            end
        end
        if not found then break end
    end
    
    return modifiers, remaining, has_ctrl, has_alt
end

-- Helper function to determine if key conversion should be skipped
local function should_skip_conversion(modifiers, convert_ctrls, convert_alts)
    for _, mod in ipairs(modifiers) do
        if mod == 'C-' and not convert_ctrls then return true end
        if mod == 'A-' and not convert_alts then return true end
    end
    return false
end

-- Helper function to convert a single character if possible
local function convert_key_char(key_char, mapping, should_convert)
    if should_convert and #key_char == 1 and mapping[key_char] then
        return mapping[key_char]
    end
    return key_char
end

-- Helper function to format the final key with modifiers
local function format_key(modifiers, key_char, skip_conversion)
    if skip_conversion then
        -- Keep original modifiers and key
        local mod_string = table.concat(modifiers, '')
        if mod_string == '' then
            return #key_char > 1 and '<' .. key_char .. '>' or key_char
        else
            return '<' .. mod_string .. key_char .. '>'
        end
    else
        -- Use converted modifiers and key
        local mod_string = table.concat(modifiers, '')
        if mod_string == '' then
            return #key_char > 1 and '<' .. key_char .. '>' or key_char
        else
            return '<' .. mod_string .. key_char .. '>'
        end
    end
end

-- Helper function to process angle bracket notation
local function process_angle_bracket(qwerty, start_pos, layout, convert_ctrls, convert_alts)
    local close_pos = qwerty:find('>', start_pos)
    if not close_pos then
        -- No closing bracket, treat as regular character
        local char = qwerty:sub(start_pos, start_pos)
        return layout.mapping[char] or char, start_pos + 1
    end
    
    local inner = qwerty:sub(start_pos + 1, close_pos - 1)
    local modifiers, key_char = parse_modifiers(inner)
    local skip_conversion = should_skip_conversion(modifiers, convert_ctrls, convert_alts)
    
    local final_key = convert_key_char(key_char, layout.mapping, not skip_conversion)
    local result = format_key(modifiers, final_key, skip_conversion)
    
    return result, close_pos + 1
end

function init_layout(definition, options)
    local layout = deepcopy(definition)
    
    -- Default options
    options = options or {}
    local convert_ctrls = options.convert_ctrls ~= false  -- Default to true
    local convert_alts = options.convert_alts ~= false    -- Default to true

    layout.from_qwerty = function(qwerty)
        local result = ""
        local i = 1
        
        while i <= #qwerty do
            -- Check for angle bracket notation
            if qwerty:sub(i, i) == '<' then
                local converted, next_pos = process_angle_bracket(qwerty, i, layout, convert_ctrls, convert_alts)
                result = result .. converted
                i = next_pos
            else
                -- Regular character
                local char = qwerty:sub(i, i)
                result = result .. (layout.mapping[char] or char)
                i = i + 1
            end
        end
        
        return result
    end

    return layout
end

return { load = load_layout, init = init_layout }