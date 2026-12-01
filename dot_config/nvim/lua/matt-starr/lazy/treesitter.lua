local parsers = {
    "c",
    "cpp",
    "lua",
    "markdown",
    "markdown_inline",
    "make",
    "bash",
    "disassembly",
    "python",
    "yaml",
    "hjson",
}

return {
    {
        -- The main branch ignores ensure_installed; parsers are installed explicitly
        -- (needs the tree-sitter CLI: brew install tree-sitter-cli)
        "nvim-treesitter/nvim-treesitter",
        commit = "90cd658",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install(parsers)
            -- The main branch also doesn't start highlighting on its own
            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        opts = {
            multiline_threshold = 1,
        },
    },
}
