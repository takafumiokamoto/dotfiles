return {
    "ej-shafran/compile-mode.nvim",
    branch = "latest",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "m00qek/baleia.nvim", tag = "v1.3.0" },
    },
    cmd = {
        "Compile",
        "Recompile",
        "NextError",
        "PrevError",
        "CurrentError",
        "FirstError",
        "NextErrorFollow",
        "PrevErrorFollow",
        "QuickfixErrors",
    },
    keys = {
        { "<leader>cc", "<cmd>Compile<cr>", desc = "Compile" },
        { "<leader>cr", "<cmd>Recompile<cr>", desc = "Recompile" },
        { "<leader>cn", "<cmd>NextError<cr>", desc = "Compile: Next Error" },
        { "<leader>cp", "<cmd>PrevError<cr>", desc = "Compile: Prev Error" },
    },
    config = function()
        ---@type CompileModeOpts
        vim.g.compile_mode = {
            -- Required when using blink.cmp for command-line tab completion
            input_word_completion = true,
            -- Render ANSI escape sequences via baleia.nvim
            ansi_color = {
                kind = "render",
                baleia_options = {},
            },
            -- Expand special characters like `%` in `:Compile`
            bang_expansion = true,
            -- Focus the compilation buffer when running a command
            focus_compilation_buffer = false,
            -- Wrap around when navigating errors with NextError / PrevError
            use_circular_error_navigation = true,
        }
    end,
}
