-- Enable all LSP's
vim.lsp.enable({'lua_ls', 'pyright', 'clangd', 'jsonls', 'html', 'vimls', 'nixd'})


-- Neovim Lspattach function to apply to all LSP's
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp', {}),
    callback = function (args)
	vim.o.signcolumn = 'yes:1'
	local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
	if client:supports_method('textDocument/completion') then
	    vim.o.complete = 'o,.,w,b,u'
	    vim.o.completeopt = 'menu,menuone,popup,noinsert'
	    vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = true})
	end
    end

})
-- Diagnostics
vim.diagnostic.config({
    -- Use the default configuration
    -- virtual_lines = true
    virtual_lines = {
	-- Only show virtual line diagnostics for the current cursor line
	current_line = true
    },
})

vim.lsp.config("lua_ls", {
    settings = {
	Lua = {
	    runtime = {
		version = "LuaJIT",
	    },
	    diagnostics = {
		globals = {
		    "vim",
		    "require",
		},
	    },
	    workspace = {
		library = vim.api.nvim_get_runtime_file("", true),
	    },
	    telemetry = {
		enable = false,
	    },
	},
    },

})

vim.lsp.config("nixd", {
    settings = {
	nixd = {
	    nixpkgs = {
		expr = "import <nixpkgs> { }",
	    },
	    formatting = {
		command = { "nixfmt" },
	    },
	},
    },
})
