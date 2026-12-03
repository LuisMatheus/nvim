local function open_explorer(split)
  local directory = vim.fn.expand("%:p:h")
  if vim.bo.buftype ~= "" or vim.fn.isdirectory(directory) == 0 then
    directory = vim.fn.getcwd()
  end

  if split then
    vim.cmd.vsplit()
  end

  require("neo-tree.command").execute({
    source = "filesystem",
    position = "current",
    dir = directory,
  })
end

local function open_explorer_in_split()
  open_explorer(true)
end

return {
  { "stevearc/oil.nvim", enabled = false },
  {
    "nvim-neo-tree/neo-tree.nvim",
    keys = {
      { "<leader><Tab>q", open_explorer, desc = "Open Neo-tree" },
      { "<leader><Tab>Q", open_explorer_in_split, desc = "Open Neo-tree in split" },
      { "<C-w><Space>", open_explorer_in_split, desc = "Open Neo-tree in split" },
      { "<leader>w<Space>", open_explorer_in_split, desc = "Open Neo-tree in split" },
    },
    opts = {
      filesystem = {
        hijack_netrw_behavior = "open_current",
        filtered_items = { visible = true },
      },
    },
  },
}
