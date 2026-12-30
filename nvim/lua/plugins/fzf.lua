-- remap fzf-lua commands
vim.cmd([[command! -nargs=* Files FzfLua files <args>]])
vim.cmd([[command! -nargs=* Lines FzfLua lines <args>]])
vim.cmd([[command! -nargs=* BLines FzfLua blines <args>]])
vim.cmd([[command! -nargs=* Buffers FzfLua buffers <args>]])
vim.cmd([[command! -nargs=* Grep FzfLua live_grep resume=true <args>]])
vim.cmd([[command! -nargs=* GrepResume FzfLua live_grep resume=true <args>]])

return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = "FzfLua",
  config = function()
    require("fzf-lua").setup({
      grep = {
        rg_opts = "--hidden --column --line-number --no-heading --color=always --smart-case --max-columns=4096 --glob '!.git/' -e",
      },
    })
  end
}
