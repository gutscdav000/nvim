-- codediff.nvim: VSCode-style diff review.
-- <leader>pr prompts for a pull request number and reviews it without
-- checking out its branch (open or merged). <leader>gd reviews local changes and <leader>gb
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

-- Run a command. Return nil and stdout on success, or an error message that
-- includes the command, its exit code, and its stderr.
local function run(cmd)
	local ok, result = pcall(function()
		return vim.system(cmd, { text = true }):wait()
	end)
	if not ok then
		return string.format("`%s` could not start: %s", cmd[1], result)
	end
	if result.code ~= 0 then
		local detail = vim.trim(result.stderr ~= "" and result.stderr or result.stdout)
		return string.format("`%s` exited %d: %s", table.concat(cmd, " "), result.code, detail), nil
	end
	return nil, result.stdout
end

-- The PR's state and commits from GitHub, or nil and an error message.
local function gh_pr_view(number)
	local err, out = run({ "gh", "pr", "view", number, "--json", "state,baseRefOid,headRefOid" })
	if err then
		return nil, err
	end
	local ok, pr = pcall(vim.json.decode, out)
	if not ok then
		return nil, "could not parse `gh pr view` output: " .. pr
	end
	return pr
end

vim.keymap.set("n", "<leader>pr", function()
	local number = vim.fn.input("PR number > ")
	if number == "" then
		return
	end
	if not number:match("^%d+$") then
		vim.notify("PR number must be digits, got: " .. number, vim.log.levels.ERROR)
		return
	end
	-- `CodeDiff pr` diffs the PR head against the current default branch.
	-- A merged PR is already in that branch, so the diff is empty. For a
	-- merged PR, diff the PR's own base and head commits from GitHub instead.
	local pr, pr_err = gh_pr_view(number)
	if not pr then
		-- Open PRs still work without gh, so warn and fall back.
		vim.notify(
			"gh pr view " .. number .. " failed, falling back to `CodeDiff pr` (merged PRs will show no changes):\n" .. pr_err,
			vim.log.levels.WARN
		)
	end
	if not pr or pr.state ~= "MERGED" then
		vim.cmd("CodeDiff pr " .. number)
		return
	end
	-- Fetch the PR head so both commits exist locally (the base is on the default branch).
	local fetch_err = run({ "git", "fetch", "--no-tags", "origin", "refs/pull/" .. number .. "/head", pr.baseRefOid })
	if fetch_err then
		vim.notify("Could not fetch merged PR #" .. number .. " from origin:\n" .. fetch_err, vim.log.levels.ERROR)
		return
	end
	vim.cmd("CodeDiff " .. pr.baseRefOid .. "..." .. pr.headRefOid)
end, { desc = "CodeDiff: review a pull request by number" })
