-- Flash: label-based jumping (like avy-goto-char-timer).
local ok, flash = pcall(require, "flash")
if not ok then return end

flash.setup({})

-- Normal and visual only. Operator-pending `s` is left alone: `ds`, `cs`
-- and `ys` belong to nvim-surround. Flash's default `S` is not mapped,
-- because nvim-surround uses `S` in visual mode.
vim.keymap.set({ "n", "x" }, "s", function()
	-- Save text searches so Vim's n/N repeat the Flash pattern.
	flash.jump({ jump = { register = true, history = true } })
end, { desc = "Flash: jump (repeat with n/N)" })

-- README recipe "Jump to a line": a label on the start of every visible line.
vim.keymap.set({ "n", "x" }, "<leader>l", function()
	flash.jump({
		search = { mode = "search", max_length = 0 },
		label = { after = { 0, 0 } },
		pattern = "^",
	})
end, { desc = "Flash: jump to a line" })
