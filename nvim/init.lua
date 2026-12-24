-- =============================================================================
-- Neovim configuration (single file)

-- -----------------------------------------------------------------------------
-- 1. Options and autocmds
-- -----------------------------------------------------------------------------

-- Disable unused providers to keep startup light.
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Base46 (NvChad's theme engine) compiles highlight sets into this directory.
vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46_cache/"

vim.g.mapleader = " "

local opt = vim.opt

-- Editing
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.swapfile = false
opt.timeout = false

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = -1

-- Appearance and scrolling
opt.cursorline = true
opt.smoothscroll = true
opt.scrolloff = 0
opt.wrap = true
opt.linebreak = true
opt.termguicolors = true

-- Folds: start with everything expanded.
opt.foldlevel = 99
opt.foldlevelstart = 99

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	desc = "Move help windows to the far right split",
	callback = function()
		if vim.fn.winnr("$") > 1 then
			vim.cmd.wincmd("L")
		end
	end,
})

-- -----------------------------------------------------------------------------
-- 2. Keymaps (global; plugin-specific mappings live in their sections)
-- -----------------------------------------------------------------------------

vim.keymap.set("n", "<leader>c", ":", { desc = "Command" })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
vim.keymap.set("n", "<leader>S", "<cmd>so<CR>", { desc = "Source config" })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- -----------------------------------------------------------------------------
-- 3. Plugins (all declarations in one place, before any plugin setup)
-- -----------------------------------------------------------------------------

vim.pack.add({
	-- NvChad UI: tabufline/statusline/Nvdash/NvCheatsheet + base46 themes
	"https://github.com/NvChad/ui",
	"https://github.com/NvChad/base46",
	"https://github.com/NvChad/volt",

	-- UI
	"https://github.com/folke/todo-comments.nvim",
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/folke/which-key.nvim",
	"https://github.com/kosayoda/nvim-lightbulb",
	-- markdown
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",

	-- Treesitter
	"https://github.com/nvim-treesitter/nvim-treesitter",

	-- Snippets and completion
	"https://github.com/rafamadriz/friendly-snippets",
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/hrsh7th/nvim-cmp",
	"https://github.com/hrsh7th/cmp-nvim-lsp",
	"https://github.com/saadparwaiz1/cmp_luasnip",
	"https://github.com/hrsh7th/cmp-buffer",
	"https://github.com/hrsh7th/cmp-cmdline",
	"https://github.com/hrsh7th/cmp-path",
	"https://github.com/windwp/nvim-autopairs",
	"https://github.com/hrsh7th/cmp-calc",

	-- Formatting
	"https://github.com/stevearc/conform.nvim",

	-- Picker
	"https://github.com/ibhagwan/fzf-lua",

	-- Diagnostics and code actions
	"https://github.com/rachartier/tiny-inline-diagnostic.nvim",
	"https://github.com/rachartier/tiny-code-action.nvim",

	-- Animations
	"https://github.com/rachartier/tiny-glimmer.nvim",

	-- Navigation and file management
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/folke/flash.nvim",

	-- Folds
	"https://github.com/kevinhwang91/nvim-ufo",
	"https://github.com/kevinhwang91/promise-async",

	-- AI completion
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/milanglacier/minuet-ai.nvim",

	-- Git
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/NeogitOrg/neogit",
	"https://github.com/esmuellert/codediff.nvim",
	"https://github.com/m00qek/baleia.nvim",
})

-- -----------------------------------------------------------------------------
-- 4. UI: NvChad (base46 theme + statusline, tabufline, dashboard), icons,
--    diagnostics, and animations
-- -----------------------------------------------------------------------------

-- Compile and load the base46 theme/integrations from lua/chadrc.lua.
require("base46").load_all_highlights()
-- Install NvChad's statusline, tabufline (lazy), :Nvdash, :NvCheatsheet, ...
require("nvchad")
vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment" })

require("todo-comments").setup()
require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

require("which-key").setup({
	preset = "helix",
	spec = {
		{ "gs", group = "surround", mode = { "n", "x", "v" } },
	},
})

require("tiny-inline-diagnostic").setup({
	options = {
		multilines = { enabled = true, always_show = true },
	},
})
vim.diagnostic.config({ virtual_text = false })

