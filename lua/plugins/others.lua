return {
    {
        "tpope/vim-fugitive",
        cmd = {
            "G", "Git", "Gdiffsplit", "Gvdiffsplit", "Ghdiffsplit", "Gread", "Gwrite", "Gedit", "Gsplit", "Gvsplit",
            "Ggrep", "Gclog", "GMove", "GRename", "GDelete", "GBrowse",
        },
    },
    { "tpope/vim-surround", keys = { "ys", "ds", "cs", { "S", mode = "x" } } },
    { "tpope/vim-rsi",      event = { "InsertEnter", "CmdLineEnter" } },
    { "farmergreg/vim-lastplace", event = "BufReadPre" },

    { "stevearc/oil.nvim",       opts = {}  },
    { "stevearc/quicker.nvim",   opts = {}, ft = "qf" },
    { "lewis6991/gitsigns.nvim", opts = {}, event = { "BufReadPre", "BufNewFile" } },

    {
        "rentib/cliff.nvim",
        keys = {
            { "<c-j>", mode = { "n", "v", "o" }, function() require("cliff").go_down() end },
            { "<c-k>", mode = { "n", "v", "o" }, function() require("cliff").go_up() end },
        },
    },

    -- language specific
    { "lervag/vimtex",              enabled = false, ft = "tex" },
    { "akinsho/flutter-tools.nvim", enabled = false, ft = "dart", dependencies = { "nvim-lua/plenary.nvim" }, opts = {} },
    { "mrcjkb/rustaceanvim",        enabled = false, version = "^9" },
    { 'mrcjkb/haskell-tools.nvim',  enabled = false, version = "^6" },
}
