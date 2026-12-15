--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================
do
  -- Enable faster startup by caching compiled Lua modules
  vim.loader.enable()

  -- Set <space> as the leader key
  -- See `:help mapleader`
  --  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
  vim.g.mapleader = ' '
  vim.g.maplocalleader = ' '

  -- Set to true if you have a Nerd Font installed and selected in the terminal
  vim.g.have_nerd_font = false

  -- [[ Setting options ]]
  --  See `:help vim.o`
  -- NOTE: You can change these options as you wish!
  --  For more options, you can see `:help option-list`

  -- Make line numbers default
  vim.o.number = true
  -- You can also add relative line numbers, to help with jumping.
  --  Experiment for yourself to see if you like it!
  -- vim.o.relativenumber = true

  -- Enable mouse mode, can be useful for resizing splits for example!
  vim.o.mouse = 'a'

  -- Don't show the mode, since it's already in the status line
  vim.o.showmode = false

  -- Sync clipboard between OS and Neovim.
  --  Schedule the setting after `UiEnter` because it can increase startup-time.
  --  Remove this option if you want your OS clipboard to remain independent.
  --  See `:help 'clipboard'`
  vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

  -- Enable break indent
  vim.o.breakindent = true

  -- Enable undo/redo changes even after closing and reopening a file
  vim.o.undofile = true

  -- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
  vim.o.ignorecase = true
  vim.o.smartcase = true

  -- Keep signcolumn on by default
  vim.o.signcolumn = 'yes'

  -- Decrease update time
  vim.o.updatetime = 250

  -- Decrease mapped sequence wait time
  vim.o.timeoutlen = 300

  -- Configure how new splits should be opened
  vim.o.splitright = true
  vim.o.splitbelow = true

  -- Sets how neovim will display certain whitespace characters in the editor.
  --  See `:help 'list'`
  --  and `:help 'listchars'`
  --
  --  Notice listchars is set using `vim.opt` instead of `vim.o`.
  --  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
  --   See `:help lua-options`
  --   and `:help lua-guide-options`
  vim.o.list = true
  vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

  -- Preview substitutions live, as you type!
  vim.o.inccommand = 'split'

  -- Show which line your cursor is on
  vim.o.cursorline = true

  -- Minimal number of screen lines to keep above and below the cursor.
  vim.o.scrolloff = 10

  -- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
  -- instead raise a dialog asking if you wish to save the current file(s)
  -- See `:help 'confirm'`
  vim.o.confirm = true
end

-- ============================================================
-- SECTION 2: KEYMAPS & AUTOCMDS
-- basic keymaps, basic autocmds
-- ============================================================
do
  -- [[ Basic Keymaps ]]
  --  See `:help vim.keymap.set()`

  -- Clear highlights on search when pressing <Esc> in normal mode
  --  See `:help hlsearch`
  vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

  -- [[ Keymaps synced from ~/.config/nvim (LazyVim defaults + custom) ]]
  -- Only the plugin-free ones live here; picker/LSP/git/format keys are in
  -- their sections below and generic <leader>b/w/u/x maps in SECTION 11.

  -- Better up/down (LazyVim default)
  vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { desc = 'Down', expr = true, silent = true })
  vim.keymap.set({ 'n', 'x' }, '<Down>', "v:count == 0 ? 'gj' : 'j'", { desc = 'Down', expr = true, silent = true })
  vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { desc = 'Up', expr = true, silent = true })
  vim.keymap.set({ 'n', 'x' }, '<Up>', "v:count == 0 ? 'gk' : 'k'", { desc = 'Up', expr = true, silent = true })

  -- Saner n/N (LazyVim default, from vim-galore)
  vim.keymap.set('n', 'n', "'Nn'[v:searchforward].'zv'", { expr = true, desc = 'Next Search Result' })
  vim.keymap.set('x', 'n', "'Nn'[v:searchforward]", { expr = true, desc = 'Next Search Result' })
  vim.keymap.set('o', 'n', "'Nn'[v:searchforward]", { expr = true, desc = 'Next Search Result' })
  vim.keymap.set('n', 'N', "'nN'[v:searchforward].'zv'", { expr = true, desc = 'Prev Search Result' })
  vim.keymap.set('x', 'N', "'nN'[v:searchforward]", { expr = true, desc = 'Prev Search Result' })
  vim.keymap.set('o', 'N', "'nN'[v:searchforward]", { expr = true, desc = 'Prev Search Result' })

  -- Save file (LazyVim default)
  vim.keymap.set({ 'i', 'x', 'n', 's' }, '<C-s>', '<cmd>w<cr><esc>', { desc = 'Save File' })

  -- Better indenting in visual mode (LazyVim default)
  vim.keymap.set('x', '<', '<gv')
  vim.keymap.set('x', '>', '>gv')

  -- Add comment below/above (LazyVim default, uses builtin gcc)
  vim.keymap.set('n', 'gco', 'o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>', { desc = 'Add Comment Below' })
  vim.keymap.set('n', 'gcO', 'O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>', { desc = 'Add Comment Above' })

  -- Undo break-points in insert mode (LazyVim default)
  vim.keymap.set('i', ',', ',<c-g>u')
  vim.keymap.set('i', '.', '.<c-g>u')
  vim.keymap.set('i', ';', ';<c-g>u')

  -- keywordprg (LazyVim default)
  vim.keymap.set('n', '<leader>K', '<cmd>norm! K<cr>', { desc = 'Keywordprg' })

  -- Increment/decrement (main config; dial.nvim there also handles dates/bools)
  vim.keymap.set({ 'n', 'x' }, '+', '<C-a>', { desc = 'Increment number' })
  vim.keymap.set({ 'n', 'x' }, '-', '<C-x>', { desc = 'Decrement number' })

  -- Diagnostic Config & Keymaps
  --  See `:help vim.diagnostic.Opts`
  vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    float = { border = 'rounded', source = 'if_many' },
    underline = { severity = { min = vim.diagnostic.severity.WARN } },

    -- Can switch between these as you prefer
    virtual_text = true, -- Text shows up at the end of the line
    virtual_lines = false, -- Text shows up underneath the line, with virtual lines

    -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
    jump = {
      on_jump = function(_, bufnr)
        vim.diagnostic.open_float {
          bufnr = bufnr,
          scope = 'cursor',
          focus = false,
        }
      end,
    },
  }

  -- Diagnostics navigation (main config <C-x>/<C-e> customs + LazyVim ]d/[d defaults).
  -- Line diagnostics float is <leader>ld; diagnostic lists are <leader>xx/<leader>xl (SECTION 11).
  local diagnostic_goto = function(next, severity)
    return function()
      vim.diagnostic.jump {
        count = (next and 1 or -1) * vim.v.count1,
        severity = severity and vim.diagnostic.severity[severity] or nil,
        float = true,
      }
    end
  end
  vim.keymap.set('n', '<C-x>', diagnostic_goto(true), { desc = 'Next Diagnostic' })
  vim.keymap.set('n', '<C-S-x>', diagnostic_goto(false), { desc = 'Prev Diagnostic' })
  vim.keymap.set('n', '<C-e>', diagnostic_goto(true, 'ERROR'), { desc = 'Next Error' })
  vim.keymap.set('n', '<C-S-e>', diagnostic_goto(false, 'ERROR'), { desc = 'Prev Error' })
  vim.keymap.set('n', ']d', diagnostic_goto(true), { desc = 'Next Diagnostic' })
  vim.keymap.set('n', '[d', diagnostic_goto(false), { desc = 'Prev Diagnostic' })
  vim.keymap.set('n', ']e', diagnostic_goto(true, 'ERROR'), { desc = 'Next Error' })
  vim.keymap.set('n', '[e', diagnostic_goto(false, 'ERROR'), { desc = 'Prev Error' })
  vim.keymap.set('n', ']w', diagnostic_goto(true, 'WARN'), { desc = 'Next Warning' })
  vim.keymap.set('n', '[w', diagnostic_goto(false, 'WARN'), { desc = 'Prev Warning' })
  vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'Line Diagnostics' })

  -- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
  -- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
  -- is not what someone will guess without a bit more experience.
  --
  -- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
  -- or just use <C-\><C-n> to exit terminal mode
  vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

  -- TIP: Disable arrow keys in normal mode
  -- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
  -- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
  -- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
  -- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

  -- Keybinds to make split navigation easier.
  --  Use CTRL+<hjkl> to switch between windows
  --
  --  See `:help wincmd` for a list of all window commands
  --  NOTE (main config): <C-j>/<C-k> are quickfix next/prev there, so only
  --  <C-h>/<C-l> move between windows on Ctrl. Resize is <C-arrows> (SECTION 11).
  vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
  vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })

  -- Centered half-page scrolls (main config)
  vim.keymap.set('n', '<C-d>', '<C-d>zz')
  vim.keymap.set('n', '<C-u>', '<C-u>zz')

  -- Quickfix / location list jumps (main config: <C-j>/<C-k> + <leader>j/<leader>k)
  vim.keymap.set('n', '<C-j>', '<cmd>cnext<CR>zz')
  vim.keymap.set('n', '<C-k>', '<cmd>cprev<CR>zz')
  vim.keymap.set('n', '<leader>j', '<cmd>lnext<CR>zz')
  vim.keymap.set('n', '<leader>k', '<cmd>lprev<CR>zz')

  -- [[ Basic Autocommands ]]
  --  See `:help lua-guide-autocommands`

  -- Highlight when yanking (copying) text
  --  Try it with `yap` in normal mode
  --  See `:help vim.hl.on_yank()`
  vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
  })
