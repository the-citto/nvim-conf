local M = {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "williamboman/mason-lspconfig.nvim" },
		{ "saghen/blink.cmp" },
	},
}

-- REMEMBER: update Mason lspconfig

M.config = function()
	local capabilities = require("blink.cmp").get_lsp_capabilities()
	vim.lsp.config("clangd", { capabilities = capabilities })
	vim.lsp.config("neocmake", { capabipities = capabilities })
	-- vim.lsp.config("cssls", { capabilities = capabilities })
	vim.lsp.config("denols", { capabilities = capabilities })
	vim.lsp.config("docker_compose_language_service", { capabilities = capabilities })
	vim.lsp.config("dockerls", { capabilities = capabilities })
	vim.lsp.config("emmet_ls", { capabilities = capabilities })
	vim.lsp.config("gh_actions_ls", { capabilities = capabilities })
	vim.lsp.config("golangci_lint_ls", { capabilities = capabilities })
	vim.lsp.config("gopls", { capabilities = capabilities })
	-- vim.lsp.config("html", { capabilities = capabilities })
	-- vim.lsp.config("htmx", { capabilities = capabilities })
	-- vim.lsp.config("jinja_lsp", { capabilities = capabilities })
	vim.lsp.config("jsonls", { capabilities = capabilities })
	vim.lsp.config("just", {
		capabilities = capabilities,
		handlers = {
			["textDocument/publishDiagnostics"] = function() end,
		},
	})
	vim.lsp.config("lua_ls", {
		capabilities = capabilities,
		settings = {
			Lua = {
				diagnostics = {
					disable = {
						"missing-fields",
					},
				},
			},
		},
	})
	vim.lsp.config("marksman", { capabilities = capabilities })
	vim.lsp.config("pyright", { capabilities = capabilities })
	vim.lsp.config("ruff", { capabilities = capabilities })
	vim.lsp.config("rust_analyzer", { capabilities = capabilities })
	-- vim.lsp.config("taplo", { capabilities = capabilities })
	vim.lsp.config("tombi", { capabilities = capabilities })
	vim.lsp.config("tailwindcss", {
		capabilities = capabilities,
		root_dir = require("lspconfig").util.root_pattern("deno.json", "deno.jsonc", ".git"),
	})
	vim.lsp.config("terraformls", { capabilities = capabilities })
	vim.lsp.config("tflint", { capabilities = capabilities })
	-- vim.lsp.config("ts_ls", { capabilities = capabilities })
	local is_windows = vim.fn.getcwd():match("^/mnt/[a-zA-Z]/") ~= nil
	if is_windows then
		vim.lsp.enable("ty", false)
	else
		vim.lsp.config("ty", { capabilities = capabilities })
	end
	-- vim.lsp.config("vtsls", { capabilities = capabilities })
	vim.lsp.config("yamlls", { capabilities = capabilities })
	vim.lsp.config("zls", { capabilities = capabilities })
	vim.diagnostic.config({
		virtual_text = true,
		underline = false,
	})
	local no_jump_servers = { "ty", "ruff" }
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("UserLspConfig", {}),
		callback = function(ev)
			local client = vim.lsp.get_client_by_id(ev.data.client_id)
			if not client then
				return
			end
			if client.name == "ruff" then
				client.server_capabilities.semanticTokensProvider = nil
			end
			for _, no_jump_server in ipairs(no_jump_servers) do
				if no_jump_server == client.name then
					client.server_capabilities.definitionProvider = false
					client.server_capabilities.completionProvider = nil
				end
			end
			vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
			local buffer = ev.buf
			vim.keymap.set("n", "<leader>d", vim.lsp.buf.definition, { buffer = buffer, desc = "jump to definition" })
		end,
	})
end

return M
