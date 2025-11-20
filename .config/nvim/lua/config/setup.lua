
-- Validate and initiate packer
local post_setup = require('config.post_setup')
local packer_loader = require('plugins.packer_loader').validate()
local utils = require('config.utils')

-- Get packer
local packer = utils.get_package('packer')

if packer then
	utils.set_packer_window(packer)

	-- Configure plugins and manager
	packer.startup( function(use)
		print('INFO: Starting up...')
		use { 'wbthomason/packer.nvim' }											      -- Package manager
		use { 'karb94/neoscroll.nvim' }    			      							-- Scroll
		use { 'vmchale/dhall-vim' }         		      							-- Dhall highlighting
		use { 'hrsh7th/cmp-nvim-lsp' }	    		      							-- Autocompletion
		use { 'hrsh7th/cmp-buffer' }        		      							-- Autocompletion
		use { 'hrsh7th/cmp-path' }		    		      							  -- Autocompletion
		use { 'hrsh7th/cmp-cmdline' }       		      							-- Autocompletion
		use { 'hrsh7th/nvim-cmp' }					      							    -- Autocompletion
		use { 'ryanoasis/vim-devicons' }   			      							-- Icons
		use { 'gen740/SmoothCursor.nvim' }                					-- Cursor animation
		use { 'lambdalisue/vim-nerdfont' }											    -- Fonts and icons
		use { 'nvim-tree/nvim-web-devicons' }										    -- Fern dependecy
		use { 'rebelot/kanagawa.nvim' }					  							    -- Theme
		use { 'tomasr/molokai' }                          					-- Theme
		use { 'ku1ik/vim-monokai' }                       					-- Theme
		use { 'ayu-theme/ayu-vim' }                       					-- Theme
		use { 'drewxs/ash.nvim' }		    			  							      -- Theme
		use { 'nyoom-engineering/oxocarbon.nvim' }        					-- Theme
		use { 'catppuccin/nvim', as = 'catppuccin' }      					-- Theme
		use { 'rose-pine/neovim', as = 'rose-pine' }      					-- Theme
		use { 'tiagovla/tokyodark.nvim' }				  							    -- Theme
		use { 'Yazeed1s/minimal.nvim' }					  							    -- Theme
		use { 'olimorris/onedarkpro.nvim' }												  -- Theme
		use { 'embark-theme/vim', as = 'embark' } 								  -- Theme
		use { 'meatballs/notebook.nvim' }                 					-- Jupyter renderer
		use { 'windwp/nvim-autopairs' }					  							    -- Auto enclosing chars 
		use	{ 'ibhagwan/fzf-lua' }					      							    -- Fuzzy finder improved
		use { 'nvim-treesitter/nvim-treesitter' }									  -- Syntax stuff
		use { 'akinsho/bufferline.nvim', tag = '*' }      					-- Tabs
		use { 'williamboman/mason.nvim' }				  							    -- Lsp stuff
		use { 'williamboman/mason-lspconfig.nvim' }       					-- Lsp stupp
		use { 'neovim/nvim-lspconfig'}					  							    -- Lsp
		use { 'nvim-lualine/lualine.nvim' }				  							  -- Status line
		use { 'MeanderingProgrammer/render-markdown.nvim' }         -- Markdown render in nvim
		use { 'rlychrisg/keepcursor.nvim' }												  -- Cursor position
    use { 'MunifTanjim/nui.nvim' }                              -- Noice dependency
		use { 'folke/noice.nvim'  }                                 -- CMD bar
		use { 'hedyhli/outline.nvim' }													    -- Lateral symbols
		use { 'shellRaining/hlchunk.nvim' }												  -- Identation guides
		use { 'bassamsdata/namu.nvim' }													    -- Centred symbols
		use { 'nvim-lua/plenary.nvim' }													    -- Buffer manager basic dependency		
		use { 'j-morano/buffer_manager.nvim' }											-- Buffer manager
	 	use	{ 'Pocco81/true-zen.nvim' }													    -- Zen mode
		use { 'f-person/git-blame.nvim' }												    -- Git blame
		use { 'sindrets/diffview.nvim' }										        -- optional - Diff integration
		use { 'NeogitOrg/neogit' }														      -- Git features
		use { 'folke/tokyonight.nvim' }													    -- Theme
		use { 'dgagn/diagflow.nvim' }													      -- Highlighting
		use { 'rmagatti/goto-preview' }													    -- Get previews
		use { 'mg979/vim-visual-multi' }												    -- Multiple cursors
		use { 'otavioschwanck/cool-substitute.nvim'}
		use { 'mbbill/undotree' }
		use { 'catgoose/nvim-colorizer.lua' }
		use { 'tzachar/local-highlight.nvim' }
    use { 'sphamba/smear-cursor.nvim' }
    use {'everviolet/nvim', as = 'everviolet' }
    use { 'bettervim/yugen.nvim' }
    use {"savq/melange-nvim" }
    use 'datsfilipe/vesper.nvim'
    use "thesimonho/kanagawa-paper.nvim"
    use "sainnhe/gruvbox-material"
    use "morhetz/gruvbox"
    use 'projekt0n/github-nvim-theme'
    use "sainnhe/sonokai"
    use 'wesleimp/min-theme.nvim'
    use "egerhether/heatherfield.nvim"
    use 'febyeji/bluehour.nvim'
    use ({ 'rachartier/tiny-glimmer.nvim',
      config = function()
          require('tiny-glimmer').setup()
      end
    })
    use ({
      "wtfox/jellybeans.nvim",
      config = function()
        require('jellybeans').setup({
          style = "dark", -- "dark" or "light"
          transparent = false,
          italics = true,
          flat_ui = true, -- toggles "flat UI" for pickers
          palette = nil, -- specify a palette variant: nil (default/"vibrant") or "jellybeans_muted"
          plugins = {
            all = false,
            auto = true, -- will read lazy.nvim and apply the colors for plugins that are installed
          },
        })
      end
    })
    use ({ "comfysage/cuddlefish.nvim",
      config = function()
        require('cuddlefish').setup({
          theme = {
          accent = 'pink',
        },
        editor = {
          transparent_background = false,
        },
        style = {
          tabline = { 'reverse' },
          search = { 'italic', 'reverse' },
          incsearch = { 'italic', 'reverse' },
          types = { 'italic' },
          keyword = { 'italic' },
          comment = { 'italic' },
        }
        })
      end
    })
		require('colorizer').setup()
		require'cool-substitute'.setup({
		  setup_keybindings = true,
		  mappings = {
		  start = 'gm', -- Mark word / region
		  start_and_edit = 'gM', -- Mark word / region and also edit
		  start_and_edit_word = 'g!M', -- Mark word / region and also edit.  Edit only full word.
		  start_word = 'g!m', -- Mark word / region. Edit only full word
		  apply_substitute_and_next = 'M', -- Start substitution / Go to next substitution
		  apply_substitute_and_prev = '<C-b>', -- same as M but backwards
		  apply_substitute_all = 'ga', -- Substitute all
		  force_terminate_substitute = 'g!!', -- Terminate macro (if some bug happens)
		  terminate_substitute = '<esc>', -- Terminate macro
		  skip_substitute = 'n', -- Skip this occurrence
		  goto_next = '<C-j>', -- Go to next occurence
		  goto_previous = '<C-k>', -- Go to previous occurrence
		  },
		  reg_char = 'o', -- letter to save macro (Dont use number or uppercase here)
		  mark_char = 't', -- mark the position at start of macro
		  writing_substitution_color = "#ECBE7B", -- for status line
		  applying_substitution_color = "#98be65", -- for status line
		  edit_word_when_starting_with_substitute_key = true -- (press M to mark and edit when not executing anything anything)
		})
    use ({
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        requires = { {"nvim-lua/plenary.nvim"} },
        config = function()
          require('harpoon').setup()
        end
    })
    use ({
      "vague2k/vague.nvim",
      config = function()
        require("vague").setup()
      end
    })
    use ({ "typicode/bg.nvim" })
    use ({ 'junegunn/fzf' })
    use ({ 'junegunn/fzf.vim' })
    use ({ 'nanotee/zoxide.vim' })
    use { 'axkirillov/hbac.nvim' }
    require("hbac").setup({
      autoclose = true,
      threshold = 1,
      close_command = function(bufnr)
        vim.api.nvim_buf_delete(bufnr, {})
      end,
      close_buffers_with_windows = false,
    })
    use {
      "anuvyklack/windows.nvim",
      requires = {
        "anuvyklack/middleclass",
        "anuvyklack/animation.nvim"
      },
      config = function()
        vim.o.winwidth = 10
        vim.o.winminwidth = 10
        vim.o.equalalways = false
        require('windows').setup()
      end
    }
    -- use 'rcarriga/nvim-notify'

    use { 'TaDaa/vimade' }
    require('packer').startup(function()
      use({
        'TaDaa/vimade',
        config = function ()
          require('vimade').setup({
            recipe = {'default', {animate = false}},
            ncmode = 'buffers',
            fadelevel = 0.4,
            tint = {},
            -- see the lazy.nvim config above or `Lua defaults` for full breakdown
          })
        end,
      })
    end)

    use ({ 'fenetikm/falcon' })
    use ({ 'nvim-lua/plenary.nvim' })
    use ({ 'stevearc/dressing.nvim' }) -- optional for vim.ui.select
    use ({ 'mfussenegger/nvim-dap' })
    use({
        "olimorris/codecompanion.nvim",
        requires = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
        }
    })
    require("codecompanion").setup({
        default_adapter = "openai",
        adapters = {
          deepseek = function()
            local DS_KEY = os.getenv("DS_KEY")
            return require("codecompanion.adapters").extend("deepseek", {
              env = {
                api_key = DS_KEY,
              },
            })
          end,
        },
        strategies = {
          chat = { adapter = "deepseek", },
          inline = { adapter = "deepseek" },
          agent = { adapter = "deepseek" },
        },
    })

    use 'nvim-tree/nvim-tree.lua'
    -- OR setup with some options
    require("nvim-tree").setup({
      sort = {
        sorter = "case_sensitive",
      },
      view = {
        width = 30,
      },
      renderer = {
        group_empty = true,
      },
      filters = {
        dotfiles = true,
      },
    })


		-- Load plugins
		if packer_loader then
			print('INFO: Sync plugins...')
			packer.sync()
		end

		-- Load plugins config
		print('INFO: Loading plugins config...')
		require('plugins.lualine')				   -- Line status bar
		require('plugins.noice')				   -- CMD line
		require('plugins.fzflua')				   -- Improved fuzzy finder with Lua
		require('plugins.cmp')		      		   -- Autocompletion
		-- require('plugins.bufferline')	  		   -- Buffers like tabs
		require('plugins.lspconfig')      		   -- More lsp stuff
		require('plugins.mason')		  		   -- Lsp stuff
		require('plugins.notebooks')      		   -- Jupyter notebooks
		require('plugins.render_markdown')		   -- Markdown viewer
		require('plugins.keepcursor')              -- Cursor position
		require('plugins.outline')				   -- Lateral symbols navigator
		require('plugins.autopairs')			   -- Auto pairs
		require('plugins.hlchunk')				   -- Indent highlight
		require('plugins.namu')					   -- Centred symbols
		require('plugins.buffer_manager')		   -- Buffer manager
		require('plugins.gitblame')				   -- Git stuff
		require('plugins.diagflow')				   -- Diagnostig messages
		require('plugins.goto_preview')			   -- Get previews
	  -- require('plugins.smoothcursor') -- Cursor animation
		print('INFO: Startup completed!')
	end)

	-- Activate autocommands
	post_setup.packer_autoload()
	post_setup.treesitter_autoload()
	-- post_setup.fern_setup()
	-- post_setup.fern_autoload()

end