end

-- ============================================================
-- SECTION 3: PLUGIN MANAGER INTRO
-- vim.pack intro, build hooks
-- ============================================================
do
  -- [[ Intro to `vim.pack` ]]
  -- `vim.pack` is a new plugin manager built into Neovim,
  --  which provides a Lua interface for installing and managing plugins.
  --
  --  See `:help vim.pack`, `:help vim.pack-examples` or the
  --  excellent blog post from the creator of vim.pack and mini.nvim:
  --  https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack
  --
  --  To inspect plugin state and pending updates, run
  --    :lua vim.pack.update(nil, { offline = true })
  --
  --  To update plugins, run
  --    :lua vim.pack.update()
  --
  --
  --  Throughout the rest of the config there will be examples
  --  of how to install and configure plugins using `vim.pack`.
  --
  --  In this section we set up some autocommands to run build
  --  steps for certain plugins after they are installed or updated.

  local function run_build(name, cmd, cwd)
    local result = vim.system(cmd, { cwd = cwd }):wait()
    if result.code ~= 0 then
      local stderr = result.stderr or ''
      local stdout = result.stdout or ''
      local output = stderr ~= '' and stderr or stdout
      if output == '' then output = 'No output from build command.' end
      vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
    end
  end

  -- This autocommand runs after a plugin is installed or updated and
  --  runs the appropriate build command for that plugin if necessary.
  --
  -- See `:help vim.pack-events`
  vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
      local name = ev.data.spec.name
      local kind = ev.data.kind
      if kind ~= 'install' and kind ~= 'update' then return end

      if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
        run_build(name, { 'make' }, ev.data.path)
        return
      end

      if name == 'LuaSnip' then
        if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
        return
      end

      if name == 'nvim-treesitter' then
        if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
        vim.cmd 'TSUpdate'
        return
      end
    end,
  })
end

--- Because most plugins are hosted on GitHub, you can use the helper
--- function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

