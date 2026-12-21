return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    branch = "main",
    config = function()
        require("nvim-treesitter").setup({ install_dir = vim.fn.stdpath("data") .. "/parsers" })

        local function start(buf, lang)
            vim.treesitter.start(buf, lang)
            if vim.treesitter.query.get(lang, "indents") then
                vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
        end

        -- Upstream blocks in vim.wait when the same language is installed twice concurrently.
        local pending = {}

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("rentib.treesitter", {}),
            callback = function(args)
                local buf, ft = args.buf, args.match
                local lang = vim.treesitter.language.get_lang(ft)
                if not lang then
                    return
                end
                if vim.treesitter.language.add(lang) then
                    return start(buf, lang)
                end
                if pending[lang] or not require("nvim-treesitter.parsers")[lang] then
                    return
                end
                pending[lang] = true
                require("nvim-treesitter").install(lang):await(vim.schedule_wrap(function(err, ok)
                    pending[lang] = nil
                    if err then
                        vim.notify("Failed to install treesitter parser " .. lang .. ": " .. err, vim.log.levels.ERROR)
                    end
                    -- install() already logs its own failures when ok is false
                    if ok and vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == ft then
                        start(buf, lang)
                    end
                end))
            end,
        })
    end,
}
