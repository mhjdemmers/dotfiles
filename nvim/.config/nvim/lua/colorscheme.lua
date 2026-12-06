-- Colorscheme plugins. Which one is active comes from lua/generated_theme.lua,
-- written by the `theme` command from system/themes/<scheme>.toml (apps.nvim).
-- To add a scheme: install its plugin here, then set apps.nvim in the scheme file.
return {
  -- zenbones family (kanagawabones, zenbones, rosebones, ...); needs lush.
  -- Higher priority so it is loaded before the spec below applies the scheme.
  {
    'zenbones-theme/zenbones.nvim',
    dependencies = { 'rktjmp/lush.nvim' },
    lazy = false,
    priority = 1001,
    init = function()
      vim.g.zenbones_transparent_background = true
      vim.g.kanagawabones = { transparent_background = true }
    end,
  },

  -- Kanagawa (wave/dragon/lotus): same palette as kanagawabones, but colourful syntax
  {
    'rebelot/kanagawa.nvim',
    lazy = false,
    priority = 1001,
    opts = { transparent = true },
  },

  {
    'rose-pine/neovim',
    priority = 1000, -- Load before all the other start plugins.
    config = function()
      require('rose-pine').setup {
        variant = 'main',
        styles = {
          transparency = true,
        },
      }

      local ok, theme = pcall(require, 'generated_theme')
      if not ok then
        theme = { colorscheme = 'rose-pine' }
      end
      vim.o.background = 'dark'
      if not pcall(vim.cmd.colorscheme, theme.colorscheme) then
        vim.notify('Colorscheme ' .. theme.colorscheme .. ' not installed, using rose-pine', vim.log.levels.WARN)
        vim.cmd.colorscheme 'rose-pine'
      end
    end,
  },
}