-- ============================================================
-- SECTION 4: UI / CORE UX PLUGINS
-- guess-indent, gitsigns, which-key, colorscheme, todo-comments, mini modules
-- ============================================================
do
  -- [[ Installing and Configuring Plugins ]]
  --
  -- To install a plugin simply call `vim.pack.add` with its git url.
  -- This will download the default branch of the plugin, which will usually be `main` or `master`
  -- You can also have more advanced specs, which we will talk about later.
  --
  -- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
  --
  -- For example, lets say we want to install `guess-indent.nvim` - a plugin for
  -- automatically detecting and setting the indentation.
  --
  -- We first install it from https://github.com/NMAC427/guess-indent.nvim
  -- and then call its `setup()` function to start it with default settings.
  vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
  require('guess-indent').setup {}

  -- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
  --
  -- See `:help gitsigns` to understand what each configuration key does.
  -- Adds git related signs to the gutter, as well as utilities for managing changes
  vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
  local gitsigns = require 'gitsigns'
  gitsigns.setup {
    signs = {
      add = { text = '+' }, ---@diagnostic disable-line: missing-fields
      change = { text = '~' }, ---@diagnostic disable-line: missing-fields
      delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
      topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
      changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    -- gitsigns.nvim's recommended keymaps:
    on_attach = function(bufnr)
      -- Main config (LazyVim): hunks live under <leader>gh*, navigation on ]h/[h.
      local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc, buf = bufnr, silent = true }) end

      map('n', ']h', function()
        if vim.wo.diff then
          vim.cmd.normal { ']c', bang = true }
        else
          gitsigns.nav_hunk 'next'
        end
      end, 'Next Hunk')

      map('n', '[h', function()
        if vim.wo.diff then
          vim.cmd.normal { '[c', bang = true }
        else
          gitsigns.nav_hunk 'prev'
        end
      end, 'Prev Hunk')

      map('n', ']H', function() gitsigns.nav_hunk 'last' end, 'Last Hunk')
      map('n', '[H', function() gitsigns.nav_hunk 'first' end, 'First Hunk')
      map({ 'n', 'x' }, '<leader>ghs', ':Gitsigns stage_hunk<CR>', 'Stage Hunk')
      map({ 'n', 'x' }, '<leader>ghr', ':Gitsigns reset_hunk<CR>', 'Reset Hunk')
      map('n', '<leader>ghS', gitsigns.stage_buffer, 'Stage Buffer')
      map('n', '<leader>ghu', gitsigns.undo_stage_hunk, 'Undo Stage Hunk')
      map('n', '<leader>ghR', gitsigns.reset_buffer, 'Reset Buffer')
      map('n', '<leader>ghp', gitsigns.preview_hunk_inline, 'Preview Hunk Inline')
      map('n', '<leader>ghb', function() gitsigns.blame_line { full = true } end, 'Blame Line')
      map('n', '<leader>ghB', function() gitsigns.blame() end, 'Blame Buffer')
      map('n', '<leader>ghd', gitsigns.diffthis, 'Diff This')
      map('n', '<leader>ghD', function() gitsigns.diffthis '~' end, 'Diff This ~')
      map({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>', 'GitSigns Select Hunk')
    end,
  }

  -- Useful plugin to show you pending keybinds.
  vim.pack.add { gh 'folke/which-key.nvim' }
  require('which-key').setup {
    -- Delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },
    -- Document existing key chains
    spec = {
      -- Groups from ~/.config/nvim/lua/plugins/remap.lua (which-key spec)
      { mode = { 'n', 'v' }, { '<leader><tab>', group = 'tabs' } },
      { mode = { 'n', 'v' }, { '<leader>r', group = 'refactor' } },
      { mode = { 'n', 'v' }, { '<leader>d', group = 'debug' } },
      { mode = { 'n', 'v' }, { '<leader>f', group = 'file/find' } },
      { mode = { 'n', 'v' }, { '<leader>g', group = 'git' } },
      { mode = { 'n', 'v' }, { '<leader>gh', group = 'hunks' } },
      { mode = { 'n', 'v' }, { '<leader>q', group = 'quit/session' } },
      { mode = { 'n', 'v' }, { '<leader>p', group = 'packages (vim.pack/Mason)' } },
      { mode = { 'n', 'v' }, { '<leader>s', group = 'search (only <leader>si here)' } },
      { mode = { 'n', 'v' }, { '<leader>u', group = 'ui' } },
      { mode = { 'n', 'v' }, { '<leader>x', group = 'diagnostics/quickfix' } },
      { mode = { 'n', 'v' }, { '[', group = 'prev' } },
      { mode = { 'n', 'v' }, { ']', group = 'next' } },
      { mode = { 'n', 'v' }, { 'g', group = 'goto' } },
      {
        mode = { 'n', 'v' },
        {
          '<leader>b',
          group = 'buffer',
          expand = function() return require('which-key.extras').expand.buf() end,
        },
      },
      {
        mode = { 'n', 'v' },
        {
          '<leader>w',
          group = 'windows',
          proxy = '<c-w>',
          expand = function() return require('which-key.extras').expand.win() end,
        },
      },
      { mode = { 'n', 'v' }, { '<leader>l', group = '+lsp' } },
      { mode = { 'n', 'v' }, 'gx', desc = 'Open with system app' },
    },
  }

  -- [[ Colorscheme ]]
  -- You can easily change to a different colorscheme.
  -- Change the name of the colorscheme plugin below, and then
  -- change the command under that to load whatever the name of that colorscheme is.
  --
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  vim.pack.add { gh 'folke/tokyonight.nvim' }
  ---@diagnostic disable-next-line: missing-fields
  require('tokyonight').setup {
    styles = {
      comments = { italic = false }, -- Disable italics in comments
    },
  }

  -- Load the colorscheme here.
  -- Like many other themes, this one has different styles, and you could load
  -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
  vim.cmd.colorscheme 'tokyonight-night'

  -- Highlight todo, notes, etc in comments
  vim.pack.add { gh 'folke/todo-comments.nvim' }
  require('todo-comments').setup { signs = false }

  -- [[ mini.nvim ]]
  --  A collection of various small independent plugins/modules
  vim.pack.add { gh 'nvim-mini/mini.nvim' }

  -- If a nerd font is available, load the icons module for pretty icons in various plugins.
  if vim.g.have_nerd_font then
    require('mini.icons').setup()
    -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
    MiniIcons.mock_nvim_web_devicons()
  end

  -- Better Around/Inside textobjects
  --
  -- Examples:
  --  - va)  - [V]isually select [A]round [)]paren
  --  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
  --  - ci'  - [C]hange [I]nside [']quote
  require('mini.ai').setup {
    -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
    mappings = {
      around_next = 'aa',
      inside_next = 'ii',
    },
    n_lines = 500,
  }

  -- Add/delete/replace surroundings (brackets, quotes, etc.)
  --
  -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
  -- - sd'   - [S]urround [D]elete [']quotes
  -- - sr)'  - [S]urround [R]eplace [)] [']
  require('mini.surround').setup()

  -- Simple and easy statusline.
  --  You could remove this setup call if you don't like it,
  --  and try some other statusline plugin
  local statusline = require 'mini.statusline'
  -- Set `use_icons` to true if you have a Nerd Font
  statusline.setup { use_icons = vim.g.have_nerd_font }

  -- You can configure sections in the statusline by overriding their
  -- default behavior. For example, here we set the section for
  -- cursor location to LINE:COLUMN
  ---@diagnostic disable-next-line: duplicate-set-field
  statusline.section_location = function() return '%2l:%-2v' end

  -- ... and there is more!
  --  Check out: https://github.com/nvim-mini/mini.nvim
end

