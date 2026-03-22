-- ========================================
--               DIAGNOSTICS
-- ========================================
vim.diagnostic.config({
    virtual_text = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        source = true,
    },
})

-- ========================================
--               COMPLETION
-- ========================================
-- completion-opt QOL
vim.opt.completeopt = { "menuone", "noselect", "popup" }

-- Keymap for completion
vim.keymap.set("i", "<C-Space>", function() vim.lsp.completion.get() end, { desc = "Trigger LSP completion" })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client_id = args.data.client_id
        local bufnr = args.buf
        -- Enable built-in completion
        vim.lsp.completion.enable(true, client_id, bufnr, { autotrigger = false })
        -- (Optional) set keybindings for other LSP features
        local bufmap = function(mode, lhs, rhs)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr })
        end
        bufmap("n", "K", vim.lsp.buf.hover)
        bufmap("n", "gd", vim.lsp.buf.definition)
        bufmap("n", "gr", vim.lsp.buf.references)
        bufmap("n", "[d", vim.diagnostic.goto_prev)
        bufmap("n", "]d", vim.diagnostic.goto_next)
        bufmap("n", "gl", vim.diagnostic.open_float)
    end,
})

-- ========================================
--               ENABLING LSPS
-- ========================================

vim.lsp.enable("lua_ls")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("markdown_oxide")
vim.lsp.enable("jdtls")
vim.lsp.enable("hls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("pyright")
vim.lsp.enable("cssls")
vim.lsp.enable("html")
vim.lsp.enable("tailwindcss")

