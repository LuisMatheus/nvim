local function link_at_cursor()
  local parser = vim.treesitter.get_parser(0, "markdown")
  if not parser then
    return
  end
  parser:parse(true)

  local node = vim.treesitter.get_node({ ignore_injections = false })
  while node do
    if node:type() == "inline_link" then
      for child in node:iter_children() do
        if child:type() == "link_destination" then
          local target = vim.treesitter.get_node_text(child, 0)
          return target:match("^<(.*)>$") or target
        end
      end
    end
    node = node:parent()
  end
end

local function find_heading(anchor)
  local parser = vim.treesitter.get_parser(0, "markdown")
  if not parser then
    return
  end
  local tree = parser:parse()[1]
  local query = vim.treesitter.query.parse("markdown", [[
    (atx_heading (inline) @title)
    (setext_heading (paragraph) @title)
  ]])
  for _, title in query:iter_captures(tree:root(), 0) do
    local text = vim.trim(vim.treesitter.get_node_text(title, 0))
    local slug = vim.fn.tolower(text):gsub("[%c%p]", function(char)
      return (char == "-" or char == "_") and char or ""
    end):gsub("%s", "-")
    if slug == anchor then
      return title:start() + 1
    end
  end
end

local function follow_link()
  local target = link_at_cursor()
  if not target or target == "" then
    return false
  end

  if target:match("^https?://") or target:match("^mailto:") then
    local _, err = vim.ui.open(target)
    if err then
      vim.notify(err, vim.log.levels.WARN)
    end
    return true
  end

  local path, fragment = target:match("^([^#]*)#?(.*)$")
  if path:match("^%a[%w+.-]*:") and not path:match("^file://") then
    return false
  end

  vim.cmd("normal! m'")
  if path ~= "" then
    if path:match("^file://") then
      path = vim.uri_to_fname(path)
    else
      path = vim.uri_decode(path)
      if vim.fn.isabsolutepath(path) == 0 then
        local directory = vim.fs.dirname(vim.api.nvim_buf_get_name(0)) or vim.fn.getcwd()
        path = vim.fs.joinpath(directory, path)
      end
    end
    path = vim.fs.normalize(path, { expand_env = false })
    if not vim.uv.fs_stat(path) then
      vim.notify("Markdown link target not found: " .. path, vim.log.levels.WARN)
      return true
    end
    vim.cmd.edit(vim.fn.fnameescape(path))
  end

  if fragment ~= "" then
    local anchor = vim.uri_decode(fragment)
    local line = tonumber(anchor:match("^L(%d+)$") or anchor:match("^L(%d+)%-L%d+$"))
    if not line and vim.bo.filetype == "markdown" then
      line = find_heading(anchor)
    end
    if line and line >= 1 and line <= vim.api.nvim_buf_line_count(0) then
      vim.api.nvim_win_set_cursor(0, { line, 0 })
    else
      vim.notify("Markdown link anchor not found: #" .. anchor, vim.log.levels.WARN)
    end
  end
  return true
end

local default_gx = vim.iter(vim.api.nvim_get_keymap("n")):find(function(mapping)
  return mapping.lhs == "gx"
end)

vim.keymap.set("n", "gx", function()
  if not follow_link() and default_gx and default_gx.callback then
    default_gx.callback()
  end
end, { buffer = true, desc = "Follow Markdown link" })

vim.keymap.set("n", "<C-LeftMouse>", function()
  local mouse = vim.fn.getmousepos()
  if mouse.line == 0 or mouse.column == 0 then
    return
  end
  vim.api.nvim_set_current_win(mouse.winid)
  vim.api.nvim_win_set_cursor(mouse.winid, { mouse.line, mouse.column - 1 })
  if vim.bo.filetype == "markdown" then
    follow_link()
  end
end, { buffer = true, desc = "Follow Markdown link under mouse" })

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "")
  .. " | silent! nunmap <buffer> gx | silent! nunmap <buffer> <C-LeftMouse>"
