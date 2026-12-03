--- @type LazySpec
-- Replaces the previous neo-tree setup. No snacks equivalent exists for file
-- nesting, the special-buffer guard, or neo-tree's indent expander glyphs.
return {
  {
    "folke/snacks.nvim",
    optional = true,
    --- @module "snacks"
    --- @type snacks.Config
    opts = {
      explorer = {}, -- enable the explorer (it replaces netrw)
      picker = {
        actions = {
          -- neo-tree's Y: copy the node path to the system clipboard
          copy_path = { action = "yank", reg = "+", field = "file", desc = "Copy Path to Clipboard" },
        },
        sources = {
          explorer = {
            hidden = true, -- neo-tree: hide_dotfiles = false
            ignored = true, -- neo-tree: filtered_items.visible = true
            exclude = { ".DS_Store" }, -- neo-tree: never_show
            -- neo-tree: hide_root_node / retain_hidden_root_indent
            transform = function(item, ctx)
              if item.file == ctx.picker:cwd() then
                return false
              end
              -- dotfiles and anything under them: default colors, not SnacksPickerPathHidden gray
              local it = item
              while it do
                if it.hidden then
                  item.filename_hl = item.dir and "SnacksPickerDirectory" or "SnacksPickerFile"
                  break
                end
                it = it.parent
              end
            end,
            -- position right, width 60; search bar hidden until `/` is pressed
            layout = { hidden = { "input" }, layout = { position = "right", width = 60 } },
            win = {
              list = {
                keys = {
                  Y = "copy_path",
                  O = "explorer_open",
                },
              },
            },
          },
        },
        icons = {
          git = {
            -- neo-tree shows `unstaged` for every unstaged change and `staged` for the rest
            added = "󰄱",
            modified = "󰄱",
            deleted = "󰄱",
            renamed = "󰄱",
            staged = "󰱒",
          },
        },
      },
    },
    keys = {
      {
        "<leader>e",
        function()
          Snacks.explorer({ cwd = LazyVim.root() })
        end,
        desc = "Explorer (Root Dir)",
      },
      {
        "<leader>E",
        function()
          Snacks.explorer()
        end,
        desc = "Explorer (cwd)",
      },
      {
        "<leader>ge",
        function()
          Snacks.picker.git_status()
        end,
        desc = "Git Explorer",
      },
      {
        "<leader>be",
        function()
          Snacks.picker.buffers()
        end,
        desc = "Buffer Explorer",
      },
    },
  },
}
