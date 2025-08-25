-- Simple deepcopy helper function
local function deepcopy(obj)
    if type(obj) ~= 'table' then return obj end
    local copy = {}
    for k, v in pairs(obj) do
        copy[k] = type(v) == 'table' and deepcopy(v) or v
    end
    return copy
end

function load_layout(name)
    local definition = require("nuclear_option.layouts." .. name)

    if not definition then
        error("Layout not found: " .. name)
    end

    return init_layout(definition)
end

function init_layout(definition)
    local layout = deepcopy(definition)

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
                    
                    -- Extract modifiers (C-, A-, M-, S- and their combinations)
                    while true do
                        local found_modifier = false
                        for _, mod in ipairs({'C-', 'A-', 'M-', 'S-'}) do
                            if key_char:sub(1, #mod) == mod then
                                modifiers = modifiers .. mod
                                key_char = key_char:sub(#mod + 1)
                                found_modifier = true
                                break
                            end
                        end
                        if not found_modifier then break end
                    end
                    
                    -- Only map the key part if it's a single character that exists in our mapping
                    if #key_char == 1 and layout.mapping[key_char] then
                        result = result .. '<' .. modifiers .. layout.mapping[key_char] .. '>'
                    else
                        -- Keep the original notation for special keys, function keys, etc.
                        result = result .. key_notation
                    end
                    
                    i = close_pos + 1
                else
                    -- No closing bracket found, treat as regular character
                    local char = qwerty:sub(i, i)
                    result = result .. (layout.mapping[char] or char)
                    i = i + 1
                end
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