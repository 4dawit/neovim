return {
    "nvimtools/none-ls.nvim",
    config = function()

        local null_ls = require("null-ls")

        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua,
                null_ls.builtins.formatting.prettier
            }
        })

        vim.keymap.set("i", "<C-o>", vim.lsp.buf.format, {})
        vim.g.zig_fmt_autosave = 0

    end
}
