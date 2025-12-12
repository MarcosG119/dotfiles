-- CUSTOM COMMANDS
vim.api.nvim_create_user_command("Crp", function()
	-- Expand the path relative to the current working directory and assign it to the '+' register
	local relative_path = vim.fn.expand("%:p:.")
	vim.fn.setreg("+", relative_path)

	-- Optional: Show a notification that it worked
	vim.notify("Copied relative path: " .. relative_path, vim.log.levels.INFO)
end, {
	nargs = 0, -- Takes no arguments
	desc = "Copy current file path relative to current directory",
})

vim.api.nvim_create_user_command("Cap", function()
	-- Expand the path relative to the current working directory and assign it to the '+' register
	local absolute_path = vim.fn.expand("%:p")
	vim.fn.setreg("+", absolute_path)

	-- Optional: Show a notification that it worked
	vim.notify("Copied absolute path: " .. absolute_path, vim.log.levels.INFO)
end, {
	nargs = 0, -- Takes no arguments
	desc = "Copy current file path",
})

vim.api.nvim_create_user_command("Cll", function()
	local line = vim.fn.line(".")
	local col = vim.fn.col(".")
	local relative_path = vim.fn.expand("%:.")

	local location_str = relative_path .. ":" .. line .. ":" .. col

	-- Copy the formatted string to the system clipboard register (+)
	vim.fn.setreg("+", location_str)

	-- Provide user feedback
	print("Copied relative location: " .. location_str)
end, {
	desc = "Copy current cursor location to clipboard",
})
