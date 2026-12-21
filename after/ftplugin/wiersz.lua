vim.bo.comments = ":// "
vim.bo.commentstring = "// %s"
vim.bo.textwidth = 0

local client_id = vim.lsp.start({
    name = 'wierszopis',
    cmd = { 'wierszopis-lsp' },
    root_dir = vim.fn.getcwd(),
})

if client_id then
    vim.diagnostic.config({
        underline        = true,
        virtual_text     = true,
        signs            = false,
        update_in_insert = true,
        severity_sort    = true,
    }, vim.lsp.diagnostic.get_namespace(client_id))
end

vim.api.nvim_set_hl(
    0,
    '@lsp.type.macro.wiersz',
    {
        underline = true,
        sp = 'Black'
    }
)
