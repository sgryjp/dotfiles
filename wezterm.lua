local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Platform detection
local triple = wezterm.target_triple
local is_mac = triple:find("darwin") ~= nil
local is_windows = triple:find("windows") ~= nil

-- Appearance
local function get_appearance()
  if wezterm.gui then
    return wezterm.gui.get_appearance()
  end
  return "Dark"
end

local function scheme_for_appearance(appearance)
  if appearance:find("Dark") then
    return "Tokyo Night (Goph)"
  else
    return "Tokyo Night Light (Goph)"
  end
end

config.color_scheme = scheme_for_appearance(get_appearance())
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_buttons = { "Hide", "Maximize", "Close" }

-- Font
config.font = wezterm.font_with_fallback({
  { family = "Moralerspace Argon HW", assume_emoji_presentation = false },
})
if is_mac then
  config.font_size = 13
elseif is_windows then
  config.font_size = 11
else
  config.font_size = 12
end

-- Platform-specific behavior
if is_windows then
  config.default_prog = { "nu", "-l" }
  config.window_background_opacity = 0
  config.win32_system_backdrop = "Mica"
end

return config
