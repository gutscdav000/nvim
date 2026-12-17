-- codediff.nvim: VSCode-style diff review.
-- <leader>pr prompts for a pull request number and reviews it without
-- checking out its branch. <leader>gd reviews local changes and <leader>gb
-- reviews the current branch.

-- The remote's default branch (e.g. origin/main), or `main` if unknown.
local function default_branch()
	local ref = vim.fn.system({ "git", "symbolic-ref", "--quiet", "--short", "refs/remotes/origin/HEAD" })
	if vim.v.shell_error ~= 0 then
		return "main"
	end
	return vim.trim(ref)
end

vim.keymap.set("n", "<leader>gd", "<CMD>CodeDiff<CR>", { desc = "CodeDiff: review uncommitted changes" })
vim.keymap.set("n", "<leader>gb", function()
	vim.cmd("CodeDiff " .. default_branch() .. "...")
end, { desc = "CodeDiff: review this branch against the default branch" })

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
