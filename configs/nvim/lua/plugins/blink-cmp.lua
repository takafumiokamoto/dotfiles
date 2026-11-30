return {
    "saghen/blink.cmp",
    dependencies = {
        "saghen/blink.lib",
        "rafamadriz/friendly-snippets",
    },
    build = {
        "cargo build --release",
        function()
            require("blink.cmp").build():pwait()
        end,
    },

    opts = {
        keymap = {
            preset = "default",
            ["<C-l>"] = { "show" },
        },
        completion = { documentation = { auto_show = true } },
        sources = { default = { "lsp", "path", "snippets", "buffer" } },
        fuzzy = { implementation = "rust" },
    },
}
