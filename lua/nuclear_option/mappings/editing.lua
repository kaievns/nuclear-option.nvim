local mappings = {
    ["z"] = { "u", desc = "Undo" },
    ["Z"] = { "U", desc = "Redo" },
    ["x"] = { "d", desc = "Delete" },
    ["c"] = { "y", desc = "Copy" },
    ["v"] = { "p", desc = "Paste" },
    ["r"] = { "c", desc = "Change" }
}

return {
    n = mappings,
    v = mappings,
    o = mappings,
}