-- ============================================================
-- SECTION 5: SEARCH & NAVIGATION
-- Telescope setup, keymaps, LSP picker mappings
-- ============================================================
do
  -- [[ Fuzzy Finder (files, lsp, etc) ]]
  --
  -- Telescope is a fuzzy finder that comes with a lot of different things that
  -- it can fuzzy find! It's more than just a "file finder", it can search
  -- many different aspects of Neovim, your workspace, LSP, and more!
  --
  -- There are lots of other alternative pickers (like snacks.picker, or fzf-lua)
  -- so feel free to experiment and see what you like!
  --
  -- The easiest way to use Telescope, is to start by doing something like:
  --  :Telescope help_tags
  --
  -- After running this command, a window will open up and you're able to
  -- type in the prompt window. You'll see a list of `help_tags` options and
  -- a corresponding preview of the help.
  --
  -- Two important keymaps to use while in Telescope are:
  --  - Insert mode: <c-/>
  --  - Normal mode: ?
  --
  -- This opens a window that shows you all of the keymaps for the current
  -- Telescope picker. This is really useful to discover what Telescope can
  -- do as well as how to actually do it!

  ---@type (string | vim.pack.Spec)[]
  local telescope_plugins = {
    gh 'nvim-lua/plenary.nvim',
    gh 'nvim-telescope/telescope.nvim',
    gh 'nvim-telescope/telescope-ui-select.nvim',
  }
  if vim.fn.executable 'make' == 1 then table.insert(telescope_plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end

  -- NOTE: You can install multiple plugins at once
  vim.pack.add(telescope_plugins)

  -- See `:help telescope` and `:help telescope.setup()`
  require('telescope').setup {
    -- You can put your default mappings / updates / etc. in here
    --  All the info you're looking for is in `:help telescope.setup()`
    --
    -- defaults = {
    --   mappings = {
    --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
    --   },
    -- },
    -- pickers = {}
    extensions = {
      ['ui-select'] = { require('telescope.themes').get_dropdown() },
    },
  }

  -- Enable Telescope extensions if they are installed
  pcall(require('telescope').load_extension, 'fzf')
  pcall(require('telescope').load_extension, 'ui-select')

  -- See `:help telescope.builtin`
  -- Main config moved every <leader>s* picker to <leader>f* (remap.lua disables
  -- the s* defaults). Duplicates there (<leader>fb/fB/fc) resolve to the later
  -- definition; verified against the live main config, hence the descs below.
  local builtin = require 'telescope.builtin'
  local function grep_word_or_selection()
    local mode = vim.fn.mode()
    if mode == 'v' or mode == 'V' or mode == '\22' then
      local sel = vim.fn.getregion(vim.fn.getpos 'v', vim.fn.getpos '.', { type = mode })
      builtin.grep_string { search = table.concat(sel, ' ') }
    else
      builtin.live_grep()
    end
  end
  -- files (main config: fff.nvim, here Telescope)
  vim.keymap.set('n', '<leader><space>', builtin.find_files, { desc = 'Find Files (cwd)' })
  vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find Files (Root Dir)' })
  vim.keymap.set('n', '<leader>fF', builtin.find_files, { desc = 'Find Files (cwd)' })
  vim.keymap.set('n', '<leader>fe', function() builtin.oldfiles { cwd = vim.fn.getcwd() } end, { desc = 'Recent' })
  vim.keymap.set('n', '<leader>fE', builtin.oldfiles, { desc = 'Recent (cwd)' })
  vim.keymap.set('n', '<leader>fn', '<cmd>enew<cr>', { desc = 'New File' })
  -- grep
  vim.keymap.set('n', '<leader>/', builtin.live_grep, { desc = 'Grep (Root Dir)' })
  vim.keymap.set({ 'n', 'x' }, '<leader>fw', grep_word_or_selection, { desc = 'Grep (Root Dir)' })
  vim.keymap.set({ 'n', 'x' }, '<leader>fW', grep_word_or_selection, { desc = 'Grep (cwd)' })
  vim.keymap.set('n', '<leader>fB', function() builtin.live_grep { grep_open_files = true } end, { desc = 'Grep Open Buffers' })
  -- buffers / buffer lines (main config <leader>fb pair resolves to Buffer Lines)
  vim.keymap.set('n', '<leader>,', builtin.buffers, { desc = 'Buffers' })
  -- NOTE: <leader><leader> is the same lhs as <leader><space> above (leader = space);
  -- main config resolves it to Find Files, so buffers live on <leader>,/<leader>be here.
  vim.keymap.set('n', '<leader>be', builtin.buffers, { desc = 'Buffer Explorer' })
  vim.keymap.set('n', '<leader>fb', builtin.current_buffer_fuzzy_find, { desc = 'Buffer Lines' })
  -- search (old LazyVim <leader>s* shifted to <leader>f*)
  vim.keymap.set('n', '<leader>f"', builtin.registers, { desc = 'Registers' })
  vim.keymap.set('n', '<leader>f/', builtin.search_history, { desc = 'Search History' })
  vim.keymap.set('n', '<leader>fa', builtin.autocommands, { desc = 'Autocmds' })
  vim.keymap.set('n', '<leader>fc', builtin.command_history, { desc = 'Command History' })
  vim.keymap.set('n', '<leader>fC', builtin.commands, { desc = 'Commands' })
  vim.keymap.set('n', '<leader>:', builtin.command_history, { desc = 'Command History' })
  vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'Diagnostics' })
  vim.keymap.set('n', '<leader>fD', function() builtin.diagnostics { bufnr = 0 } end, { desc = 'Buffer Diagnostics' })
  vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help Pages' })
  vim.keymap.set('n', '<leader>fj', builtin.jumplist, { desc = 'Jumps' })
  vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Keymaps' })
  vim.keymap.set('n', '<leader>fl', builtin.loclist, { desc = 'Location List' })
  vim.keymap.set('n', '<leader>fM', builtin.man_pages, { desc = 'Man Pages' })
  vim.keymap.set('n', '<leader>fm', builtin.marks, { desc = 'Marks' })
  vim.keymap.set('n', '<leader>fR', builtin.resume, { desc = 'Resume' })
  vim.keymap.set('n', '<leader>fq', builtin.quickfix, { desc = 'Quickfix List' })
  -- yank history: no yanky.nvim here, registers picker is closest built-in
  vim.keymap.set({ 'n', 'x' }, '<leader>y', builtin.registers, { desc = 'Open Yank History' })
  -- todo comments (todo-comments.nvim is installed; :TodoTelescope needs Telescope)
  vim.keymap.set('n', '<leader>ft', function() vim.cmd 'TodoTelescope' end, { desc = 'Todo' })
  vim.keymap.set('n', '<leader>fT', function() vim.cmd 'TodoTelescope keywords=TODO,FIX,FIXME' end, { desc = 'Todo/Fix/Fixme' })

  -- Add Telescope-based LSP pickers when an LSP attaches to a buffer.
  -- If you later switch picker plugins, this is where to update these mappings.
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = function(event)
      local buf = event.buf

      -- Main config (LazyVim + remap.lua): gd/gr/gI/gy via the picker, symbols on <leader>fs/<leader>fS.
      vim.keymap.set('n', 'gd', builtin.lsp_definitions, { buffer = buf, desc = 'Goto Definition' })
      vim.keymap.set('n', 'gr', builtin.lsp_references, { buffer = buf, desc = 'References', nowait = true })
      vim.keymap.set('n', 'gI', builtin.lsp_implementations, { buffer = buf, desc = 'Goto Implementation' })
      vim.keymap.set('n', 'gy', builtin.lsp_type_definitions, { buffer = buf, desc = 'Goto T[y]pe Definition' })
      vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { buffer = buf, desc = 'LSP Symbols' })
      vim.keymap.set('n', '<leader>fS', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'LSP Workspace Symbols' })
    end,
  })

  -- NOTE: kickstart's <leader>/ (current-buffer fuzzy find), <leader>s/ (grep open
  -- files) and <leader>sn (config files) are gone: on the main config <leader>/
  -- is root grep, open-files grep is <leader>fB, and buffer fuzzy find is <leader>fb.
end

