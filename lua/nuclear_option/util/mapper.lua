function remap(layout, keymap)
    for mode, mappings in pairs(keymap) do
        for lhs, rhs in pairs(mappings) do
            lhs = layout.from_qwerty(lhs)

            vim.api.nvim_set_keymap(mode, lhs, rhs[1], { noremap = true, silent = false, desc = rhs.desc })
        end
    end
end

return remap