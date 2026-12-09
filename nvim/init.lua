-- opts
local v = vim.opt
v.number = true
v.relativenumber = true
v.termguicolors = true
v.clipboard = "unnamedplus"
v.laststatus = 2
v.tabstop = 2
v.softtabstop = 2
v.swapfile = false
v.cmdheight = 0
v.laststatus = 3

-- lsp completion
v.completeopt = {
	"menu",
	"menuone",
	"noselect",
}
v.complete = ".,w,b"

-- file search
v.path:append("**")

--lsp
vim.lsp.enable({
				"rust_analyzer",
				"dartls",
})

-- file explore
vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 20
vim.g.netrw_browse_split = 4
vim.g.netrw_altv = 1
vim.g.netrw_keepdir = 0

-- keymaps
local map = vim.keymap.set
map("n", "m", vim.lsp.buf.format)
map("n", "ca", vim.lsp.buf.code_action)
map("n", "<S-e>", vim.diagnostic.open_float)
map("i", "<C-Space>", "<C-x><C-o>")
map("n", "<C-j>", ":resize -2<CR>")
map("n", "<C-k>", ":resize +2<CR>")
map("n", "<C-h>", ":vertical resize -2<CR>")
map("n", "<C-l>", ":vertical resize +2<CR>")
map("n", "tv", ":vsp|term<CR>")
map("t", "<Esc>", "<C-\\><C-n>")
map("n", "<C-e>", "<cmd>Lexplore<CR>")

-- custom functions
-- grep
v.grepprg = "grep -rn $* ."
vim.api.nvim_create_user_command("G", function(opts)
	vim.cmd("grep " .. opts.args)
	vim.cmd("copen")
end, {
	nargs = "+",
}
)

vim.api.nvim_set_hl(0, "Normal",   { fg = "#D0C5E8", bg = "#001010"})
vim.api.nvim_set_hl(0, "Keyword",  { fg = "#A78BFA" })
vim.api.nvim_set_hl(0, "Function", { fg = "#C4A1FF" })

local flutter_job = nil

vim.api.nvim_create_user_command("FlutterRun", function()
    vim.cmd("botright 12split")
    vim.cmd("terminal flutter run")

    flutter_job = vim.b.terminal_job_id
end, {})

vim.api.nvim_create_autocmd("BufWritePost", {
    pattern = "*.dart",
    callback = function()
        if flutter_job then
            vim.fn.chansend(flutter_job, "r")
        end
    end,
})