-- ============================================================
-- SECTION 6: LSP
-- LSP keymaps, server configuration, Mason tools installations
-- ============================================================
do
  -- [[ LSP Configuration ]]
  -- Brief aside: **What is LSP?**
  --
  -- LSP is an initialism you've probably heard, but might not understand what it is.
  --
  -- LSP stands for Language Server Protocol. It's a protocol that helps editors
  -- and language tooling communicate in a standardized fashion.
  --
  -- In general, you have a "server" which is some tool built to understand a particular
  -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
  -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
  -- processes that communicate with some "client" - in this case, Neovim!
  --
  -- LSP provides Neovim with features like:
  --  - Go to definition
  --  - Find references
  --  - Autocompletion
  --  - Symbol Search
  --  - and more!
  --
  -- Thus, Language Servers are external tools that must be installed separately from
  -- Neovim. This is where `mason` and related plugins come into play.
  --
  -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
  -- and elegantly composed help section, `:help lsp-vs-treesitter`

  -- Useful status updates for LSP.
  vim.pack.add { gh 'j-hui/fidget.nvim' }
  require('fidget').setup {}

  --  This function gets run when an LSP attaches to a particular buffer.
  --    That is to say, every time a new file is opened that is associated with
  --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
  --    function will be executed to configure the current buffer
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
    callback = function(event)
      -- NOTE: Remember that Lua is a real programming language, and as such it is possible
      -- to define small helper and utility functions so you don't have to repeat yourself.
      --
      -- In this case, we create a function that lets us more easily define mappings specific
      -- for LSP related items. It sets the mode, buffer and description for us each time.
      local map = function(keys, func, desc, mode)
        mode = mode or 'n'
        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
      end

      -- Main config: rename/code-action live under <leader>r*/<leader>l*, not grn/gra.
      map('<leader>rr', vim.lsp.buf.rename, 'Rename')
      map('<leader>la', vim.lsp.buf.code_action, 'Code Action', { 'n', 'x' })
      map('<leader>lc', vim.lsp.codelens.run, 'Run Codelens', { 'n', 'x' })
      map('<leader>lC', vim.lsp.codelens.refresh, 'Refresh & Display Codelens')
      -- LazyVim.lsp.action.source equivalent: only source.* actions
      map('<leader>lA', function() vim.lsp.buf.code_action { context = { only = { 'source' }, diagnostics = {} } } end, 'Source Action')
      -- gd/gr/gI/gy pickers are set by the Telescope LspAttach above.
      -- WARN: gD is Goto Declaration, not Definition. E.g. in C, the header.
      map('gD', vim.lsp.buf.declaration, 'Goto Declaration')
      map('K', vim.lsp.buf.hover, 'Hover')
      map('gK', vim.lsp.buf.signature_help, 'Signature Help')
      vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, { buffer = event.buf, desc = 'LSP: Signature Help' })
      map('<leader>lf', function()
        if vim.fn.exists ':LspOxlintFixAll' > 0 then
          vim.cmd 'LspOxlintFixAll'
        elseif vim.fn.exists ':EslintFixAll' > 0 then
          vim.cmd 'EslintFixAll'
        else
          vim.notify "This doesn't works anymore. I should have a better look for a fix"
        end
      end, 'Fix all')
      map('<leader>li', function()
        if vim.fn.exists ':lsp' == 2 then
          vim.cmd 'lsp show'
        else
          vim.notify(':lsp command not available (needs Neovim >= 0.11)', vim.log.levels.WARN)
        end
      end, 'Lsp Info')
      -- Trouble (main config <leader>ls/<leader>lS) approximated with Telescope symbols
      map('<leader>ls', function() require('telescope.builtin').lsp_document_symbols() end, 'Symbols (document)')
      map('<leader>lS', function() require('telescope.builtin').lsp_dynamic_workspace_symbols() end, 'LSP references/definitions/... (workspace symbols)')
      -- grug-far (main config <leader>lR) approximated with a prefilled :%s///
      map(
        '<leader>lR',
        function() vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(':%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>', true, false, true), 'n', false) end,
        'Search and Replace',
        { 'n', 'x' }
      )

      -- The following two autocommands are used to highlight references of the
      -- word under your cursor when your cursor rests there for a little while.
      --    See `:help CursorHold` for information about when this is executed
      --
      -- When you move your cursor, the highlights will be cleared (the second autocommand).
      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/documentHighlight', event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
          end,
        })
      end

      -- The following code creates a keymap to toggle inlay hints in your
      -- code, if the language server you are using supports them
      --
      -- This may be unwanted, since they displace some of your code
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        map('<leader>uh', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
      end
    end,
  })

  -- Enable the following language servers
  --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
  --  See `:help lsp-config` for information about keys and how to configure
  ---@type table<string, vim.lsp.Config>
  local servers = {
    -- clangd = {},
    -- gopls = {},
    -- pyright = {},
    -- tsc = {},
    --
    -- Some languages (like rust) have entire language plugins that can be useful:
    --    https://github.com/mrcjkb/rustaceanvim
    --
    -- But for many setups, the LSP (`rust_analyzer`) will work just fine
    -- rust_analyzer = {},

    stylua = {}, -- Used to format Lua code

    -- Special Lua Config, as recommended by neovim help docs
    lua_ls = {
      on_init = function(client)
        client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

        if client.workspace_folders then
          local path = client.workspace_folders[1].name
          if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
        end

        local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
        client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
          runtime = {
            version = 'LuaJIT',
            path = { 'lua/?.lua', 'lua/?/init.lua' },
          },
          workspace = {
            checkThirdParty = false,
            -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
            --  See https://github.com/neovim/nvim-lspconfig/issues/3189
            library = vim.api.nvim_get_runtime_file('', true),
          },
        })
      end,
      ---@type lspconfig.settings.lua_ls
      settings = {
        Lua = {
          format = { enable = false }, -- Disable formatting (formatting is done by stylua)
        },
      },
    },
  }

  vim.pack.add {
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }

  -- Automatically install LSPs and related tools to stdpath for Neovim
  require('mason').setup {}

  -- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
  require('mason-lspconfig').setup {
    automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
  }

  -- Ensure the servers and tools above are installed
  --
  -- To check the current status of installed tools and/or manually install
  -- other tools, you can run
  --    :Mason
  --
  -- You can press `g?` for help in this menu.
  local ensure_installed = vim.tbl_keys(servers or {})
  vim.list_extend(ensure_installed, {
    -- You can add other tools here that you want Mason to install
  })

  require('mason-tool-installer').setup { ensure_installed = ensure_installed }

  for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
  end
end

