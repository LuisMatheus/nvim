return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      overrides = {
        filetype = {
          markdown = {
            render_modes = { "n", "c", "t", "v", "V", "\22", "s", "S", "\19" },
            anti_conceal = { enabled = false },
            heading = {
              icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
              position = "inline",
            },
            win_options = {
              conceallevel = { default = 0, rendered = 3 },
              concealcursor = { default = "nvc", rendered = "nvc" },
            },
          },
        },
      },
    },
  },
}
