 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#000000',
    base02 = '#171d26',
    base03 = '#5a616d',
    base04 = '#c2c6d2',
    base05 = '#e3e5ec',
    base06 = '#e3e5ec',
    base07 = '#e3e5ec',
    base08 = '#f53c3c',
    base09 = '#ffb4a9',
    base0A = '#00baff',
    base0B = '#d23a25',
    base0C = '#ff9080',
    base0D = '#ec9d93',
    base0E = '#80ddff',
    base0F = '#b3eaff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e3e5ec',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#5a616d',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e3e5ec',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#5a616d',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#d23a25',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#c2c6d2',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#d23a25' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#00baff' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#ffb4a9' })
  hi('TelescopeSelection',      { fg = '#e3e5ec',          bg = '#171d26' })
  hi('TelescopeSelectionCaret', { fg = '#d23a25',             bg = '#171d26' })
  hi('TelescopeMatching',       { fg = '#d23a25',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e3e5ec',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#5a616d',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e3e5ec',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#d23a25',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#d23a25' })
  hi('MiniPickMatchCurrent',      { fg = '#e3e5ec',          bg = '#171d26' })
  hi('MiniPickPromptCaret', { fg = '#d23a25',             bg = '#171d26' })
  hi('MiniPickMatchRanges',       { fg = '#d23a25',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
