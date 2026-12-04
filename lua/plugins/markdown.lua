return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      overrides = {
        filetype = {
          markdown = {
            anti_conceal = { ignore = { link = { "n", "v", "V", "\22", "c" } } },
            win_options = {
              concealcursor = { default = "nvc", rendered = "nvc" },
            },
          },
        },
      },
    },
  },
}
