function remap(layout, keymap)
    local total_mappings = 0
    local successful_mappings = 0
    local failed_mappings = 0
    
    -- print("🔧 Starting keymap remapping...")
    -- print(layout.name)
    
    for mode, mappings in pairs(keymap) do
        for lhs, rhs in pairs(mappings) do
            total_mappings = total_mappings + 1
            local original_lhs = lhs
            lhs = layout.from_qwerty(lhs)
            
            -- print(string.format("Mapping %s[%s] -> %s (%s | %s)", mode, original_lhs, lhs, rhs[1], rhs.desc or "no desc"))

            -- local success, err = pcall(function()
                vim.api.nvim_set_keymap(mode, lhs, rhs[1], { 
                    noremap = true, 
                    silent = true, 
                    desc = rhs.desc 
                })
            -- end)
            
            -- if success then
            --     print(string.format("  ✅ %s[%s] -> %s (%s)", mode, lhs, rhs[1], rhs.desc or "no desc"))
            --     successful_mappings = successful_mappings + 1
            -- else
            --     print(string.format("  ❌ Failed to map %s[%s] -> %s: %s", mode, lhs, rhs[1], err))
            --     failed_mappings = failed_mappings + 1
            -- end
        end
    end
end

return remap