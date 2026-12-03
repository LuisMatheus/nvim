local map = vim.keymap.set
map({ "n", "x" }, "d", '"_d', { desc = "Delete without yanking" })
map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
local function explore(split)
  local path = vim.fn.expand("%:p:h")
  if path == "" then path = vim.fn.getcwd() end
  if split then vim.cmd.vsplit() end
  require("neo-tree.command").execute({ source = "filesystem", position = "current", dir = path })
end
map("n", "<leader><Tab>q", function() explore(false) end, { desc = "Open Neo-tree" })
map("n", "<leader><Tab>Q", function() explore(true) end, { desc = "Open Neo-tree in split" })
map("n", "<C-w><Space>", function() explore(true) end, { desc = "Open Neo-tree in split" })
map("n", "<leader>w<Space>", function() explore(true) end, { desc = "Open Neo-tree in split" })

map("x", "<leader>sg", function()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {
    type = vim.fn.mode(),
    exclusive = vim.o.selection == "exclusive",
  })
  local selection = table.concat(lines, "\n")
  if selection == "" then
    return
  end
  local flags = { "--fixed-strings" }
  if #lines > 1 then
    flags[#flags + 1] = "--multiline"
  end
  vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
  LazyVim.pick.open("grep_string", { search = selection, use_regex = true, additional_args = flags })
end, { desc = "Grep selection in project" })

map("x", "<leader>sv", function()
  require("grug-far").with_visual_selection({
    transient = true,
    prefills = { paths = vim.fn.escape(LazyVim.root(), " ") },
  })
end, { desc = "Replace selection in project" })

map("n", "<leader>od", function() Snacks.terminal("lazydocker") end, { desc = "Lazydocker" })
map("n", "<leader>nd", function() require("orgmode").action("agenda.prompt") end, { desc = "Org agenda" })
map("n", "<leader>nD", function()
  vim.ui.input({ prompt = "Date (YYYY-MM-DD): ", default = os.date("%Y-%m-%d") }, function(date)
    if not date then return end
    if not date:match("^%d%d%d%d%-%d%d%-%d%d$") then
      vim.notify("Use YYYY-MM-DD", vim.log.levels.ERROR)
      return
    end
    local directory = vim.fn.expand("~/org/journal")
    vim.fn.mkdir(directory, "p")
    vim.cmd.edit(vim.fn.fnameescape(directory .. "/" .. os.date("%Y-%m-%d") .. ".org"))
    vim.api.nvim_buf_set_lines(0, -1, -1, false, { "* TODO ", "SCHEDULED: <" .. date .. ">" })
    vim.api.nvim_win_set_cursor(0, { vim.api.nvim_buf_line_count(0) - 1, 7 })
    vim.cmd.startinsert()
  end)
end, { desc = "New scheduled journal entry" })
map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
