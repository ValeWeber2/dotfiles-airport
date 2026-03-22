return {
  {
    "echasnovski/mini.comment",
    version = false,
    event = "VeryLazy",
    config = function()
      require("mini.comment").setup()

      -- VSCode-style Ctrl+/
      -- vim.keymap.set("n", "<C-/>", function()
      --   require("mini.comment").toggle()
      -- end)

      -- vim.keymap.set("v", "<C-/>", function()
      --   require("mini.comment").toggle_lines(vim.fn.getpos("'<")[2], vim.fn.getpos("'>")[2])
      -- end)
    end
  }
}
