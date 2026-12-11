return {
	{
		"williamboman/mason.nvim",
		-- version = "v1.11.0",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		opts = {
			auto_install = true,
			-- manually install packages that do not exist in this list please
			ensure_installed = { "zls", "gopls", "ts_ls", "clangd", "buf_ls" },
		},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
			-- lua
			vim.lsp.config["lua_ls"] = {
				cmd = { "lua-language-server" },
				capabilities = capabilities,
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
						},
						diagnostics = {
							globals = { "vim", "love" },
						},
						workspace = {
							library = {
								vim.api.nvim_get_runtime_file("", true),
								vim.fn.expand("~/.local/share/love2d"),
							},
							checkThirdParty = false,
						},
						telemetry = {
							enable = false,
						},
					},
				},
			}
			vim.lsp.enable("lua_ls")

			-- rust: run clippy instead of `cargo check` on save
			vim.lsp.config["rust_analyzer"] = {
				capabilities = capabilities,
				settings = {
					["rust-analyzer"] = {
						diagnostics = { enable = false },
						check = { command = "clippy" },
					},
				},
			}
			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*.rs",
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			})
			-- end rust

			vim.lsp.config["ts_ls"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["eslint"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["zls"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["yamlls"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["tailwindcss"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["gopls"] = {
				capabilities = capabilities,
			}

			-- nix
			vim.lsp.config["nil_ls"] = {
				capabilities = capabilities,
			}

			-- protocol buffer
			vim.lsp.config["buf_ls"] = {
				capabilities = capabilities,
			}

			-- docker compose
			vim.lsp.config["docker_compose_language_service"] = {
				capabilities = capabilities,
			}

			-- cobol
			vim.lsp.config["cobol_ls"] = {
				capabilities = capabilities,
			}

			-- svelte
			vim.lsp.config["svelte"] = {
				capabilities = capabilities,
			}

			-- python
			vim.lsp.config["basedpyright"] = {
				capabilities = capabilities,
				settings = {
					basedpyright = {
						analysis = {
							typeCheckingMode = "basic",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "openFilesOnly",
						},
					},
				},
			}

			-- bash
			vim.lsp.config["bashls"] = {
				capabilities = capabilities,
			}

			-- protocol buffer
			vim.lsp.config["buf_language_server"] = {
				capabilities = capabilities,
			}

			vim.lsp.config["asm_lsp"] = {
				capabilities = capabilities,
			}

			-- cmake
			vim.lsp.config["neocmake"] = {
				capabilities = capabilities,
			}

			-- texlab
			vim.lsp.config["texlab"] = {
				capabilities = capabilities,
				settings = {
					texlab = {
						build = {
							onSave = false,
						},
						chktex = {
							onOpenAndSave = true,
							onEdit = true,
						},
						diagnosticsDelay = 300,
						latexFormatter = "latexindent",
					},
				},
			}

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "proto",
				callback = function()
					vim.lsp.enable("buf_language_server")
				end,
			})

			vim.lsp.enable({
				"ts_ls",
				"eslint",
				"zls",
				"yamlls",
				"tailwindcss",
				"gopls",
				"nil_ls",
				"buf_ls",
				"docker_compose_language_service",
				"cobol_ls",
				"svelte",
				"basedpyright",
				"bashls",
				"asm_lsp",
				"rust_analyzer",
				"sourcekit",
				"neocmake",
				"texlab",
			})
			-- lsp kepmap setting
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gi", vim.lsp.buf.implementation, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {})
			vim.keymap.set("n", "gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
			-- list all methods in a file
			-- working with go confirmed, don't know about other, keep changing as necessary
			vim.keymap.set("n", "<leader>fm", function()
				local filetype = vim.bo.filetype
				local symbols_map = {
					python = "function",
					javascript = "function",
					typescript = "function",
					java = "class",
					lua = "function",
					go = { "method", "struct", "interface" },
				}
				local symbols = symbols_map[filetype] or "function"
				require("fzf-lua").lsp_document_symbols({ symbols = symbols })
			end, {})
		end,
	},
}
