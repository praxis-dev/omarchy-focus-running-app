# omarchy-focus-running-app

Picking an app that is already running, in Omarchy's app list or in the
Omarchy menu, takes you to its window, also for Telegram.

- Without it, picking Telegram while it runs on another workspace does
  nothing you can see: the "Launching Telegram…" notice stays for 15 seconds
  and you stay where you were.
- Omarchy does not let Telegram take focus by itself, so that a new message
  does not pull you away from your work. That stays as it is: a window may
  take focus only in the three seconds after the app list or the menu closes.
- Needs Omarchy with the Lua Hyprland config. Made and tested on Hyprland
  0.56.2.

## Install

```bash
git clone https://github.com/praxis-dev/omarchy-focus-running-app ~/.local/share/omarchy-focus-running-app
```

Add this line to `~/.config/hypr/bindings.lua`:

```lua
dofile(os.getenv("HOME") .. "/.local/share/omarchy-focus-running-app/focus-running-app.lua")
```

Then apply and check:

```bash
hyprctl reload && hyprctl configerrors
```

## Uninstall

Remove the line and run `hyprctl reload`.

## Settings

At the top of `focus-running-app.lua`:

- `M.window_ms`: how long after the app list or the menu closes a window may
  still take focus, in milliseconds.
- `M.launcher_namespaces`: the layer names of the app list and the menu.

## How it works

An app started a second time asks Hyprland to bring its window forward.
Omarchy's rule for Telegram (`focus_on_activate = false`) refuses that, and
Hyprland only marks the window as wanting attention (the `window.urgent`
event). The script focuses a window marked this way if the app list
(`omarchy-dock-apps` layer) or the Omarchy menu (`omarchy-menu` layer) closed
within the last three seconds.

A message that arrives in those three seconds also takes you to Telegram.

## License

MIT
