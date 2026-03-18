
-- disable netrw at the very start of your init.lua
-- This is required by nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1


vim.opt.tabstop = 4         -- Number of spaces a tab character represents
vim.opt.shiftwidth = 4      -- Number of spaces for each indentation level
vim.opt.expandtab = true    -- Use spaces instead of tabs

-- Set the ruler at 80 columns
vim.opt.textwidth = 80      -- Automatically break lines at 80 characters
vim.opt.colorcolumn = "80"  -- Display a vertical line at the 80th column

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup(
    {
        { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
        'pangloss/vim-javascript',
	{ 
	    "danymat/neogen", 
	    config = true,
	    -- Uncomment next line if you want to follow only stable versions
	    -- version = "*" 
	},
        'HerringtonDarkholme/yats.vim',
    {
      "hardhackerlabs/theme-vim",
      name = "hardhacker",
      lazy = false,
      priority = 1000,
      config = function()
        vim.g.hardhacker_hide_tilde = 1
        vim.g.hardhacker_keyword_italic = 1
        -- custom highlights
        vim.g.hardhacker_custom_highlights = {}
      end,
    },
        'MaxMEllon/vim-jsx-pretty',
        'github/copilot.vim',
        'HiPhish/rainbow-delimiters.nvim',
        'shaunsingh/nord.nvim',
        { 'projekt0n/github-nvim-theme',     name = 'github-theme' },
        'rktjmp/lush.nvim',
        'rose-pine/neovim',
        "preservim/vim-pencil",
        'marko-cerovac/material.nvim',
        {
            'MeanderingProgrammer/render-markdown.nvim',
            dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
            -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
            -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
            ---@module 'render-markdown'
            ---@type render.md.UserConfig
            opts = {},
        },
        'nvim-tree/nvim-tree.lua',
        'ThePrimeagen/harpoon',
        'lewis6991/gitsigns.nvim',
        'simrat39/symbols-outline.nvim',
        'junegunn/goyo.vim',
        'onsails/lspkind.nvim',
        'hrsh7th/cmp-nvim-lsp',
        'ray-x/lsp_signature.nvim',
        'hrsh7th/nvim-cmp',
        'SirVer/ultisnips',
        'honza/vim-snippets',
        'lervag/vimtex',
        { 'KeitaNakamura/tex-conceal.vim' },
        'dracula/vim',
        'quangnguyen30192/cmp-nvim-ultisnips',
        'kylechui/nvim-surround',
        'kyazdani42/nvim-web-devicons',
        'jalvesaq/Nvim-R',
        'ncm2/ncm2',
        'roxma/nvim-yarp',
        'gaalcaras/ncm-R',
        'preservim/nerdtree',
        'JuliaEditorSupport/julia-vim',
        'hrsh7th/cmp-nvim-lsp',
        'Vigemus/iron.nvim',
        'hrsh7th/cmp-buffer',

        'hrsh7th/cmp-path',
        'hrsh7th/cmp-cmdline',
        'hrsh7th/nvim-cmp',
        'kdheepak/cmp-latex-symbols',
        'quangnguyen30192/cmp-nvim-ultisnips',
        'martineausimon/nvim-lilypond-suite',
        -- opts = {} removed to prevent double initialization
        'williamboman/mason.nvim',
        'lmburns/kimbox',
        'williamboman/mason-lspconfig.nvim',
        'mfussenegger/nvim-lint',
        "rshkarin/mason-nvim-lint",
        {
            'nvim-lualine/lualine.nvim',
            dependencies = { 'nvim-tree/nvim-web-devicons' }
        },
        'neovim/nvim-lspconfig',
        {
            'windwp/nvim-autopairs',
            event = "InsertEnter",
            config = true
            -- use opts = {} for passing setup options
            -- this is equalent to setup({}) function
        },
        'sainnhe/gruvbox-material',
        'morhetz/gruvbox',
        'folke/tokyonight.nvim',
        {
            'mrcjkb/haskell-tools.nvim',
            version = '^3', -- Recommended
            ft = { 'haskell', 'lhaskell', 'cabal', 'cabalproject' },
        },
        -- install without yarn or npm
        {
            "iamcco/markdown-preview.nvim",
            cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
            ft = { "markdown" },
            build = function() vim.fn["mkdp#util#install"]() end,
        },
        {
            'nvim-telescope/telescope.nvim',
            tag = '0.1.6',
            -- or                              , branch = '0.1.x',
            dependencies = { 'nvim-lua/plenary.nvim' }
        },
        {
            'nvim-java/nvim-java',
            dependencies = {
                'nvim-java/lua-async-await',
                'nvim-java/nvim-java-core',
                'nvim-java/nvim-java-test',
                'nvim-java/nvim-java-dap',
                'MunifTanjim/nui.nvim',
                'mfussenegger/nvim-dap',
            },
        },
        "lukas-reineke/indent-blankline.nvim",
        {
        "scottmckendry/cyberdream.nvim",
        lazy = false,
        priority = 1000,
        },
        "ayu-theme/ayu-vim", 
    }
)

require("mason").setup()
require("mason-lspconfig").setup()

--local lspconfig = require("lspconfig")
--lspconfig.clangd.setup({})
--lspconfig.ts_ls.setup({})
--lspconfig.gopls.setup({})
--lspconfig.r_language_server.setup({})
--lspconfig.jedi_language_server.setup({})
--lspconfig.hls.setup({})


require("mason-nvim-lint").setup()
require("defaults")
require("lsp")
require("ts")
require("NT")
require("nvim-surround").setup()
require("nvim-autopairs").setup {}
require("icons")
require('ll')
require('drac')
require('gruvbox')
require('theme_switch')
require('julia_config')
require('tokyo')
require('remaps')
require('telescope')
--require('java').setup()
require('gitsigns').setup()
require("harpoon").setup({ ... })
--require('lspconfig').jdtls.setup({})
require('nord_config')
require("material_config")
require("tree_config")
require("rainbows")
require("treesitter")
require('lsp')
require("linters")
require("indentlines")
require("autocommands")
require("generalconfig")
require("iron_repl")
require("fontconf")
require("clangformat")


vim.g.copilot_node_command = "/home/santiago/.config/nvm/versions/node/v22.19.0/bin/node"
vim.keymap.set('i', '<C-\\>', function()
  return vim.fn['copilot#Accept']()
end, { expr = true, replace_keycodes = false })
vim.cmd("colorscheme cyberdream")
require("latex")
require("symbols")
require("markdown")
require('nvls').setup({
  lilypond = {
    mappings = {
      player = "<F3>",
      compile = "<F5>",
      open_pdf = "<F6>",
      switch_buffers = "<A-Space>",
      insert_version = "<F4>",
      hyphenation = "<F12>",
      hyphenation_change_lang = "<F11>",
      insert_hyphen = "<leader>ih",
      add_hyphen = "<leader>ah",
      del_next_hyphen = "<leader>dh",
      del_prev_hyphen = "<leader>dH",
    },
    options = {
      pitches_language = "default",
      hyphenation_language = "en_DEFAULT",
      output = "pdf",
      backend = nil,
      main_file = "main.ly",
      main_folder = "%:p:h",
      include_dir = nil,
      pdf_viewer = nil,
      errors = {
        diagnostics = true,
        quickfix = "external",
        filtered_lines = {
          "compilation successfully completed",
          "search path"
        }
      },
    },
  },
  latex = {
    mappings = {
      compile = "<F5>",
      open_pdf = "<F6>",
      lilypond_syntax = "<F3>"
    },
    options = {
      lilypond_book_flags = nil,
      clean_logs = false,
      main_file = "main.tex",
      main_folder = "%:p:h",
      include_dir = nil,
      lilypond_syntax_au = "BufEnter",
      pdf_viewer = nil,
      errors = {
        diagnostics = true,
        quickfix = "external",
        filtered_lines = {
          "Missing character",
          "LaTeX manual or LaTeX Companion",
          "for immediate help.",
          "Overfull \\hbox",
          "^%s%.%.%.",
          "%s+%(.*%)"
        }
      },
    },
  },
  texinfo = {
    mappings = {
      compile = "<F5>",
      open_pdf = "<F6>",
      lilypond_syntax = "<F3>"
    },
    options = {
      lilypond_book_flags = "--pdf",
      clean_logs = false,
      main_file = "main.texi",
      main_folder = "%:p:h",
      lilypond_syntax_au = "BufEnter",
      pdf_viewer = nil,
      errors = {
        diagnostics = true,
        quickfix = "external",
        filtered_lines = {
          "Missing character",
          "LaTeX manual or LaTeX Companion",
          "for immediate help.",
          "Overfull \\hbox",
          "^%s%.%.%.",
          "%s+%(.*%)"
        }
      },
    },
  },
  player = {
    mappings = {
      quit = "q",
      play_pause = "p",
      loop = "<A-l>",
      backward = "h",
      small_backward = "<S-h>",
      forward = "l",
      small_forward = "<S-l>",
      decrease_speed = "j",
      increase_speed = "k",
      halve_speed = "<S-j>",
      double_speed = "<S-k>"
    },
    options = {
      row = 1,
      col = "99%",
      width = "37",
      height = "1",
      border_style = "single",
      winhighlight = "Normal:Normal,FloatBorder:Normal,FloatTitle:Normal",
      midi_synth = "fluidsynth",
      fluidsynth_flags = "/usr/share/soundfonts/FluidR3_GM.sf2",
      timidity_flags = nil,
      ffmpeg_flags = nil,
      audio_format = "mp3",
      mpv_flags = {
        "--msg-level=cplayer=no,ffmpeg=no,alsa=no",
        "--loop",
        "--config-dir=/dev/null",
        "--no-video"
      }
    },
  },
})