-- ============================================================
-- SECTION 7: FORMATTING
-- conform.nvim setup and keymap
-- ============================================================
do
  -- [[ Formatting ]]
  vim.pack.add { gh 'stevearc/conform.nvim' }
  require('conform').setup {
    notify_on_error = false,
    format_on_save = function(bufnr)
      -- <leader>uf/<leader>uF toggles (SECTION 11); unset = off, as before.
      if vim.b.autoformat == false or (vim.b.autoformat == nil and not vim.g.autoformat) then return nil end
      -- You can specify filetypes to autoformat on save here:
      local enabled_filetypes = {
        -- lua = true,
        -- python = true,
      }
      if enabled_filetypes[vim.bo[bufnr].filetype] then
        return { timeout_ms = 500 }
      else
        return nil
      end
    end,
    default_format_opts = {
      lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
    },
    -- You can also specify external formatters in here.
    formatters_by_ft = {
      -- rust = { 'rustfmt' },
      -- Conform can also run multiple formatters sequentially
      -- python = { "isort", "black" },
      --
      -- You can use 'stop_after_first' to run the first available formatter from the list
      -- javascript = { "prettierd", "prettier", stop_after_first = true },
    },
  }

  -- Main config: format is <leader>rf (<leader>f is the find prefix there).
  vim.keymap.set({ 'n', 'v' }, '<leader>rf', function() require('conform').format { async = true } end, { desc = 'Format' })
  vim.keymap.set(
    { 'n', 'x' },
    '<leader>rF',
    function() require('conform').format { formatters = { 'injected' }, timeout_ms = 3000 } end,
    { desc = 'Format Injected Langs' }
  )
end

-- ============================================================
-- SECTION 8: AUTOCOMPLETE & SNIPPETS
-- blink.cmp and luasnip setup
-- ============================================================
do
  -- [[ Snippet Engine ]]

  -- NOTE: You can also specify plugin using a version range for its git tag.
  --  See `:help vim.version.range()` for more info
  vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
  require('luasnip').setup {}

  -- `friendly-snippets` contains a variety of premade snippets.
  --    See the README about individual language/framework/plugin snippets:
  --    https://github.com/rafamadriz/friendly-snippets
  --
  -- vim.pack.add { gh 'rafamadriz/friendly-snippets' }
  -- require('luasnip.loaders.from_vscode').lazy_load()

  -- [[ Autocomplete Engine ]]
  vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }
  require('blink.cmp').setup {
    keymap = {
      -- 'default' (recommended) for mappings similar to built-in completions
      --   <c-y> to accept ([y]es) the completion.
      --    This will auto-import if your LSP supports it.
      --    This will expand snippets if the LSP sent a snippet.
      -- 'super-tab' for tab to accept
      -- 'enter' for enter to accept
      -- 'none' for no mappings
      --
      -- For an understanding of why the 'default' preset is recommended,
      -- you will need to read `:help ins-completion`
      --
      -- No, but seriously. Please read `:help ins-completion`, it is really good!
      --
      -- All presets have the following mappings:
      -- <tab>/<s-tab>: move to right/left of your snippet expansion
      -- <c-space>: Open menu or open docs if already open
      -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
      -- <c-e>: Hide menu
      -- <c-k>: Toggle signature help
      --
      -- See `:help blink-cmp-config-keymap` for defining your own keymap
      preset = 'default',

      -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
      --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
    },

    appearance = {
      -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
      -- Adjusts spacing to ensure icons are aligned
      nerd_font_variant = 'mono',
    },

    completion = {
      -- By default, you may press `<c-space>` to show the documentation.
      -- Optionally, set `auto_show = true` to show the documentation after a delay.
      documentation = { auto_show = false, auto_show_delay_ms = 500 },
    },

    sources = {
      default = { 'lsp', 'path', 'snippets' },
    },

    snippets = { preset = 'luasnip' },

    -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
    -- which automatically downloads a prebuilt binary when enabled.
    --
    -- By default, we use the Lua implementation instead, but you may enable
    -- the rust implementation via `'prefer_rust_with_warning'`
    --
    -- See `:help blink-cmp-config-fuzzy` for more information
    fuzzy = { implementation = 'lua' },

    -- Shows a signature help window while you type arguments for a function
    signature = { enabled = true },
  }
end

-- ============================================================
-- SECTION 9: TREESITTER
-- Parser installation, syntax highlighting, folds, indentation
-- ============================================================
do
  -- [[ Configure Treesitter ]]
  --  Used to highlight, edit, and navigate code
  --
  --  See `:help nvim-treesitter-intro`

  -- NOTE: You can also specify a branch or a specific commit
  vim.pack.add { { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' } }

  -- Ensure basic parsers are installed
  local parsers = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
  require('nvim-treesitter').install(parsers)

  ---@param buf integer
  ---@param language string
  local function treesitter_try_attach(buf, language)
    -- Check if the buffer is valid (might not be after install completes)
    if not vim.api.nvim_buf_is_valid(buf) then return end

    -- Check if a parser exists and load it
    if not vim.treesitter.language.add(language) then return end

    -- Enable syntax highlighting and other treesitter features
    vim.treesitter.start(buf, language)

    -- Enable treesitter based folds
    -- For more info on folds see `:help folds`
    -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    -- vim.wo.foldmethod = 'expr'

    -- Check if treesitter indentation is available for this language, and if so enable it
    -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
    local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

    -- Enable treesitter based indentation
    if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end

  local available_parsers = require('nvim-treesitter').get_available()
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      local buf, filetype = args.buf, args.match

      local language = vim.treesitter.language.get_lang(filetype)
      if not language then return end

      local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

      if vim.tbl_contains(installed_parsers, language) then
        -- Enable the parser if it is already installed
        treesitter_try_attach(buf, language)
      elseif vim.tbl_contains(available_parsers, language) then
        -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
        require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
      else
        -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
        treesitter_try_attach(buf, language)
      end
    end,
  })
end

-- ============================================================
-- SECTION 10: OPTIONAL EXAMPLES / NEXT STEPS
-- kickstart.plugins.* examples
-- ============================================================
do
  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug'
  -- require 'kickstart.plugins.indent_line'
  -- require 'kickstart.plugins.lint'
  -- require 'kickstart.plugins.autopairs'
  require 'kickstart.plugins.neo-tree'

  -- NOTE: You can add your own plugins, configuration, etc. in `lua/custom/plugins/*.lua`.
  --
  -- For independent modules, uncomment the convenience loader:
  -- require 'custom.plugins'
  --
  -- `custom.plugins` automatically loads files from that directory, but their
  -- order is unspecified. If plugins depend on each other, keep them in the same
  -- file and put their `vim.pack.add()` and `setup()` calls in the required order.
  --
  -- If separate modules need a specific order, require them explicitly instead:
  -- require 'custom.plugins.colorscheme'
  -- require 'custom.plugins.ui'
  -- require 'custom.plugins.git'
end

