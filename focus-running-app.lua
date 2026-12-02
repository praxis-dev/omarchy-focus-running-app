-- Focus running app: picking an app in the app list that is already running
-- takes you to its window, also for apps that Omarchy does not let take focus
-- by themselves (Telegram).
--
-- Loaded by a dofile line in ~/.config/hypr/bindings.lua.
--
-- How it works: an app started a second time asks Hyprland to bring its
-- window forward. Omarchy turns that off for Telegram, so that a new message
-- does not pull you away from your work; Hyprland then only marks the window
-- as wanting attention. This script honors that mark for a few seconds after
-- the app list or the menu closes, when it is the answer to what you just picked.

local M = {}

-- Layer names of the places an app is picked from: the app list and the
-- Omarchy menu (see `hyprctl layers` while one is open).
M.launcher_namespaces = { "omarchy-dock-apps", "omarchy-menu" }

-- How long after one of them closes a window may still take focus.
M.window_ms = 3000

local armed = false
local generation = 0 -- tells a timer whether it is still the current one

local function is_launcher(namespace)
  for _, name in ipairs(M.launcher_namespaces) do
    if name == namespace then
      return true
    end
  end
  return false
end

hl.on("layer.closed", function(layer)
  if not layer or not is_launcher(layer.namespace) then
    return
  end
  armed = true
  generation = generation + 1
  local this_generation = generation
  hl.timer(function()
    if generation == this_generation then
      armed = false
    end
  end, { timeout = M.window_ms, type = "oneshot" })
end)

hl.on("window.urgent", function(window)
  if not armed or not window then
    return
  end
  armed = false
  hl.dispatch(hl.dsp.focus({ window = "address:" .. window.address }))
end)

return M
