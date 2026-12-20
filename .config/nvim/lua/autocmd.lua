vim.api.nvim_create_autocmd('VimEnter', {
    callback = function()
        vim.api.nvim_set_hl(0, "StatusLine",   { bg = "NONE" })
        vim.api.nvim_set_hl(0, "SignColumn",   { bg = "NONE" })
        vim.api.nvim_set_hl(0, "LineNr",       { bg = "NONE" })
        vim.api.nvim_set_hl(0, "WinBar",       { bg = "NONE" })
        vim.api.nvim_set_hl(0, "WinBarNC",     { bg = "NONE" })
        vim.api.nvim_set_hl(0, "WinSeparator", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "Normal",       { bg = "NONE" })
		vim.api.nvim_set_hl(0, 'Folded',       { bg = "NONE", fg = "#808080" })
    end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = "Highlight when yanking (copying) text",
    callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd('FileType', {
	desc = "Remove auto comments when new line insert",
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
   pattern = "c",
   callback = function()
	   vim.bo.cindent = false
	   vim.bo.smartindent = true
	   vim.bo.autoindent = true
   end,
})

-- For saving fold state

local fold_view = vim.api.nvim_create_augroup("RememberFolds", { clear = true })

local function is_file(buf)
 return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
end

vim.api.nvim_create_autocmd("BufWinLeave", {
 group = fold_view,
 callback = function(event)
   if is_file(event.buf) then
	 vim.cmd("silent! mkview!")
   end
 end,
})

vim.api.nvim_create_autocmd("BufWinEnter", {
 group = fold_view,
 callback = function(event)
   if is_file(event.buf) then
	 vim.cmd("silent! loadview")
   end
 end,
})
