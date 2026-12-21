-- add binaries installed by mason.nvim to path; mason itself is lazy-loaded, so its own PATH handling is skipped
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

return {
    "mason-org/mason.nvim",
    cmd = { "Mason" },
    opts = { PATH = "skip" },
}
