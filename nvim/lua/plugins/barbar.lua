return {
  "romgrk/barbar.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  init = function()
    -- must be set before the plugin loads, otherwise it sets itself up twice
    vim.g.barbar_auto_setup = false
  end,
  config = function()

    require("barbar").setup({
      animation = true,
      auto_hide = false,
      tabpages = true,
      icons = {
        button = "󰖭",
        inactive = { button = "󰖭" },
      },
    })

    -- Example keymaps (optional)
    local map = vim.api.nvim_set_keymap
    local opts = { noremap = true, silent = true }
    map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", opts)
    map("n", "<A-.>", "<Cmd>BufferNext<CR>", opts)
    map("n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", opts)
    map("n", "<A->>", "<Cmd>BufferMoveNext<CR>", opts)
  end
}