require("tiny-glimmer").setup({
	overwrite = {
		yank = { enabled = true, default_animation = "fade" },
		paste = { enabled = true, default_animation = "fade" },
		search = { enabled = true, default_animation = "fade" },
		undo = { enabled = true, default_animation = "fade" },
		redo = { enabled = true, default_animation = "fade" },
	},
	animations = {
		fade = { max_duration = 500, min_duration = 50, lingering_time = 0 },
	},
})

-- -----------------------------------------------------------------------------
-- 5. Editing helpers: text objects, autopairs, jumping, folds, file manager
-- -----------------------------------------------------------------------------

require("mini.surround").setup()
require("mini.ai").setup({})
require("nvim-autopairs").setup({})

-- Flash navigation
require("flash").setup()
vim.keymap.set({ "n", "x", "o" }, "<CR>", function()
	require("flash").jump()
end, { desc = "Flash jump" })

-- Folds: treesitter when available, indent as fallback
require("ufo").setup({
	provider_selector = function()
		return { "treesitter", "indent" }
	end,
})
vim.keymap.set("n", "zR", require("ufo").openAllFolds)
vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
vim.keymap.set("n", "zK", require("ufo").peekFoldedLinesUnderCursor)

-- File manager
require("oil").setup({
	columns = {
		"icon",
		"permissions",
		"size",
		"mtime",
	},
	delete_to_trash = false,
	view_options = { show_hidden = true },
})
vim.keymap.set("n", "<leader>e", function()
	require("oil").open()
end, { desc = "Open oil" })

-- -----------------------------------------------------------------------------
-- 6. Treesitter: parser setup and installed languages
-- -----------------------------------------------------------------------------

local ts = require("nvim-treesitter")
ts.setup()
ts.install({
	"c",
	"cpp",
	"dart",
	"java",
	"lua",
	"python",
	"rust",
	"zig",
	"markdown",
	"markdown_inline",
	"json",
	"go",
	"regex",
	"typst",
})

-- -----------------------------------------------------------------------------
-- 7. Completion: snippets, autopairs integration, cmp sources and mappings
-- -----------------------------------------------------------------------------

do
	require("luasnip.loaders.from_vscode").lazy_load()

	local cmp = require("cmp")
	local luasnip = require("luasnip")
	-- NvChad's completion look (base46 popup + kind icons + window borders).
	local nvchad_cmp = require("nvchad.cmp")

	-- Close pairs automatically when a completion is accepted.
	cmp.event:on("confirm_done", require("nvim-autopairs.completion.cmp").on_confirm_done())

	local function jump(dir)
		return cmp.mapping(function(fallback)
			if cmp.visible() then
				if dir > 0 then
					cmp.select_next_item()
				else
					cmp.select_prev_item()
				end
			elseif luasnip.locally_jumpable(dir) then
				luasnip.jump(dir)
			else
				fallback()
			end
		end, { "i", "s" })
	end

	cmp.setup({
		completion = { completeopt = "menu,menuone,noselect" },
		window = nvchad_cmp.window,
		formatting = nvchad_cmp.formatting,
		experimental = { ghost_text = { hl_group = "CmpGhostText" } },
		snippet = {
			expand = function(args)
				luasnip.lsp_expand(args.body)
			end,
		},
		sources = vim.tbl_map(function(name)
			return { name = name, keyword_length = 1 }
		end, { "calc", "nvim_lsp", "path", "buffer", "luasnip" }),
		mapping = {
			-- Super-Tab: complete, then jump through snippet stops.
			["<Tab>"] = jump(1),
			["<S-Tab>"] = jump(-1),
			["<CR>"] = cmp.mapping(function(fallback)
				if not cmp.visible() then
					return fallback()
				end
				if luasnip.expandable() then
					return luasnip.expand()
				end
				cmp.confirm({ select = true })
			end),
		},
	})

	-- Cmdline completion gets the same popup look.
	for _, cmdtype in ipairs({ "/", "?" }) do
		cmp.setup.cmdline(cmdtype, {
			window = nvchad_cmp.window,
			mapping = cmp.mapping.preset.cmdline(),
			sources = { { name = "buffer" } },
		})
	end
	cmp.setup.cmdline(":", {
		window = nvchad_cmp.window,
		mapping = cmp.mapping.preset.cmdline(),
		sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
	})
