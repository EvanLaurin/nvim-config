return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    require("nvim-treesitter").install({
      "lua", "python", "c", "cpp", "bash", "vim", "vimdoc", "verilog",
    })

    -- enable highlighting + indentation for those filetypes
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "lua", "python", "c", "cpp", "sh", "bash", "vim", "verilog" },
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
