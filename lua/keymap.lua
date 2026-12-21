local map = {}

function map.qnoremap(mode, lhs, rhs, opts)
    local options = { silent = true }
    if opts then options = vim.tbl_extend('force', options, opts) end
    vim.keymap.set(mode, lhs, rhs, options)
end

function map.n(lhs, rhs, opts) map.qnoremap('n', lhs, rhs, opts) end
function map.x(lhs, rhs, opts) map.qnoremap('x', lhs, rhs, opts) end
function map.t(lhs, rhs, opts) map.qnoremap('t', lhs, rhs, opts) end

return map