end

-- -----------------------------------------------------------------------------
-- 8. LSP: shared capabilities plus per-server settings
-- -----------------------------------------------------------------------------

do
	-- Applied to all servers unless overridden by a specific config.
	vim.lsp.config("*", {
		capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities()),
	})

	local servers = {
		-- C / C++
		clangd = {
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
				"--header-insertion=iwyu",
				"--completion-style=detailed",
			},
			filetypes = { "c", "c.doxygen", "cpp", "cpp.doxygen", "objc", "objcpp", "cuda" },
			root_markers = {
				".clangd",
				".clang-tidy",
				".clang-format",
				"compile_commands.json",
				"compile_flags.txt",
				"configure.ac",
				".git",
			},
			capabilities = {
				offsetEncoding = { "utf-8", "utf-16" },
			},
		},

		-- Zig
		zls = {
			cmd = { "zls" },
			filetypes = { "zig", "zir" },
			root_markers = { "zls.json", "build.zig", ".git" },
			workspace_required = false,
		},

		-- Go
		gopls = {
			cmd = { "gopls" },
			filetypes = { "go", "gomod", "gowork", "gotmpl" },
			root_markers = { "go.work", "go.mod", ".git" },
			settings = {
				gopls = {
					semanticTokens = true,
					analyses = {
						unusedparams = true,
					},
					staticcheck = true,
				},
			},
		},

		-- Markdown
		marksman = {
			cmd = { "marksman", "server" },
			filetypes = { "markdown", "markdown.mdx" },
			root_markers = { ".marksman.toml", ".git" },
		},

		-- Python: type checker
		basedpyright = {
			cmd = { "basedpyright-langserver", "--stdio" },
			filetypes = { "python" },
			root_markers = {
				"pyrightconfig.json",
				"pyproject.toml",
				"setup.py",
				"setup.cfg",
				"requirements.txt",
				"Pipfile",
				".git",
			},
			settings = {
				basedpyright = {
					analysis = {
						autoSearchPaths = true,
						diagnosticMode = "openFilesOnly",
					},
					disableTaggedHints = true,
				},
			},
		},

		-- Python: linter / formatter
		ruff = {
			cmd = { "ruff", "server" },
			filetypes = { "python" },
			root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
		},

		-- Java
		jdtls = {
			cmd = function(dispatchers, config)
				local data_dir = vim.fn.stdpath("cache") .. "/jdtls/workspace"
				if config and config.root_dir then
					data_dir = data_dir .. "/" .. vim.fn.fnamemodify(config.root_dir, ":p:h:t")
				end
				return vim.lsp.rpc.start({ "jdtls", "-data", data_dir }, dispatchers, {
					cwd = config and config.cmd_cwd,
					env = config and config.cmd_env,
					detached = config and config.detached,
				})
			end,
			filetypes = { "java" },
			root_markers = {
				"mvnw",
				"gradlew",
				"settings.gradle",
				"settings.gradle.kts",
				"pom.xml",
				"build.gradle",
				"build.gradle.kts",
				".git",
			},
		},

		-- Typst
		tinymist = {
			cmd = { "tinymist" },
			filetypes = { "typst" },
			root_markers = { ".git" },
			on_attach = function(client, bufnr)
				vim.api.nvim_buf_create_user_command(bufnr, "TinymistPreview", function()
					client:exec_cmd({
						title = "Start Typst Preview",
						command = "tinymist.startDefaultPreview",
					}, { bufnr = bufnr })
				end, { desc = "Open Typst browser preview" })
			end,
		},

		-- Lua
		lua_ls = {
			cmd = { "lua-language-server" },
			filetypes = { "lua" },
			root_markers = {
				".luarc.json",
				".luarc.jsonc",
				".stylua.toml",
				"stylua.toml",
				"selene.toml",
				".git",
			},
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					workspace = {
						checkThirdParty = false,
						library = {
							vim.env.VIMRUNTIME,
						},
					},
					codeLens = { enable = true },
					hint = { enable = true, semicolon = "Disable" },
				},
			},
		},

		-- Rust
		rust_analyzer = {
			cmd = { "rust-analyzer" },
			filetypes = { "rust" },
			root_markers = { "Cargo.toml", "rust-project.json", ".git" },
			settings = {
				["rust-analyzer"] = {
					cargo = {
						allFeatures = true,
					},
					check = {
						command = "clippy",
					},
					lens = {
						enable = true,
					},
					checkOnSave = true,
				},
			},
		},

		-- TOML
		tombi = {
			cmd = { "tombi", "lsp" },
			filetypes = { "toml" },
			root_markers = { "tombi.toml", "pyproject.toml", ".git" },
		},

		-- Dart / Flutter
		dartls = {
			cmd = { "dart", "language-server", "--protocol=lsp" },
			filetypes = { "dart" },
			root_markers = { "pubspec.yaml", ".git" },
			init_options = {
				closingLabels = true,
				flutterOutline = true,
				onlyAnalyzeProjectsWithOpenFiles = true,
				outline = true,
				suggestFromUnimportedLibraries = true,
			},
			settings = {
				dart = {
					completeFunctionCalls = true,
					showTodos = true,
				},
			},
		},

		-- JSON
		jsonls = {
			cmd = { "vscode-json-language-server", "--stdio" },
			filetypes = { "json", "jsonc" },
			root_markers = { ".git" },
			init_options = {
				provideFormatter = true,
			},
		},
	}

	for name, config in pairs(servers) do
		vim.lsp.config(name, config)
		vim.lsp.enable(name)
	end
