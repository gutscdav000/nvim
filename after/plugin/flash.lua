-- Flash: label-based jumping (like avy-goto-char-timer).
-- Trial alongside hop.nvim (after/plugin/hop.lua). Keep one after testing.
local ok, flash = pcall(require, "flash")
if not ok then return end

flash.setup({})

-- Normal and visual only. Operator-pending `s` is left alone: `ds`, `cs`
-- and `ys` belong to nvim-surround. Flash's default `S` is not mapped,
-- because nvim-surround uses `S` in visual mode.
vim.keymap.set({ "n", "x" }, "s", function() flash.jump() end, { desc = "Flash: jump" })

-- README recipe "Jump to a line": a label on the start of every visible line.
vim.keymap.set({ "n", "x" }, "<leader>l", function()
	flash.jump({
		search = { mode = "search", max_length = 0 },
		label = { after = { 0, 0 } },
		pattern = "^",
	})
end, { desc = "Flash: jump to a line" })
