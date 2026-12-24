local terminal = "alacritty"
local fileManager = "nemo"
local menu =
	'bemenu-run -i -H 20 --fn "FiraCode Nerd Font Mono Bold 9" --tb "#1e2127" --tf "#ffffff" --fb "#1e2127" --ff "#ffffff" --cb "#1e2127" --cf "#ffffff" --nb "#1e2127" --nf "#ffffff" --ab "#1e2127" --af "#ffffff" --hb "#ff90be" --hf "#282c34" --fbb "#fff000" --fbf "#ffeeff" -p "run >" --hp 6'


local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local workspaces = { "W", "E", "R", "T", "S", "D", "F", "G", "V" }

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + backslash", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)

hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.submap("system"))
hl.define_submap("system", function()
	hl.bind(
		mainMod .. " + Q",
		hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
	)

	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + CONTROL + SPACE", hl.dsp.window.fullscreen({ action = "toggle" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))

hl.bind(mainMod .. " + Return", hl.dsp.layout("swapwithmaster master"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapprev loop"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("swapnext loop"))
hl.bind(mainMod .. " + H", hl.dsp.layout("mfact -0.05"))
hl.bind(mainMod .. " + L", hl.dsp.layout("mfact +0.05"))
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.layout("removemaster"))

hl.bind(mainMod .. " + M", hl.dsp.submap("master"))
hl.define_submap("master", function()
	hl.bind(mainMod .. " + N", function()
		hl.dispatch(hl.dsp.layout("mfact exact 0.55"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("V", hl.dsp.layout("orientationleft"))
	hl.bind("H", hl.dsp.layout("orientationtop"))

	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Switch workspaces with mainMod + workspaces[]
-- Move active window to a workspace with mainMod + SHIFT + workspaces[]

for i, workspace in ipairs(workspaces) do
	hl.bind(mainMod .. " + " .. workspace, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. workspace, hl.dsp.window.move({ workspace = i, follow = false }))

    --[[ local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i })) ]]
end

hl.bind(mainMod .. " + 0", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "special:magic" }))

--[[ hl.bind(mainMod .. " + SPACE", hl.dsp.submap("layout"))
hl.define_submap("layout", "reset", function()
	--
	--     for i, layout in ipairs(layouts) do
	--         hl.bind(mainMod .. " + " .. workspaces[i], hl.set_layout(layout))
	--     end
	-- 	-- hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("hyprctl keyword general:layout master"))
	-- 	-- hl.bind(mainMod .. " + W", hl.dsp.submap("reset"))
	-- 	-- hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("hyprctl keyword general:layout monocle"))
	-- 	-- hl.bind(mainMod .. " + E", hl.dsp.submap("reset"))
	--
	hl.bind("escape", hl.dsp.submap("reset"))
end) ]]

-- applications

hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))

hl.bind("Print", hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("slurp | grim -g - - | wl-copy"))
hl.bind(
	mainMod .. " + SHIFT + Print",
	hl.dsp.exec_cmd("grim $(xdg-user-dir PICTURES)/screenshots/$(date +%Y-%m-%d-%H%M%S)-screenshot.png")
)
hl.bind(
	mainMod .. " + CONTROL + Print",
	hl.dsp.exec_cmd("slurp | grim -g - $(xdg-user-dir PICTURES)/screenshots/$(date +%Y-%m-%d-%H%M%S)-screenshot.png")
)

hl.bind(mainMod .. " + ALT + F", hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd("brave"))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

local function define_special_workspace(keybind, workspace, command, pattern)
    if not pattern then
        pattern = command
    end
    hl.bind(keybind, function ()
        hl.dispatch(hl.dsp.workspace.toggle_special(workspace))
        local ws = hl.get_active_special_workspace();
        if not ws then
            return
        end
        local found = false
        for _, client in ipairs(hl.get_workspace_windows(ws)) do
            if client.class:find(pattern, 1, true) then
                found = true
                break
            end
        end

        if not found then
            hl.dispatch(hl.dsp.exec_cmd(command))
        end
    end)
end

define_special_workspace(mainMod .. " + ALT + V", "soundsystem", "pwvucontrol")

hl.bind(mainMod .. " + O", hl.dsp.submap("apps"))
hl.define_submap("apps", "reset", function()
	hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(fileManager))
	hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("~/scripts/flatpak_launcher.sh"))
	hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("~/scripts/script_launcher.sh"))

    define_special_workspace(mainMod .. " + M", "musicplayer", "spotify-launcher", "spotify")

	hl.bind("escape", hl.dsp.submap("reset"))
end)

