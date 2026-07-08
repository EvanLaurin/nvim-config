return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")
    vim.keymap.set("n", "<leader>fc", builtin.commands, {})   -- command palette
    vim.keymap.set("n", "<leader>ff", builtin.find_files, {}) -- file finder
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})  -- search in project
  end,
}
