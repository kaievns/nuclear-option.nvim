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

function init_layout(definition, options)
    local layout = deepcopy(definition)
    
    -- Default options
    options = options or {}
    local convert_ctrls = options.convert_ctrls ~= false  -- Default to true
    local convert_alts = options.convert_alts ~= false    -- Default to true

    layout.from_qwerty = function(qwerty)
        -- Handle vim key notation
        local result = ""
        local i = 1
        
        while i <= #qwerty do
            -- Check for angle bracket notation (e.g., <C-j>, <Esc>, <Tab>)
            if qwerty:sub(i, i) == '<' then
                local close_pos = qwerty:find('>', i)
                if close_pos then
                    local key_notation = qwerty:sub(i, close_pos)
                    local inner = qwerty:sub(i + 1, close_pos - 1)
                    
                    -- Check if it contains modifiers
                    local modifiers = ""
                    local key_char = inner
                    local has_ctrl = false
                    local has_alt = false
                    
                    -- Extract modifiers (C-, A-, M-, S- and their combinations)
                    -- Handle case-insensitive matching
                    while true do
                        local found_modifier = false
                        for _, mod in ipairs({'C-', 'A-', 'M-', 'S-'}) do
                            local key_start = key_char:sub(1, #mod):upper()
                            if key_start == mod then
                                if mod == 'C-' then has_ctrl = true end
                                if mod == 'A-' then has_alt = true end
                                modifiers = modifiers .. mod  -- Always use uppercase
                                key_char = key_char:sub(#mod + 1)
                                found_modifier = true
                                break
                            end
                        end
                        if not found_modifier then break end
                    end
                    
                    -- Check if we should skip conversion of the modifiers themselves
                    local final_modifiers = ""
                    local should_convert_key = true
                    
                    for _, mod in ipairs({'C-', 'A-', 'M-', 'S-'}) do
                        if modifiers:find(mod, 1, true) then
                            if mod == 'C-' and not convert_ctrls then
                                -- Keep this modifier, but don't convert the key
                                final_modifiers = final_modifiers .. mod
                                should_convert_key = false
                            elseif mod == 'A-' and not convert_alts then
                                -- Keep this modifier, but don't convert the key
                                final_modifiers = final_modifiers .. mod
                                should_convert_key = false
                            else
                                -- Include this modifier and allow key conversion
                                final_modifiers = final_modifiers .. mod
                            end
                        end
                    end
                    
                    -- Convert the key character only if allowed
                    local final_key = key_char
                    if should_convert_key and #key_char == 1 and layout.mapping[key_char] then
                        final_key = layout.mapping[key_char]
                    end
                    
                    -- Construct the final result
                    if final_modifiers == "" then
                        -- For special keys (multi-character) without modifiers, preserve angle brackets
                        if #key_char > 1 then
                            result = result .. '<' .. final_key .. '>'
                        else
                            result = result .. final_key
                        end
                    else
                        result = result .. '<' .. final_modifiers .. final_key .. '>'
                    end
                    
                    i = close_pos + 1
                else
                    -- No closing bracket found, treat as regular character
                    local char = qwerty:sub(i, i)
                    result = result .. (layout.mapping[char] or char)
                    i = i + 1
                end
            -- Handle bare modifier notation (e.g., S-j, C-x without angle brackets)
            elseif i + 1 <= #qwerty and qwerty:sub(i, i + 1) == 'S-' then
                -- Extract the character after S-
                local key_char = qwerty:sub(i + 2, i + 2)
                if layout.mapping[key_char] then
                    result = result .. '<S-' .. layout.mapping[key_char] .. '>'
                else
                    result = result .. '<S-' .. key_char .. '>'
                end
                i = i + 3  -- Skip S- and the character
            elseif i + 1 <= #qwerty and qwerty:sub(i, i + 1) == 'C-' then
                local key_char = qwerty:sub(i + 2, i + 2)
                if not convert_ctrls then
                    -- Keep the C- modifier and don't convert the key
                    result = result .. '<C-' .. key_char .. '>'
                else
                    -- Convert the key but keep the C- modifier
                    if layout.mapping[key_char] then
                        result = result .. '<C-' .. layout.mapping[key_char] .. '>'
                    else
                        result = result .. '<C-' .. key_char .. '>'
                    end
                end
                i = i + 3
            elseif i + 1 <= #qwerty and qwerty:sub(i, i + 1) == 'A-' then
                local key_char = qwerty:sub(i + 2, i + 2)
                if not convert_alts then
                    -- Keep the A- modifier and don't convert the key
                    result = result .. '<A-' .. key_char .. '>'
                else
                    -- Convert the key but keep the A- modifier
                    if layout.mapping[key_char] then
                        result = result .. '<A-' .. layout.mapping[key_char] .. '>'
                    else
                        result = result .. '<A-' .. key_char .. '>'
                    end
                end
                i = i + 3
            elseif i + 1 <= #qwerty and qwerty:sub(i, i + 1) == 'M-' then
                local key_char = qwerty:sub(i + 2, i + 2)
                if layout.mapping[key_char] then
                    result = result .. '<M-' .. layout.mapping[key_char] .. '>'
                else
                    result = result .. '<M-' .. key_char .. '>'
                end
                i = i + 3
            else
                -- Regular character mapping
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