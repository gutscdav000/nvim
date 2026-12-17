-- codediff.nvim: VSCode-style diff review.
-- <leader>pr prompts for a pull request number and reviews it without
-- checking out its branch. Other uses: `:CodeDiff`, `:CodeDiff main...`,
-- `:CodeDiff history`.
vim.keymap.set("n", "<leader>pr", function()
	local number = vim.fn.input("PR number > ")
	if number == "" then
		return
	end
	if not number:match("^%d+$") then
		vim.notify("PR number must be digits, got: " .. number, vim.log.levels.ERROR)
		return
	end
	vim.cmd("CodeDiff pr " .. number)
end, { desc = "CodeDiff: review a pull request by number" })
