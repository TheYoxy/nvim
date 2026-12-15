-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  position = 'right', -- main config explorer (Snacks) is on the right
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}

-- Main config: <leader>e = explorer (root dir), <leader>E = explorer (cwd).
-- Root markers match main config vim.g.root_spec = { ".git", ".obsidian", "cwd" }.
local function toggle_explorer(dir_fn)
  return function() require('neo-tree.command').execute { toggle = true, dir = dir_fn() } end
end
vim.keymap.set(
  'n',
  '<leader>e',
  toggle_explorer(function() return vim.fs.root(vim.api.nvim_get_current_buf(), { '.git', '.obsidian' }) or vim.fn.getcwd() end),
  { desc = 'Explorer (Root Dir)' }
)
vim.keymap.set('n', '<leader>E', toggle_explorer(vim.fn.getcwd), { desc = 'Explorer (cwd)' })
