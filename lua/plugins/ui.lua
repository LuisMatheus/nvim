return {
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.spec = opts.spec or {}
      table.insert(opts.spec, { "<leader>uM", group = "Smear Cursor" })

      -- Keep both controls visible when the UI menu needs to scroll.
      opts.sort = opts.sort or { "local", "order", "group", "alphanum", "mod" }
      table.insert(opts.sort, 1, function(item)
        local keys = item.node.keys
        return (keys == "<Space>uB" or keys == "<Space>uM") and 0 or 1
      end)
    end,
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    opts = { scope = { enabled = true } },
    keys = {
      {
        "<leader>uB",
        function()
          local styles = {
            { name = "Scope guide", enabled = true, show_start = false, show_end = false, show_exact_scope = false },
            { name = "Scope guide with boundaries", enabled = true, show_start = true, show_end = true, show_exact_scope = false },
            { name = "Scope guide with exact boundaries", enabled = true, show_start = true, show_end = true, show_exact_scope = true },
            { name = "Scope off", enabled = false },
          }
          vim.ui.select(styles, {
            prompt = "Indent scope",
            format_item = function(style)
              return style.name
            end,
          }, function(style)
            if style then
              require("ibl").update({
                scope = {
                  enabled = style.enabled,
                  show_start = style.show_start,
                  show_end = style.show_end,
                  show_exact_scope = style.show_exact_scope,
                },
              })
            end
          end)
        end,
        desc = "Indent scope",
      },
    },
  },
}