end

-- -----------------------------------------------------------------------------
-- 9. Formatting (conform.nvim)
-- -----------------------------------------------------------------------------

require("conform").setup({
	formatters_by_ft = {
		c = { "clang-format" },
		cpp = { "clang-format" },
		dart = { "dart_format" },
		go = { "goimports" },
		json = { "prettier" },
		jsonc = { "prettier" },
		lua = { "stylua" },
		markdown = { "prettier" },
		python = { "ruff_format" },
		rust = { "rustfmt" },
		toml = { "tombi" },
		typst = { "typstyle" },
		zig = { "zigfmt" },
		java = { "astyle" },
	},
	formatters = {
		astyle = {
			command = "astyle",
			args = { "--style=java", "--indent=spaces=2" },
			stdin = true,
		},
	},
	default_format_opts = { lsp_format = "fallback" },
	format_on_save = {},
})

-- -----------------------------------------------------------------------------
-- 10. Picker (fzf-lua) and its keymaps
-- -----------------------------------------------------------------------------

do
	local fzf = require("fzf-lua")
	fzf.setup({})

	for _, map in ipairs({
		{ "<leader>f", fzf.files, "Files" },
		{ "<leader>g", fzf.live_grep, "Grep" },
		{ "<leader>G", fzf.grep_project, "Grep project" },
		{ "<leader>t", fzf.tabs, "Tabs" },
		{ "<leader>b", fzf.buffers, "Buffers" },
		{ "<leader>u", fzf.undotree, "Undo tree" },
		{ "<leader>h", fzf.help_tags, "Help tags" },
		{ "<leader>d", fzf.diagnostics_document, "Diagnostics (buffer)" },
		{ "<leader>D", fzf.diagnostics_workspace, "Diagnostics (workspace)" },
		{ "<leader>s", fzf.treesitter, "Treesitter" },
	}) do
		vim.keymap.set("n", map[1], map[2], { desc = map[3] })
	end
end

-- -----------------------------------------------------------------------------
-- 11. Code actions and lightbulb indicator
-- -----------------------------------------------------------------------------

require("tiny-code-action").setup({ picker = { "fzf-lua" } })
vim.keymap.set("n", "<leader>a", function()
	require("tiny-code-action").code_action()
end, { desc = "Code action" })

require("nvim-lightbulb").setup({
	autocmd = { enabled = true },
})

-- -----------------------------------------------------------------------------
-- 12. Git
-- -----------------------------------------------------------------------------

-- Sets the buffer vars the NvChad statusline reads for branch/changes.
require("gitsigns").setup({})
require("neogit").setup({})

-- -----------------------------------------------------------------------------
-- 13. AI completion (minuet + Ollama, local FIM model) — enabled on startup
--     :ToggleAI  on/off     :AIStatus  diagnose     <C-l>  accept suggestion
--     <Esc>  dismiss suggestion + leave insert mode + clear search highlight
--     Needs the model loaded: ollama run wisp-2.1-1.5b
-- -----------------------------------------------------------------------------

