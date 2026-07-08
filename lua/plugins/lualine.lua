return {
  { "nvim-lualine/lualine.nvim", config = true },
  {
    "folke/tokyonight.nvim",
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
