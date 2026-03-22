-- return {
--   {
--     "hrsh7th/nvim-cmp",
--     event = "InsertEnter",
--     dependencies = {
--       "hrsh7th/cmp-nvim-lsp",
--       "hrsh7th/cmp-buffer",
--       "hrsh7th/cmp-path",
--       "saadparwaiz1/cmp_luasnip",
--       "L3MON4D3/LuaSnip",
--       "rafamadriz/friendly-snippets", -- optional snippets collection
--     },
--     config = function()
--       local cmp = require("cmp")
--       local luasnip = require("luasnip")
--
--       -- Optional: load VSCode-style snippets
--       -- require("luasnip.loaders.from_vscode").lazy_load()
--
--       vim.opt.completeopt = { "menuone", "noselect", "popup" }
--
--       cmp.setup({
--         snippet = {
--           expand = function(args)
--             luasnip.lsp_expand(args.body)
--           end,
--         },
--         mapping = cmp.mapping.preset.insert({
--           ["<C-Space>"] = cmp.mapping.complete(),
--           ["<CR>"] = cmp.mapping.confirm({ select = true }),
--           ["<C-n>"] = cmp.mapping.select_next_item(),
--           ["<C-p>"] = cmp.mapping.select_prev_item(),
--           ["<C-d>"] = cmp.mapping.scroll_docs(-4),
--           ["<C-f>"] = cmp.mapping.scroll_docs(4),
--           ["<Esc>"] = cmp.mapping.abort(),
--         }),
--         sources = cmp.config.sources({
--           { name = "nvim_lsp", priority = 1000 },
--           { name = "luasnip", priority = 900 },
--         }, {
--           { name = "buffer", priority = 500 },
--           { name = "path", priority = 250 },
--         }),
--         formatting = {
--           format = function(entry, vim_item)
--             -- You can customize how items look (icons, etc)
--             return vim_item
--           end,
--         },
--         sorting = {
--           priority_weight = 2,
--           comparators = {
--             cmp.config.compare.offset,
--             cmp.config.compare.recently_used,
--             cmp.config.compare.kind,
--             cmp.config.compare.score,
--             cmp.config.compare.locality,
--             cmp.config.compare.sort_text,
--             cmp.config.compare.length,
--             cmp.config.compare.order,
--           },
--         },
--       })
--     end,
--   },
-- }

return {
    'saghen/blink.cmp',
    -- optional: provides snippets for the snippet source
    dependencies = { 'rafamadriz/friendly-snippets' },

    -- use a release tag to download pre-built binaries
    version = '1.*',
    -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
    -- build = 'cargo build --release',
    -- If you use nix, you can build from source using latest nightly rust with:
    -- build = 'nix run .#build-plugin',

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
        -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
        -- 'super-tab' for mappings similar to vscode (tab to accept)
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- All presets have the following mappings:
        -- C-space: Open menu or open docs if already open
        -- C-n/C-p or Up/Down: Select next/previous item
        -- C-e: Hide menu
        -- C-k: Toggle signature help (if signature.enabled = true)
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        keymap = { preset = 'super-tab' },

        appearance = {
            -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
            -- Adjusts spacing to ensure icons are aligned
            nerd_font_variant = 'mono'
        },

        -- (Default) Only show the documentation popup when manually triggered
        completion = {
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 500,
                window = {
                    min_width = 40,
                    max_width = 100,
                }
            },
        },

        signature = {
            enabled = true,
        },

        -- Default list of enabled providers defined so that you can extend it
        -- elsewhere in your config, without redefining it, due to `opts_extend`
        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },

        -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
        -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
        -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
        --
        -- See the fuzzy documentation for more information
        fuzzy = { implementation = "prefer_rust_with_warning" }
    },
    opts_extend = { "sources.default" }
}
