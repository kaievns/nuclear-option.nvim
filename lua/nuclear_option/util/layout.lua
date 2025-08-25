function load_layout(name)
    local definition = require("nuclear_option.layouts." .. name)

    if not definition then
        error("Layout not found: " .. name)
    end

    return init_layout(definition)
end

function init_layout(definition)
    local layout = vim.deepcopy(definition)

    layout.from_qwerty = function(qwerty)
        local mapped = {}
        for i = 1, #qwerty do
            local char = qwerty:sub(i, i)
            mapped[i] = layout.mapping[char] or char
        end
        return table.concat(mapped)
    end

    return layout
end

return { load = load_layout, init = init_layout }