do
	-- Local FIM autocomplete via minuet (no duet / no cloud provider).
	local minuet_enabled = false

	-- Ollama applies the FIM template from the model's Modelfile and its
	-- /v1/completions endpoint honours `suffix`, so send raw context only.
	local minuet_provider = {
		api_key = "TERM", -- placeholder; Ollama needs no key
		name = "Wisp (Ollama)",
		end_point = "http://127.0.0.1:11434/v1/completions",
		model = "wisp-2.1-1.5b",
		stream = true,
		optional = { max_tokens = 128, temperature = 0 },
		template = {
			prompt = function(before, _, _)
				return before
			end,
			suffix = function(_, after, _)
				return after
			end,
		},
	}

	local function minuet_configure()
		require("minuet").setup({
			provider = "openai_fim_compatible",
			n_completions = 1, -- local model: one candidate, cheaper
			context_window = 16000, -- chars sent to the model (~4K tokens)
			debounce = 300,
			throttle = 500,
			request_timeout = 5,
			provider_options = { openai_fim_compatible = minuet_provider },
			virtualtext = {
				auto_trigger_ft = {}, -- driven by our own flag so :ToggleAI sticks
				keymap = { accept = "<C-l>" },
			},
		})
	end

	local function minuet_flag(value)
		for _, b in ipairs(vim.api.nvim_list_bufs()) do
			if vim.api.nvim_buf_is_valid(b) then
				vim.b[b].minuet_virtual_text_auto_trigger = value
			end
		end
	end

	local function minuet_set(state)
		minuet_enabled = state
		minuet_configure()

		if state then
			vim.b.minuet_virtual_text_auto_trigger = true
			minuet_flag(true)
			local aug = vim.api.nvim_create_augroup("MinuetAutoTrigger", { clear = true })
			vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
				group = aug,
				callback = function()
					if minuet_enabled then
						vim.b.minuet_virtual_text_auto_trigger = true
					end
				end,
			})
		else
			minuet_flag(false)
			pcall(vim.api.nvim_del_augroup_by_name, "MinuetAutoTrigger")
		end
	end

	local function minuet_status()
		local ok, cfg = pcall(function()
			return require("minuet").config
		end)
		if not ok then
			print("minuet not loaded: " .. tostring(cfg))
			return
		end
		local o = (cfg.provider_options and cfg.provider_options[cfg.provider]) or {}
		print(
			string.format(
				"backend : %s\ntoggle  : %s\nendpoint: %s (http %s)\nmodel   : %s\nbuffer  : auto-trigger %s",
				o.name or "?",
				minuet_enabled and "ON" or "OFF",
				o.end_point or "?",
				vim.trim(
					vim.fn.system({
						"curl",
						"-s",
						"-m",
						"2",
						"-o",
						"/dev/null",
						"-w",
						"%{http_code}",
						o.end_point or "",
					})
				),
				o.model or "?",
				tostring(vim.b.minuet_virtual_text_auto_trigger)
			)
		)
	end

	vim.api.nvim_create_user_command("ToggleAI", function()
		minuet_set(not minuet_enabled)
		vim.notify("AI completion " .. (minuet_enabled and "enabled" or "disabled"), vim.log.levels.INFO)
	end, { desc = "Toggle AI completion (minuet)" })

	vim.api.nvim_create_user_command("AIStatus", minuet_status, { desc = "Show AI completion status" })

	-- <Esc> does everything at once: dismiss a visible minuet suggestion,
	-- leave insert mode, and clear the search highlight (matching the
	-- normal-mode <Esc> mapping defined above).
	vim.keymap.set("i", "<Esc>", function()
		local ok, action = pcall(function()
			return require("minuet.virtualtext").action
		end)
		if ok and action.is_visible() then
			action.dismiss()
		end
		vim.cmd.nohlsearch()
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
	end, { desc = "Dismiss minuet suggestion + normal Esc", silent = true })

	minuet_configure()
	minuet_set(true)
end

-- markdown preview

require("render-markdown").setup({
	anti_conceal = {
		enabled = false,
	},
})
