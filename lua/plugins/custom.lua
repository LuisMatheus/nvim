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
  {
    "nvim-orgmode/orgmode",
    event = "VeryLazy",
    ft = { "org" },
    opts = {
      org_agenda_files = { "~/org/*.org", "~/org/journal/*.org" },
      org_default_notes_file = "~/org/refile.org",
      org_todo_keywords = { "TODO", "IN-PROGRESS", "STRT", "HOLD", "WAIT", "|", "DONE", "KILL", "NO", "YES", "OKAY", "[X]" },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "xml", "go", "gomod", "elixir", "yaml", "json", "dockerfile", "terraform", "graphql" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { graphql = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { xml = { "xmllint" } }, formatters = { xmllint = { command = "xmllint", args = { "--format", "-" }, stdin = true } } } },
}
