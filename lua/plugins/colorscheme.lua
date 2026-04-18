return {
  {
    "sainnhe/sonokai",
    lazy = true, -- won't load unless called
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = true,
      })
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
