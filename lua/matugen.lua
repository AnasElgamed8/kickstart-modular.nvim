 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#12140e',
    base02 = '#1d1f18',
    base03 = '#8e9382',
    base04 = '#c4c8b6',
    base05 = '#e3e3d8',
    base06 = '#e3e3d8',
    base07 = '#e3e3d8',
    base08 = '#ffb4ab',
    base09 = '#75daad',
    base0A = '#bdcc9f',
    base0B = '#afd274',
    base0C = '#75daad',
    base0D = '#afd274',
    base0E = '#bdcc9f',
    base0F = '#d9e9ba',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e3e3d8',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#8e9382',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e3e3d8',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#8e9382',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#afd274',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#c4c8b6',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#afd274' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#bdcc9f' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#75daad' })
  hi('TelescopeSelection',      { fg = '#e3e3d8',          bg = '#1d1f18' })
  hi('TelescopeSelectionCaret', { fg = '#afd274',             bg = '#1d1f18' })
  hi('TelescopeMatching',       { fg = '#afd274',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e3e3d8',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#8e9382',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e3e3d8',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#afd274',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#afd274' })
  hi('MiniPickMatchCurrent',      { fg = '#e3e3d8',          bg = '#1d1f18' })
  hi('MiniPickPromptCaret', { fg = '#afd274',             bg = '#1d1f18' })
  hi('MiniPickMatchRanges',       { fg = '#afd274',             bold = true })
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
