return {
    "sainnhe/gruvbox-material",
    priority = 1000,
    config = function(plugin)
        local opts = { transparent_background = 2, dim_inactive_windows = 1, spell_foreground = "colored", better_performance = 1 }
        for k, v in pairs(opts) do
            vim.g["gruvbox_material_" .. k] = v
        end

        -- sourcing the colors file takes ~12 ms, so replay the highlights and globals it sets from a cache
        local cache = vim.fn.stdpath("cache") .. "/gruvbox-material.luac"
        local function mtime(path) return assert(vim.uv.fs_stat(path)).mtime.sec end
        -- the nvim binary's mtime stands in for its version: vim.version() costs ~3 ms
        local key = vim.inspect({ mtime(plugin.dir .. "/colors/gruvbox-material.vim"), mtime(vim.v.progpath), vim.o.background, opts })
        local ok, c = pcall(dofile, cache)
        if ok and c.key == key then
            for k, v in pairs(c.g) do vim.g[k] = v end
            for k, v in pairs(c.hl) do vim.api.nvim_set_hl(0, k, v) end
            return
        end

        local before = vim.fn.eval("g:")
        vim.cmd.colorscheme("gruvbox-material")
        local g = {}
        for k, v in pairs(vim.fn.eval("g:")) do
            if not vim.deep_equal(before[k], v) then g[k] = v end
        end
        local f = assert(io.open(cache, "wb"))
        f:write(string.dump(assert(loadstring("return " .. vim.inspect({ key = key, g = g, hl = vim.api.nvim_get_hl(0, {}) })))))
        f:close()
    end
}
