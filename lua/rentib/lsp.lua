vim.lsp.config("*", {
    capabilities = { textDocument = { completion = { completionItem = { snippetSupport = false } } } },
    root_markers = { ".git" },
})

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--function-arg-placeholders=0",
        "--header-insertion=never",
        "--header-insertion-decorators",
        -- "--query-driver=/usr/bin/*gcc*", -- different compilers
    },
    filetypes = { "c", "cpp", "cuda" },
    root_markers = { ".git", "compile_commands.json" },
    init_options = { clangdFileStatus = true },
})

vim.lsp.config("LuaLS", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".git", ".luarc.json", ".luarc.jsonc" },
    -- https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json
    settings = {
        Lua = {
            workspace = {
                library = vim.list_extend({ vim.env.VIMRUNTIME }, vim.fn.glob(vim.fn.stdpath("data") .. "/lazy/*/lua", false, true)),
                checkThirdParty = false,
            },
            runtime = { version = "LuaJIT" },
            completion = {
                callSnippet = "Disable",
                keywordSnippet = "Disable",
            },
        }
    }
})

vim.lsp.config("basedpyright", {
    cmd = { "basedpyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", "pyrightconfig.json", ".git" },
    settings = {
        basedpyright = {
            disableOrganizeImports = true,
            analysis = {
                ignore = { "*" },
                typeCheckingMode = "off",
                diagnosticMode = "openFilesOnly",
                inlayHints = {
                    callArgumentNames = true
                }
            },
        },
    },
})

vim.lsp.config("ruff", {
    cmd = { "ruff", "server" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", "ruff.toml", ".ruff.toml", ".git" },
    -- https://docs.astral.sh/ruff/
    init_options = { settings = { lineLength = 80 } },
})

vim.lsp.config("bash-language-server", {
    cmd = { "bash-language-server", "start" },
    filetypes = { "sh", "bash", "zsh" },
})

vim.lsp.config("tinymist", {
    cmd = { "tinymist" },
    filetypes = { "typst" },
    root_markers = { ".git" },
    settings = {
        projectResolution = "lockDatabase",
        exportPdf = "never", -- never/onSave/onType
        formatterMode = "typstyle",
        formatterProseWrap = true,
        formatterPrintWidth = 79,
        formatterIndentSize = 2,
        lint = { enabled = true, when = "onSave" },
        completion = { triggerOnSnippetPlaceholders = true },
    },
})

vim.lsp.config("gopls", {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.work", "go.mod", ".git" },
    settings = {
        -- https://go.dev/gopls/settings
        gopls = {
            staticcheck = true,
            gofumpt = true,
        },
    },
})

vim.lsp.config("golangci_lint_lsp", {
    cmd = { "golangci-lint-langserver" },
    filetypes = { "go", "gomod", "templ" },
    root_markers = { ".golangci.yml", ".golangci.yaml", ".golangci.toml", ".golangci.json", "go.work", "go.mod", ".git" },
    init_options = {
        command = { "golangci-lint", "run", "--output.json.path=stdout", "--show-stats=false" }
    },
})

vim.lsp.config("templ", {
    cmd = { "templ", "lsp" },
    filetypes = { "templ" },
    root_markers = { "go.work", "go.mod", ".git" },
})

vim.lsp.config("tailwindcss", {
    cmd = { "tailwindcss-language-server", "--stdio" },
    filetypes = { "html", "templ" },
    root_markers = { ".git" },
    settings = {
        tailwindCSS = {
            validate = true,
            classAttributes = { 'class', 'className', 'class:list', 'classList', 'ngClass' },
            lint = {
                cssConflict = 'warning',
                invalidApply = 'error',
                invalidScreen = 'error',
                invalidVariant = 'error',
                invalidConfigPath = 'error',
                invalidTailwindDirective = 'error',
                recommendedVariantOrder = 'warning',
            },
            includeLanguages = {
                templ = "html",
            },
        },
    },
    workspace_required = true,
})

vim.lsp.config("cssls", {
    cmd = { "vscode-css-language-server", "--stdio" },
    filetypes = { "css", "scss", "less" },
    root_markers = { ".git" },
    settings = {
        css = { validate = true },
        less = { validate = true },
        scss = { validate = true },
    },
})

vim.lsp.config("yaml-language-server", {
    cmd = { "yaml-language-server", "--stdio" },
    filetypes = { "yaml" },
    root_markers = { ".git" },
})

vim.lsp.enable({
    "clangd",
    "LuaLS",
    "basedpyright",
    "ruff",
    "bash-language-server",
    "tinymist",
    "gopls",
    "golangci_lint_lsp",
    "templ",
    "tailwindcss",
    "cssls",
    "yaml-language-server",
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client:supports_method("textDocument/documentColor") then
            vim.lsp.document_color.enable(true, { bufnr = args.buf }, { style = 'background' }) -- style = 'virtual'
        end

        local m = require("keymap")
        local opts = { noremap = true, silent = true, buffer = args.buf }
        m.n("grn", vim.lsp.buf.rename,          opts)
        m.n("gra", vim.lsp.buf.code_action,     opts)
        m.n("grr", vim.lsp.buf.references,      opts)
        m.n("gri", vim.lsp.buf.implementation,  opts)
        m.n("gO",  vim.lsp.buf.document_symbol, opts)

        m.n("<leader>ih", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end, opts)
    end
})

vim.diagnostic.config({
    underline = true,
    virtual_text = true,
    signs = true,
    update_in_insert = false,
    severity_sort = true,
})
