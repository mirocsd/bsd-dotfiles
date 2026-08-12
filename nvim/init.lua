vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.cursorline = true

vim.opt.signcolumn = "yes"
vim.opt.showmatch = true

vim.cmd.colorscheme("habamax")

vim.opt.termguicolors = true

vim.opt.tabstop = 8
vim.opt.shiftwidth = 8
vim.opt.softtabstop = 8
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.wrap = false
vim.opt.scrolloff = 5
vim.opt.sidescrolloff = 5

vim.opt.backspace = { "indent", "eol", "start" }

vim.opt.mouse = "a"

vim.opt.clipboard = "unnamedplus"

vim.opt.timeoutlen = 400
vim.opt.updatetime = 300


vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	silent = true,
})

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false

vim.opt.undofile = true

local undo_directory = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undo_directory, "p")
vim.opt.undodir = undo_directory

vim.opt.autoread = true

vim.opt.confirm = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")


-- open built-in file browser
vim.keymap.set("n", "<leader>e", "<cmd>Explore<CR>", {
	desc = "File browser",
})

-- open terminal below current window
vim.keymap.set("n", "<leader>t", "<cmd>belowright split | terminal<CR>", {
	desc = "Open terminal",
})

vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

vim.keymap.set("v", "J", ":move '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":move '<-2<CR>gv=gv")

vim.keymap.set("n", "[b", "<cmd>bprevious<CR>", {
	desc = "Previous buffer",
})

vim.keymap.set("n", "]b", "<cmd>bnext<CR>", {
	desc = "Next buffer",
})

vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", {
	desc = "Close buffer",
})



local indentation_group = 
	vim.api.nvim_create_augroup("FileTypeIndentation", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
	group = indentation_group,
	pattern = {
		"c",
		"cpp",
		"make",
	},
	callback = function()
		vim.opt_local.tabstop = 8
		vim.opt_local.shiftwidth = 8
		vim.opt_local.softtabstop = 8
		vim.opt_local.expandtab = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = indentation_group,
	pattern = {
		"sh",
		"json",
		"yaml",
		"html",
		"css",
		"javascript",
		"typescript",
	},
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.softtabstop = 2
		vim.opt_local.expandtab = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = indentation_group,
	pattern = "make",
	callback = function()
		vim.opt_local.expandtab = false
	end,
})

vim.api.nvim_create_user_command("TrimWhitespace", function()
	local current_view = vim.fn.winsaveview()
	vim.cmd([[silent! %s/\s\+$//e]])
	vim.fn.winrestview(current_view)
end, {
	desc = "Remove trailing whitespace",
})


vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})

vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, {
    desc = "Previous diagnostic",
})

vim.keymap.set("n", "]d", vim.diagnostic.goto_next, {
    desc = "Next diagnostic",
})

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, {
    desc = "Show diagnostic",
})

if vim.lsp and vim.lsp.start then
        vim.api.nvim_create_autocmd("FileType", {
                pattern = { "c", "cpp" },
                callback = function()
                        if vim.fn.executable("clangd") ~= 1 then
                                return
                        end

                        local root = vim.fs.find({
                                "compile_commands.json",
                                "compile_flags.txt",
                                ".git",
                                "Makefile",
                                "makefile",
                        }, {
                                upward = true,
                        })[1]

                        vim.lsp.start({
                                name = "clangd",
                                cmd = { "clangd" },
                                root_dir = root and vim.fs.dirname(root)
                                        or vim.fn.getcwd(),
                        })
                end,
        })

        vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                        local opts = {
                                buffer = event.buf,
                                silent = true,
                        }

                        vim.keymap.set(
                                "n",
                                "gd",
                                vim.lsp.bud.definition,
                                vim.tbl_extend("force", opts {
                                        desc = "Go to definition",
                                })
                        )

                        vim.keymap.set(
                                "n",
                                "gr",
                                vim.lsp.bud.references,
                                vim.tbl_extend("force", opts {
                                        desc = "Find references",
                                })
                        )

                        vim.keymap.set(
                                "n",
                                "K",
                                vim.lsp.bud.hover,
                                vim.tbl_extend("force", opts {
                                        desc = "Show documentation",
                                })
                        )

                        vim.keymap.set(
                                "n",
                                "<leader>rn",
                                vim.lsp.bud.rename,
                                vim.tbl_extend("force", opts {
                                        desc = "Rename symbol",
                                })
                        )
                end,
        })
end







