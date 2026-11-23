local M = {}

local terminal_win = nil -- Store floating window ID
local terminal_dir = nil -- Directory selected when the screen session is created
local screen_session = "nvim_" .. vim.fn.getpid()

local function buffer_directory()
  local bufname = vim.api.nvim_buf_get_name(0)  -- Get buffer name
  local filetype = vim.bo.filetype  -- Get current buffer's filetype
  if filetype == "netrw" then
    return vim.b.netrw_curdir or vim.fn.getcwd()
  elseif bufname == "" then
    return vim.fn.getcwd()
  end
  return vim.fn.fnamemodify(bufname, ":p:h")
end

local function open_terminal(dir)
    local buf = vim.api.nvim_create_buf(false, true)
    local opts = {
      relative = "editor",
      width = math.floor(vim.o.columns - 2),
      height = math.floor(vim.o.lines - 4),
      row = math.floor(2),
      col = math.floor(1),
      style = "minimal",
      border = "rounded",
    }
    terminal_win = vim.api.nvim_open_win(buf, true, opts)


    -- Force colors to avoid issues with some color schemes
    vim.api.nvim_win_set_option(terminal_win, 'winhighlight', 'Normal:TermNormal')
    vim.api.nvim_set_hl(0, 'TermNormal', {
      -- Classic b&w:
      fg = "#FFFFFF",  -- White foreground
      bg = "#000000",  -- Black background
      -- -- Green monochrome:
      -- fg = "#00FF00",  -- Bright green foreground
      -- bg = "#1A2A1A",  -- Dark green-gray background for contrast
    })
    vim.api.nvim_win_call(terminal_win, function()
      vim.opt_local.termguicolors = true
    end)


    -- Start or attach to a persistent 'screen' session in the current directory
    vim.fn.termopen("cd " .. vim.fn.shellescape(dir) .. " && screen -UdRR " .. screen_session .. "; exit")

    vim.cmd("startinsert")
end

local function screen_session_exists()
  local output = vim.fn.system("screen -ls " .. vim.fn.shellescape(screen_session))
  return string.find(output, screen_session, 1, true) ~= nil
end

function M.toggle_persistent_terminal()
  if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
    vim.api.nvim_win_close(terminal_win, true)
    terminal_win = nil
    return
  end

  -- A detached session is still the same terminal; an exited session is not.
  if terminal_dir and not screen_session_exists() then
    terminal_dir = nil
  end

  -- Reopen the existing screen session in its original directory without
  -- asking for a new directory choice.
  if terminal_dir then
    open_terminal(terminal_dir)
    return
  end

  local launch_dir = vim.g.dotfiles_launch_cwd or vim.fn.getcwd()
  local current_dir = buffer_directory()
  local choices = {
    { path = launch_dir, label = "Launch directory: " .. launch_dir },
    { path = current_dir, label = "Current buffer directory: " .. current_dir },
  }
  vim.ui.select(choices, {
    prompt = "Open persistent terminal at:",
    format_item = function(choice)
      return choice.label
    end,
  }, function(choice)
    if choice then
      terminal_dir = choice.path
      open_terminal(terminal_dir)
    end
  end)
end
vim.api.nvim_set_keymap("n", "<F12>", ":lua require'custom.persistent_terminal'.toggle_persistent_terminal()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("t", "<F12>", "<C-\\><C-n>:lua require'custom.persistent_terminal'.toggle_persistent_terminal()<CR>", { noremap = true, silent = true })

function M.check_screen_on_exit()
  local screen_status = vim.fn.system("screen -ls " .. screen_session)
  if string.find(screen_status, screen_session) then
    vim.ui.select(
      { "Yes", "No" },
      { prompt = "Screen session still active. Do you want to kill it?" },
      function(choice)
        if choice == "Yes" then
          vim.fn.system("screen -S " .. screen_session .. " -X quit && clear")
        end
      end
    )
  end
end

vim.api.nvim_create_autocmd("VimLeavePre", { callback = M.check_screen_on_exit })

return M
