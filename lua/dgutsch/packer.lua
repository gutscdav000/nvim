-- This file can be loaded by calling `lua require('plugins')` from your init.vim


-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'

  use {
    'nvim-telescope/telescope.nvim', tag = '0.1.5',
    -- or                          , branch = '0.1.x',
    requires = { {'nvim-lua/plenary.nvim'} }
  }

  use({
    'rose-pine/neovim',
    as = 'rose-pine',
    config = function()
	    vim.cmd('colorscheme rose-pine')
    end
  })

  use {
    'nvim-treesitter/nvim-treesitter',
    run = ':TSUpdate', 
  }

  use('theprimeagen/harpoon')
  use('mbbill/undotree')
  use('tpope/vim-fugitive')
  use('kylechui/nvim-surround')
  -- Avy-style jumping. Both installed on purpose for a side-by-side trial.
  use('folke/flash.nvim')
  use { 'smoka7/hop.nvim', tag = '*' }
  use { 'esmuellert/codediff.nvim', cmd = 'CodeDiff' }

  use { 'akinsho/toggleterm.nvim', tag = 'v2.13.1' }
  use {
    'stevearc/oil.nvim',
    requires = { {'nvim-tree/nvim-web-devicons'} }
  }

  use {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    requires = {
      {'nvim-lua/plenary.nvim'},
      {'nvim-tree/nvim-web-devicons'},
      {'MunifTanjim/nui.nvim'},
    }
  }

  use {
    'saghen/blink.cmp',
    tag = 'v1.3.1',
    run = 'curl -L https://github.com/Saghen/blink.cmp/releases/download/v1.3.1/aarch64-apple-darwin.dylib -o lua/blink_cmp_fuzzy.so',
  }

  use {
    'MeanderingProgrammer/render-markdown.nvim',
    requires = { 'nvim-tree/nvim-web-devicons' },
  }

  config = {
    luarocks = false,
  }

end)
