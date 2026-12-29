-- Flash: label-based jumping (like avy-goto-char-timer).
-- Trial alongside hop.nvim (after/plugin/hop.lua). Keep one after testing.
local ok, flash = pcall(require, "flash")
if not ok then return end

flash.setup({})

-- Normal and visual only. Operator-pending `s` is left alone: `ds`, `cs`
-- and `ys` belong to nvim-surround. Flash's default `S` is not mapped,
-- because nvim-surround uses `S` in visual mode.
vim.keymap.set({ "n", "x" }, "<leader>s", function()
	flash.jump({ jump = { register = true, history = true } })
end, { desc = "Flash: jump (repeat with n/N)" })
