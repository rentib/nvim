vim.bo.comments = ":// "
vim.bo.commentstring = "// %s"
vim.o.textwidth = 0

vim.lsp.start({
    name = 'wierszopis',
    cmd = { 'wierszopis-lsp' },
    root_dir = vim.fn.getcwd(),
})

vim.diagnostic.config({
    underline        = true,
    virtual_text     = true,
    signs            = false,
    update_in_insert = true,
    severity_sort    = true,
})

vim.api.nvim_set_hl(
    0,
    '@lsp.type.macro',
    {
        underline = true,
        sp = 'Black'
    }
)
