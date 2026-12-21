return {
    "stevearc/conform.nvim",
    cmd = { "Format", "ConformInfo" },
    init = function()
        vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end,
    config = function()
        local conform = require("conform")

        conform.setup({
            formatters_by_ft = {
                c      = { "clang-format" },
                cpp    = { "clang-format" },
                json   = { "jq" },
                sh     = { "shfmt" },
                css    = { "prettier" },
                python = { "ruff_format" },
                templ  = { "templ", "prettier" },
            },
        })

        vim.api.nvim_create_user_command("Format", function(args)
            local range = nil
            if args.count ~= -1 then
                local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
                range = {
                    start = { args.line1, 0 },
                    ["end"] = { args.line2, end_line:len() },
                }
            end
            conform.format({ async = true, lsp_format = "fallback", range = range })
        end, { range = true })
    end
}
