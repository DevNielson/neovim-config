vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" }
})

require("lualine").setup()

require("catppuccin").setup {
    styles = {
        comments = { "bold", "italic" },
        conditionals = {}
    }
}

-- Style
vim.opt.number = true
vim.opt.colorcolumn = "121"
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.showmode = false
vim.cmd("colorscheme catppuccin-nvim")

-- File And Backup
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.updatetime = 250
vim.cmd("filetype plugin indent on")

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Navigation
vim.opt.scrolloff = 8

-- Key mapping
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==")
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==")

vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")

-- Identation
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	pattern = "*",
	callback = function()
		local FILETYPES = { "json" }

		local spaces = 4
		for i = 1, #FILETYPES do
			if vim.fn.expand("%:e") == FILETYPES[i] then
				spaces = 2
				break
			end
		end

		vim.opt.tabstop = spaces
		vim.opt.shiftwidth = spaces
        vim.opt.softtabstop = spaces
	end,
})

