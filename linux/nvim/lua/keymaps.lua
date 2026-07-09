vim.g.mapleader = " "

-- (coś nie wyszło xd) vim.keymap.set("n", "<leader>s", "<cmd>:source<cr>", { desc = "Sourcing" })

-- Ctrl + d
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move down in buffer with cursor centered" })
-- Ctrl + u
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move up in buffer with cursor centered" })

vim.keymap.set("n", "<leader>u", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open()
end, { desc = "Toggle builtin undotree" })






