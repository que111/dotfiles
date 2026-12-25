vim.pack.add({
    "https://github.com/catppuccin/nvim",
    "https://github.com/navarasu/onedark.nvim",
    "https://github.com/folke/tokyonight.nvim",
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/rafamadriz/friendly-snippets",
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/kevinhwang91/promise-async",
    "https://github.com/kevinhwang91/nvim-ufo",
})

require("nvim-web-devicons").setup()

require("mini.files").setup({
    mappings = {
        go_in = "<CR>",    -- enter
        go_in_plus = "L",  -- shift + l
        go_out = "_",
        go_out_plus = "H", -- shift + h
    },
})
vim.keymap.set("n", "-", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })

require("mini.notify").setup({
    -- only show messeges
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

require("mini.cmdline").setup()

-- require("mini.surrond").setup()

require("mini.pick").setup()
require("mini.extra").setup()
-- opens File Picker
vim.keymap.set("n", "<leader>pf", function() require("mini.pick").builtin.files() end, { desc = "Mini File Picker" })
-- word search
vim.keymap.set("n", "<leader>ps", function() require("mini.pick").builtin.grep({ pattern = vim.fn.expand("<cwword>") }) end, { desc = "Searching word" })
-- fuzzy searching thorugh the documentation
vim.keymap.set("n", "<leader>vh", function() require("mini.pick").builtin.help() end, { desc = "Mini Help" })
vim.keymap.set("n", "<leader>xx", function()
    require("mini.extra").pickers.diagnostic({}, {
        window = {
            config = {
                width = math.floor(vim.o.columns * 0.8),
                height = math.floor(vim.o.lines * 0.7),
            },
        },
    })
end, { desc = "Mini Picker Diagnostics" })
vim.keymap.set("n", "<leader>gd", function()
    MiniExtra.pickers.lsp({ scope = "definition" })
end, { desc = "Definitions" })

require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
        process_items = function(items, base)
            return require("mini.completion").default_process_items(items, base , {
                filtersort = "fuzzy",
            })
        end,

    }
})

require("mini.snippets").setup({
    snippets = {
        require("mini.snippets").gen_loader.from_lang(),
    }
})
require("mini.snippets").start_lsp_server({ match = false })

require("treesitter")

require("lsp")

require("mini.pairs").setup()

-- gcc: comment/uncomment current line
require("mini.comment").setup()

vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
require("ufo").setup()
vim.keymap.set("n", "zR", require("ufo").openAllFolds)
vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
