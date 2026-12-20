-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Virtual display for Sunshine, so streaming works with the real monitor off.
-- The real monitor mirrors it. It has no description while it is off, so it is
-- matched by port as well.
hl.monitor({ output = "sunshine", mode = "2560x1440@120", position = "0x0", scale = 1 })
for _, output in ipairs({ "desc:GIGA-BYTE TECHNOLOGY CO. LTD. GO27Q24G 26162F001472", "HDMI-A-1" }) do
  hl.monitor({ output = output, mode = "2560x1440@240", position = "auto", scale = 1, mirror = "sunshine" })
end
o.launch_on_start("hyprctl output create headless sunshine")

-- omarchy floats the Battle.net launcher, which keeps it above every tiled
-- window on its workspace.
o.window({ class = "^steam_app_battlenet$", title = "^Battle\\.net$" }, { tile = true })

-- World of Warcraft opens fullscreen on workspace 5. A window rule can't name
-- the workspace: each monitor owns a block of ten ids, so slot 5 is only known
-- once the monitor is.
hl.on("window.open", function(window)
  if window.class ~= "steam_app_battlenet" or window.title ~= "World of Warcraft" then
    return
  end

  local target = "address:" .. window.address
  local id = o.workspaces.workspace_id(hl.get_active_monitor(), 5)
  hl.dispatch(hl.dsp.window.move({ workspace = tostring(id), window = target }))
  hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = target }))
end)

-- Seed the Quake console (Super + grave) with herdr instead of the default
-- agent. Omarchy's seeding hook in default/hypr/qconsole.lua has no option for
-- this and its subscription is not exposed, so swap the command it runs.
local exec_cmd = hl.exec_cmd
hl.exec_cmd = function(cmd, ...)
  if cmd == "omarchy-agent" then
    cmd = "omarchy-launch-tui --app-id=org.omarchy.agent herdr"
  end
  return exec_cmd(cmd, ...)
end
