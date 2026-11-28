return {
  {
    "stevearc/oil.nvim",
    opts = {
      default_file_explorer = true,
      view_options = { show_hidden = true },
      keymaps = {
        ["<CR>"] = function()
          local oil = require("oil")
          local entry = oil.get_cursor_entry()
          if not entry then return end
          if entry.type == "directory" then
            oil.select()
          else
            oil.select({ tab = true, close = true })
          end
        end,
        ["s"] = function()
          vim.ui.select({ "horizontal", "vertical" }, { prompt = "Open in split" }, function(choice)
            if choice then require("oil").select({ [choice] = true, close = true }) end
          end)
        end,
      },
    },
  },
}
