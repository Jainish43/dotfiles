-- Single source of truth for nvim-treesitter (previously defined twice — once
-- here and once in colors.lua — and this spec's config won, calling
-- require('nvim-treesitter').setup() which ignores `highlight` on the master
-- branch, so treesitter highlighting was never enabled).

local parsers = {
    "bash", "c", "dockerfile", "go", "gomod", "javascript", "jsdoc", "json",
    "lua", "markdown", "markdown_inline", "python", "query", "rust", "toml",
    "typescript", "vim", "vimdoc", "yaml",
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    lazy = false,
    config = function()
        local ok, configs = pcall(require, "nvim-treesitter.configs")
        if ok then
            -- master branch API
            configs.setup({
                ensure_installed = parsers,
                -- sync avoids a race with auto_install compiling the same
                -- parser at the same time (-> "tree-sitter-<lang>-tmp exists")
                sync_install = true,
                auto_install = true,
                indent = { enable = true },
                highlight = {
                    enable = true,
                    additional_vim_regex_highlighting = { "markdown" },
                },
            })
        else
            -- main branch API (in case the branch is switched later)
            require("nvim-treesitter").install(parsers)
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("TSHighlight", { clear = true }),
                callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
            })
        end
    end,
}
