-- Hop: avy-style hints (`:HopLine` is the closest match to avy-goto-line).
-- Trial alongside flash.nvim (after/plugin/flash.lua). Keep one after testing.
local ok, hop = pcall(require, "hop")
if not ok then return end

hop.setup({})

vim.keymap.set({ "n", "x" }, "<leader>j", "<cmd>HopLine<CR>", { desc = "Hop: jump to a line" })