-- ============================================================
-- SECTION 11: MAIN-CONFIG KEYMAP SYNC (LazyVim defaults + customs)
-- Ported from ~/.config/nvim, translated to this config's plugins.
-- Keys needing absent plugins (Lazy.nvim UI, Snacks.*, trouble.nvim,
-- refactoring.nvim, yanky.nvim, noice, persistence) are approximated
-- with Telescope/builtins or skipped; the approximation is noted inline.
-- ============================================================
do
  -- [[ Buffers: LazyVim defaults + main-config <leader>c/<leader>bd/<leader>bc ]]
  -- Snacks.bufdelete equivalent: switch windows off the buffer, then delete it.
  local function delete_buffer(bufnr)
    bufnr = bufnr or vim.api.nvim_get_current_buf()
    local target
    for _, b in ipairs(vim.fn.getbufinfo { buflisted = 1 }) do
      if b.bufnr ~= bufnr then
        target = b.bufnr
        break
      end
    end
    if not target then target = vim.api.nvim_create_buf(true, false) end
    for _, win in ipairs(vim.fn.win_findbuf(bufnr)) do
      vim.api.nvim_win_set_buf(win, target)
    end
    local ok, err = pcall(vim.api.nvim_buf_delete, bufnr, {})
    if not ok then vim.notify('Could not delete buffer: ' .. tostring(err), vim.log.levels.WARN) end
  end

  local function delete_other_buffers()
    local cur = vim.api.nvim_get_current_buf()
    for _, b in ipairs(vim.fn.getbufinfo { buflisted = 1 }) do
      if b.bufnr ~= cur then delete_buffer(b.bufnr) end
    end
  end

  vim.keymap.set('n', '<S-h>', '<cmd>bprevious<cr>', { desc = 'Prev Buffer' })
  vim.keymap.set('n', '<S-l>', '<cmd>bnext<cr>', { desc = 'Next Buffer' })
  vim.keymap.set('n', '[b', '<cmd>bprevious<cr>', { desc = 'Prev Buffer' })
  vim.keymap.set('n', ']b', '<cmd>bnext<cr>', { desc = 'Next Buffer' })
  vim.keymap.set('n', '<leader>bb', '<cmd>e #<cr>', { desc = 'Switch to Other Buffer' })
  vim.keymap.set('n', '<leader>`', '<cmd>e #<cr>', { desc = 'Switch to Other Buffer' })
  vim.keymap.set({ 'n', 'x' }, '<leader>c', function() delete_buffer() end, { desc = 'Delete Buffer' })
  vim.keymap.set({ 'n', 'x' }, '<leader>bd', function() delete_buffer() end, { desc = 'Delete Buffer' })
  vim.keymap.set({ 'n', 'x' }, '<leader>bc', delete_other_buffers, { desc = 'Delete Other Buffers' })
  vim.keymap.set({ 'n', 'x' }, '<leader>bo', delete_other_buffers, { desc = 'Delete Other Buffers' })
  vim.keymap.set('n', '<leader>bD', '<cmd>bd<cr>', { desc = 'Delete Buffer and Window' })
  -- <leader>bi (delete invisible buffers) skipped: no Snacks.bufdelete here.

  -- [[ Windows / tabs / zoom (LazyVim defaults; zoom is Snacks.toggle.zoom there) ]]
  vim.keymap.set('n', '<leader>-', '<C-w>s', { desc = 'Split Window Below' })
  vim.keymap.set('n', '<leader>|', '<C-w>v', { desc = 'Split Window Right' })
  vim.keymap.set('n', '<leader>wd', '<C-w>c', { desc = 'Delete Window' })
  vim.keymap.set('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase Window Height' })
  vim.keymap.set('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease Window Height' })
  vim.keymap.set('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease Window Width' })
  vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase Window Width' })

  local zoom_cmd
  local function toggle_zoom()
    if zoom_cmd then
      local cmd = zoom_cmd
      zoom_cmd = nil
      vim.cmd(cmd)
    else
      zoom_cmd = vim.fn.winrestcmd()
      vim.cmd 'wincmd _'
      vim.cmd 'wincmd |'
    end
  end
  vim.keymap.set('n', '<leader>wm', toggle_zoom, { desc = 'Toggle Zoom' })
  vim.keymap.set('n', '<C-w>z', toggle_zoom, { desc = 'Toggle Zoom' })

  vim.keymap.set('n', '<leader><tab>l', '<cmd>tablast<cr>', { desc = 'Last Tab' })
  vim.keymap.set('n', '<leader><tab>o', '<cmd>tabonly<cr>', { desc = 'Close Other Tabs' })
  vim.keymap.set('n', '<leader><tab>f', '<cmd>tabfirst<cr>', { desc = 'First Tab' })
  vim.keymap.set('n', '<leader><tab><tab>', '<cmd>tabnew<cr>', { desc = 'New Tab' })
  vim.keymap.set('n', '<leader><tab>]', '<cmd>tabnext<cr>', { desc = 'Next Tab' })
  vim.keymap.set('n', '<leader><tab>d', '<cmd>tabclose<cr>', { desc = 'Close Tab' })
  vim.keymap.set('n', '<leader><tab>[', '<cmd>tabprevious<cr>', { desc = 'Previous Tab' })

  -- Move lines (LazyVim defaults)
  vim.keymap.set('n', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Down' })
  vim.keymap.set('n', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Up' })
  vim.keymap.set('i', '<A-j>', '<esc><cmd>m .+1<cr>==gi', { desc = 'Move Down' })
  vim.keymap.set('i', '<A-k>', '<esc><cmd>m .-2<cr>==gi', { desc = 'Move Up' })
  vim.keymap.set('v', '<A-j>', ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = 'Move Down' })
  vim.keymap.set('v', '<A-k>', ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = 'Move Up' })

  -- [[ Quickfix / location / diagnostics lists (LazyVim defaults; Trouble approximated) ]]
  vim.keymap.set('n', '<leader>xl', function()
    local success, err = pcall(vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 and vim.cmd.lclose or vim.cmd.lopen)
    if not success and err then vim.notify(err, vim.log.levels.ERROR) end
  end, { desc = 'Location List' })

  vim.keymap.set('n', '<leader>xq', function()
    local success, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
    if not success and err then vim.notify(err, vim.log.levels.ERROR) end
  end, { desc = 'Quickfix List' })

  vim.keymap.set('n', '[q', vim.cmd.cprev, { desc = 'Previous Quickfix' })
  vim.keymap.set('n', ']q', vim.cmd.cnext, { desc = 'Next Quickfix' })
  vim.keymap.set('n', '<leader>xx', function() vim.diagnostic.setloclist { open = true } end, { desc = 'Diagnostics (loclist)' })
  vim.keymap.set('n', '<leader>xX', function() vim.diagnostic.setloclist { bufnr = 0, open = true } end, { desc = 'Buffer Diagnostics (loclist)' })
  vim.keymap.set('n', '<leader>xt', function() vim.cmd 'TodoTelescope' end, { desc = 'Todo' })
  vim.keymap.set('n', '<leader>xT', function() vim.cmd 'TodoTelescope keywords=TODO,FIX,FIXME' end, { desc = 'Todo/Fix/Fixme' })

  -- [[ Toggles <leader>u* (LazyVim Snacks.toggle defaults, with builtins) ]]
  vim.keymap.set('n', '<leader>us', function() vim.wo.spell = not vim.wo.spell end, { desc = 'Toggle Spelling' })
  vim.keymap.set('n', '<leader>uw', function() vim.wo.wrap = not vim.wo.wrap end, { desc = 'Toggle Wrap' })
  vim.keymap.set('n', '<leader>uL', function() vim.wo.relativenumber = not vim.wo.relativenumber end, { desc = 'Toggle Relative Number' })
  vim.keymap.set('n', '<leader>ul', function() vim.wo.number = not vim.wo.number end, { desc = 'Toggle Line Number' })
  vim.keymap.set('n', '<leader>ud', function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end, { desc = 'Toggle Diagnostics' })
  vim.keymap.set('n', '<leader>uc', function() vim.wo.conceallevel = vim.wo.conceallevel == 0 and 2 or 0 end, { desc = 'Toggle Conceal Level' })
  vim.keymap.set('n', '<leader>uA', function() vim.o.showtabline = vim.o.showtabline == 0 and 2 or 0 end, { desc = 'Toggle Tabline' })
  vim.keymap.set('n', '<leader>ub', function() vim.o.background = vim.o.background == 'dark' and 'light' or 'dark' end, { desc = 'Toggle Dark Background' })
  vim.keymap.set('n', '<leader>uT', function()
    local buf = vim.api.nvim_get_current_buf()
    if vim.treesitter.highlighter.active[buf] then
      vim.treesitter.stop(buf)
    else
      pcall(vim.treesitter.start, buf)
    end
  end, { desc = 'Toggle Treesitter' })
  -- <leader>uh (inlay hints) is buffer-local in the LSP attach (SECTION 6).
  -- <leader>uf = buffer format-on-save, <leader>uF = global (LazyVim.format toggles)
  vim.keymap.set('n', '<leader>uf', function()
    local cur = vim.b.autoformat
    if cur == nil then cur = vim.g.autoformat end
    vim.b.autoformat = not cur
    vim.notify('autoformat (buffer): ' .. tostring(vim.b.autoformat))
  end, { desc = 'Toggle Buffer Format on Save' })
  vim.keymap.set('n', '<leader>uF', function()
    vim.g.autoformat = not vim.g.autoformat
    vim.notify('autoformat (global): ' .. tostring(vim.g.autoformat))
  end, { desc = 'Toggle Format on Save' })
  -- Skipped (no Snacks here): <leader>uD dim, <leader>ua animate, <leader>ug indent,
  -- <leader>uS scroll, <leader>uz zen, <leader>dpp/<leader>dph profiler.
  vim.keymap.set('n', '<leader>ui', vim.show_pos, { desc = 'Inspect Pos' })
  vim.keymap.set('n', '<leader>uI', function()
    vim.treesitter.inspect_tree()
    vim.api.nvim_input 'I'
  end, { desc = 'Inspect Tree' })
  vim.keymap.set('n', '<leader>ur', '<cmd>nohlsearch<bar>diffupdate<bar>normal! <C-l><cr>', { desc = 'Redraw / Clear hlsearch / Diff Update' })
  vim.keymap.set('n', '<leader>uG', function() require('gitsigns').toggle_signs() end, { desc = 'Toggle Git Signs' })
  vim.keymap.set('n', '<leader>uC', function() require('telescope.builtin').colorscheme() end, { desc = 'Colorschemes' })

  -- [[ Git pickers (LazyVim Snacks.picker defaults, via Telescope) ]]
  vim.keymap.set('n', '<leader>ge', function() require('telescope.builtin').git_status() end, { desc = 'Git Explorer' })
  local function lazygit()
    if vim.fn.executable 'lazygit' == 1 then
      vim.cmd 'split | terminal lazygit'
    else
      vim.notify('lazygit not installed', vim.log.levels.WARN)
    end
  end
  vim.keymap.set('n', '<leader>gg', lazygit, { desc = 'Lazygit (Root Dir)' })
  vim.keymap.set('n', '<leader>gG', lazygit, { desc = 'Lazygit (cwd)' })
  vim.keymap.set('n', '<leader>gl', function() require('telescope.builtin').git_commits() end, { desc = 'Git Log' })
  vim.keymap.set('n', '<leader>gL', function() require('telescope.builtin').git_commits() end, { desc = 'Git Log (cwd)' })
  vim.keymap.set('n', '<leader>gf', function() require('telescope.builtin').git_bcommits() end, { desc = 'Git Current File History' })
  -- <leader>gb is per-line git log on main; Telescope has no equivalent picker.
  vim.keymap.set('n', '<leader>gb', function() require('telescope.builtin').git_bcommits() end, { desc = 'Git Blame Line (buffer commits)' })
  -- Skipped (no plugin here): <leader>gB/<leader>gY gitbrowse.

  -- [[ Quit / packages / misc ]]
  vim.keymap.set('n', '<leader>qq', '<cmd>qa<cr>', { desc = 'Quit All' })
  -- <leader>qs/qS/ql/qd (persistence.nvim sessions) skipped: no session plugin here.
  -- Lazy.nvim keys (<leader>pi/ps/pS/pu/pU) have no vim.pack UI equivalent;
  -- vim.pack.add() already installs missing plugins on startup.
  vim.keymap.set('n', '<leader>pm', '<cmd>Mason<cr>', { desc = 'Mason' })
  vim.keymap.set('n', '<leader>pa', function()
    vim.cmd 'MasonUpdate'
    vim.pack.update()
  end, { desc = 'Update packages (Mason + vim.pack)' })
  -- <leader>si is "Restart lsp" on main (LazyVim :lsp command); builtin here too.
  vim.keymap.set('n', '<leader>si', function()
    if vim.fn.exists ':lsp' == 2 then
      vim.cmd 'lsp restart'
    else
      vim.notify(':lsp command not available (needs Neovim >= 0.11)', vim.log.levels.WARN)
    end
  end, { desc = 'Restart LSP' })
  vim.keymap.set('n', '<leader>?', function() require('which-key').show { global = false } end, { desc = 'Buffer Local Keymaps (which-key)' })

  -- Floating/split terminal toggle (LazyVim <C-/> Snacks.terminal; <C-_> is the same key on some terminals)
  local term_buf
  local function toggle_terminal()
    if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
      local wins = vim.fn.win_findbuf(term_buf)
      if #wins > 0 then
        vim.api.nvim_win_close(wins[1], false)
      else
        vim.cmd 'botright split'
        vim.api.nvim_win_set_buf(0, term_buf)
        vim.cmd.startinsert()
      end
    else
      vim.cmd 'botright split | terminal'
      term_buf = vim.api.nvim_get_current_buf()
      vim.cmd.startinsert()
    end
  end
  vim.keymap.set({ 'n', 't' }, '<C-/>', toggle_terminal, { desc = 'Terminal (toggle split)' })
  vim.keymap.set({ 'n', 't' }, '<C-_>', toggle_terminal, { desc = 'Terminal (toggle split)' })

  -- Native multicursor (>= 0.13), copied from the main config.
  require 'custom.multicursor'
end

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
