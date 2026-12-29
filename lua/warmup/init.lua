local M = {}
local api = vim.api

-- Exercises --------------------------------------------------
local exercises = require 'plugins.warmup.exercises'

-- State ------------------------------------------------------

local state = {}

local function elapsed() return (vim.uv.hrtime() - state.started) / 1e9 end

local function format_time(seconds) return string.format('%02d:%02d', math.floor(seconds / 60), math.floor(seconds % 60)) end

-- UI ---------------------------------------------------------

local function render()
  if not state.active or not api.nvim_buf_is_valid(state.ui_buf) then return end

  local task = exercises[state.index]
  local task_time = (vim.uv.hrtime() - state.task_started) / 1e9

  local lines = {
    '  WARMUP  |  ' .. state.index .. '/' .. #exercises,
    '',
    '  ' .. task.title,
    '',
    '  ' .. task.instruction,
    '',
    '  Task:  ' .. format_time(task_time),
    '  Total: ' .. format_time(elapsed()),
    '',
    '  [q] Quit',
  }

  vim.bo[state.ui_buf].modifiable = true
  api.nvim_buf_set_lines(state.ui_buf, 0, -1, false, lines)
  vim.bo[state.ui_buf].modifiable = false
end

-- Exercise ---------------------------------------------------

local function is_complete(task)
  local expected = task.expect

  if expected.cursor then return vim.deep_equal(api.nvim_win_get_cursor(state.win), expected.cursor) end

  if expected.lines then return vim.deep_equal(api.nvim_buf_get_lines(state.buf, 0, -1, false), expected.lines) end

  return false
end

local function show_results()
  local total = elapsed()
  local task_times = vim.deepcopy(state.task_times)

  local lines = {
    '  WARMUP COMPLETED',
    '',
    '  Total: ' .. format_time(total),
    '',
    '  Exercise Results',
    '  ------------------------------',
  }

  for i, seconds in ipairs(task_times) do
    table.insert(lines, string.format('  %d. %-20s %s', i, exercises[i].title, format_time(seconds)))
  end

  table.insert(lines, '')
  table.insert(lines, '  Press q to close')

  local buf = api.nvim_create_buf(false, true)

  api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = 'wipe'

  local width = 44
  local height = #lines

  local win = api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = math.max(0, math.floor((vim.o.lines - height) / 2)),
    col = math.max(0, math.floor((vim.o.columns - width) / 2)),
    style = 'minimal',
    border = 'rounded',
    title = ' Warmup Results ',
    title_pos = 'center',
  })

  vim.keymap.set('n', 'q', function()
    if api.nvim_win_is_valid(win) then api.nvim_win_close(win, true) end
  end, { buffer = buf, desc = 'Close warmup results' })

  vim.keymap.set('n', '<Esc>', function()
    if api.nvim_win_is_valid(win) then api.nvim_win_close(win, true) end
  end, { buffer = buf, desc = 'Close warmup results' })
end

local function next_exercise()
  -- Record current exercise time
  state.task_times[state.index] = (vim.uv.hrtime() - state.task_started) / 1e9

  state.index = state.index + 1

  if state.index > #exercises then
    show_results()
    M.stop()
    return
  end

  local task = exercises[state.index]

  state.task_started = vim.uv.hrtime()

  api.nvim_buf_set_lines(state.buf, 0, -1, false, task.lines)
  api.nvim_win_set_cursor(state.win, task.start)

  render()
end

local function check()
  if not state.active or state.checking then return end

  if is_complete(exercises[state.index]) then
    state.checking = true

    vim.notify('Correct!', vim.log.levels.INFO)

    vim.defer_fn(function()
      if state.active then
        next_exercise()
        state.checking = false
      end
    end, 400)
  end
end

-- Lifecycle --------------------------------------------------

function M.stop()
  if not state.active then return end

  state.active = false

  if state.timer then
    state.timer:stop()
    state.timer:close()
  end

  if state.augroup then api.nvim_del_augroup_by_id(state.augroup) end

  if state.float and api.nvim_win_is_valid(state.float) then api.nvim_win_close(state.float, true) end

  state = {}
end

function M.start()
  if state.active then
    vim.notify 'Warmup is already running'
    return
  end

  state = {
    active = true,
    index = 1,
    started = vim.uv.hrtime(),
    task_started = vim.uv.hrtime(),
    task_times = {},
  }

  -- Exercise buffer
  state.buf = api.nvim_create_buf(false, true)
  api.nvim_set_current_buf(state.buf)
  state.win = api.nvim_get_current_win()

  vim.bo[state.buf].buftype = 'nofile'
  vim.bo[state.buf].bufhidden = 'wipe'
  vim.bo[state.buf].swapfile = false

  -- Instruction window
  state.ui_buf = api.nvim_create_buf(false, true)
  local ui_width = math.min(65, vim.o.columns - 4)
  local ui_height = 10

  state.float = api.nvim_open_win(state.ui_buf, false, {
    relative = 'editor',
    width = ui_width,
    height = ui_height,
    row = 1,
    col = math.floor((vim.o.columns - ui_width) / 2),
    style = 'minimal',
    border = 'rounded',
    focusable = false,
  })

  vim.bo[state.ui_buf].modifiable = false

  -- Quit mapping
  vim.keymap.set('n', 'q', M.stop, {
    buffer = state.buf,
    desc = 'Quit warmup',
  })

  -- Observe exercise results
  state.augroup = api.nvim_create_augroup('Warmup', {
    clear = true,
  })

  api.nvim_create_autocmd({
    'CursorMoved',
    'TextChanged',
    'InsertLeave',
  }, {
    group = state.augroup,
    buffer = state.buf,
    callback = check,
  })

  -- Timer
  state.timer = vim.uv.new_timer()
  state.timer:start(0, 1000, vim.schedule_wrap(render))

  -- Load first exercise
  local task = exercises[state.index]
  api.nvim_buf_set_lines(state.buf, 0, -1, false, task.lines)
  api.nvim_win_set_cursor(state.win, task.start)

  render()
end

return M
