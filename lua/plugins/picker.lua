return {
    "ibhagwan/fzf-lua",
    keys = {
        { "<c-p>",      "<cmd>FzfLua vcs_files<cr>" },
        { "<leader>ff", "<cmd>FzfLua files<cr>" },
        { "<leader>fg", "<cmd>FzfLua live_grep_native<cr>" },
        { "<leader>fd", "<cmd>FzfLua diagnostics_workspace<cr>" },
        { "<leader>fm", "<cmd>FzfLua manpages<cr>" },
        { "<leader>fh", "<cmd>FzfLua helptags<cr>" },
    },
    opts = { "fzf-vim" },
}
