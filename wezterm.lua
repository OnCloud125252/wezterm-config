local function tableMerge(t1, t2)
  t1 = t1 or {}
  for k, v in pairs(t2) do
    if type(v) == "table" then
      if type(t1[k] or false) == "table" then
        tableMerge(t1[k] or {}, t2[k] or {})
      else
        t1[k] = v
      end
    else
      t1[k] = v
    end
  end
  return t1
end

local wezterm = require("wezterm")

local action = wezterm.action
local nerdfonts = wezterm.nerdfonts
local config = wezterm.config_builder()

config.color_scheme = "OneDark (base16)"
config.window_decorations = "RESIZE"
config.window_padding = {
  left = "1cell",
  right = "1cell",
  top = "0.5cell",
  bottom = "0.5cell",
}
config.window_frame = {
  border_left_width = "1px",
  border_right_width = "1px",
  border_bottom_height = "1px",
  border_top_height = "1px",
  border_left_color = "#54565d",
  border_right_color = "#54565d",
  border_bottom_color = "#54565d",
  border_top_color = "#54565d",
}
config.window_background_opacity = 0.95
config.macos_window_background_blur = 10
config.enable_scroll_bar = false
config.inactive_pane_hsb = {
  brightness = 0.5,
}

config.notification_handling = "AlwaysShow"

config.font = wezterm.font_with_fallback({ "MesloLGS NF", "PingFang TC", "Noto Sans Bamum" })
config.font_size = 15
config.initial_cols = 175
config.initial_rows = 49
config.default_cursor_style = "BlinkingBar"
config.animation_fps = 60

config.exit_behavior = "Close"

config.keys = {
  {
    mods = "OPT",
    key = "LeftArrow",
    action = action.SendKey({
      mods = "ALT",
      key = "b",
    }),
  },
  {
    mods = "OPT",
    key = "RightArrow",
    action = action.SendKey({
      mods = "ALT",
      key = "f",
    }),
  },
  {
    mods = "CMD",
    key = "LeftArrow",
    action = action.SendKey({
      mods = "CTRL",
      key = "a",
    }),
  },
  {
    mods = "CMD",
    key = "RightArrow",
    action = action.SendKey({
      mods = "CTRL",
      key = "e",
    }),
  },
  {
    mods = "CMD",
    key = "Backspace",
    action = action.SendKey({
      mods = "CTRL",
      key = "u",
    }),
  },
  {
    mods = "CMD",
    key = "b",
    action = action.SpawnCommandInNewTab({
      args = { "/opt/homebrew/bin/btop" },
    }),
  },
  {
    mods = "CMD",
    key = "s",
    action = action.SpawnCommandInNewTab({
      args = { "/opt/homebrew/bin/lazyssh" },
    }),
  },
  {
    mods = "CTRL",
    key = "n",
    action = action.SpawnCommandInNewWindow({
      cwd = wezterm.home_dir,
    }),
  },
  {
    mods = "CTRL",
    key = "t",
    action = action.SpawnCommandInNewTab({
      cwd = wezterm.home_dir,
    }),
  },
  {
    mods = "CMD",
    key = "t",
    action = action.Nop,
  },
  {
    mods = "CTRL|SHIFT",
    key = "t",
    action = action.SpawnTab("CurrentPaneDomain"),
  },
  {
    mods = "CTRL",
    key = "w",
    action = action.CloseCurrentTab({
      confirm = true,
    }),
  },
  {
    mods = "CTRL",
    key = "LeftArrow",
    action = action.ActivateTabRelative(-1),
  },
  {
    mods = "CTRL",
    key = "RightArrow",
    action = action.ActivateTabRelative(1),
  },
  {
    mods = "CTRL|SHIFT",
    key = "LeftArrow",
    action = action.MoveTabRelative(-1),
  },
  {
    mods = "CTRL|SHIFT",
    key = "RightArrow",
    action = action.MoveTabRelative(1),
  },
  {
    mods = "CTRL|OPT",
    key = "\\",
    action = action.SplitHorizontal({
      cwd = wezterm.home_dir,
    }),
  },
  {
    mods = "CTRL|OPT|SHIFT",
    key = "|",
    action = action.SplitHorizontal({
      domain = "CurrentPaneDomain",
    }),
  },
  {
    mods = "CTRL|OPT",
    key = "-",
    action = action.SplitVertical({
      cwd = wezterm.home_dir,
    }),
  },
  {
    mods = "CTRL|OPT|SHIFT",
    key = "_",
    action = action.SplitVertical({
      domain = "CurrentPaneDomain",
    }),
  },
  {
    mods = "CTRL|OPT",
    key = "LeftArrow",
    action = action.ActivatePaneDirection("Left"),
  },
  {
    mods = "CTRL|OPT",
    key = "RightArrow",
    action = action.ActivatePaneDirection("Right"),
  },
  {
    mods = "CTRL|OPT",
    key = "UpArrow",
    action = action.ActivatePaneDirection("Up"),
  },
  {
    mods = "CTRL|OPT",
    key = "DownArrow",
    action = action.ActivatePaneDirection("Down"),
  },
  {
    mods = "CMD",
    key = "w",
    action = action.Nop,
  },
  {
    mods = "CTRL|OPT",
    key = "w",
    action = action.CloseCurrentPane({
      confirm = true,
    }),
  },
  {
    key = "UpArrow",
    mods = "OPT",
    action = action.ScrollByPage(-0.15),
  },
  {
    key = "DownArrow",
    mods = "OPT",
    action = action.ScrollByPage(0.15),
  },
  {
    key = "Enter",
    mods = "SHIFT",
    action = wezterm.action({
      SendString = "\x1b\r",
    }),
  },
}

config.mouse_bindings = {
  {
    event = {
      Up = {
        streak = 1,
        button = "Left",
      },
    },
    action = action.Nop,
  },
  {
    event = {
      Up = {
        streak = 1,
        button = "Left",
      },
    },
    mods = "CMD",
    action = action.OpenLinkAtMouseCursor,
  },
}

local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
bar.apply_to_config(config, {
  position = "top",
  max_width = 32,
  padding = {
    left = 1,
    right = 1,
  },
  separator = {
    space = 1,
    left_icon = nerdfonts.fa_long_arrow_right,
    right_icon = nerdfonts.fa_long_arrow_left,
    field_icon = nerdfonts.indent_line,
  },
  colors = {
    tab_bar = {
      background = "#FFFFFF",
    },
  },
  modules = {
    tabs = {
      active_tab_fg = 4,
      inactive_tab_fg = 6,
    },
    workspace = {
      enabled = false,
      icon = nerdfonts.cod_window,
      color = 8,
    },
    leader = {
      enabled = true,
      icon = nerdfonts.oct_rocket,
      color = 2,
    },
    pane = {
      enabled = true,
      icon = nerdfonts.cod_multiple_windows,
      color = 7,
    },
    username = {
      enabled = true,
      icon = nerdfonts.fa_user,
      color = 6,
    },
    hostname = {
      enabled = false,
      icon = nerdfonts.cod_server,
      color = 8,
    },
    clock = {
      enabled = true,
      icon = nerdfonts.md_calendar_clock,
      color = 5,
    },
    cwd = {
      enabled = false,
      icon = nerdfonts.oct_file_directory,
      color = 7,
    },
    spotify = {
      enabled = false,
      icon = nerdfonts.fa_spotify,
      color = 3,
      max_width = 64,
      throttle = 15,
    },
  },
})

-- local quick_domains = wezterm.plugin.require("https://github.com/DavidRR-F/quick_domains.wezterm")
-- quick_domains.apply_to_config(config)

-- Must be placed at the end to override colors
config.colors = tableMerge(config.colors, {
  split = "#54565d",
  tab_bar = {
    background = "#2d313b",
    active_tab = {
      bg_color = "#131419",
    },
    inactive_tab = {
      bg_color = "#2d313b",
    },
  },
  background = "#131419",
})

-- wezterm.on('open-uri', function(window, pane, uri)
--     -- Define patterns for known URL schemes
--     local url_schemes = {'^https?://', -- Matches http:// and https://
--     '^mailto:', -- Matches mailto:
--     '^ftp://', -- Matches ftp://
--     '^file://' -- Matches file:// but you might want to process these too
--     -- Add any other schemes you want to exclude
--     }

--     -- Check if the URI matches any known URL schemes
--     for _, scheme in ipairs(url_schemes) do
--         if uri:find(scheme) then
--             -- If it matches a known URL scheme, exit, allowing the default behavior
--             return
--         end
--     end

--     -- No known URL scheme matched, treat it as a file path
--     -- Spawn a new process to open the file in VS Code
--     window:perform_action(wezterm.action.SpawnCommandInNewWindow {
--         args = {'code', uri}
--     }, pane)

--     -- Prevent the default action from being triggered
--     return false
-- end)

-- wezterm.on('open-uri', function(window, pane, uri)
--     -- Pattern matching for Unix-like absolute file paths
--     local unix_path_start = uri:find '^/'

--     -- Pattern matching for Windows absolute paths e.g., "C:/path/to/file"
--     local windows_drive_letter = uri:find '^%a:\\'

--     -- Check if the URI looks like a Unix or Windows file path
--     if unix_path_start or windows_drive_letter then
--         -- Spawn a new process to open the file in VS Code
--         window:perform_action(wezterm.action.SpawnCommandInNewWindow {
--             args = {'code', uri}
--         }, pane)

--         -- Prevent the default action from being triggered
--         return false
--     end

--     -- Otherwise, allow other handlers to process the URI or fall back to default
-- end)

-- config.hyperlink_rules = wezterm.default_hyperlink_rules()

-- table.insert(config.hyperlink_rules, {
--     regex = '/[^\\s]+',
--     format = 'file://$0'
-- })

-- wezterm.on('open-uri', function(window, pane, uri)
--     local start, match_end

--     -- Check if the uri is a mailto link
--     start, match_end = uri:find('mailto:')
--     if start == 1 then
--         local recipient = uri:sub(match_end + 1)
--         window:perform_action(wezterm.action.SpawnCommandInNewWindow {
--             args = {'mutt', recipient}
--         }, pane)
--         -- prevent the default action from opening in a browser
--         return false
--     end

--     -- Check if the uri is a file path
--     start, match_end = uri:find('file://')
--     if start == 1 then
--         local path = uri:sub(match_end + 1)

--         if not path:match('^/') then
--             -- Path is not absolute, prepend the current working directory
--             local cwd = pane:get_current_working_dir()
--             local cwd_uri = wezterm.url.parse(cwd)
--             if cwd_uri then
--                 path = cwd_uri.file_path .. '/' .. path
--                 window:perform_action(wezterm.action.SpawnCommandInNewWindow {
--                   args = {'/usr/local/bin/zed', path}
--               }, pane)
--             end
--         end

--         -- Open the file in Visual Studio Code
--         window:perform_action(wezterm.action.SpawnCommandInNewWindow {
--             args = {'/usr/local/bin/code', path}
--         }, pane)

--         -- prevent the default action
--         return false
--     end

--     -- If no custom action is taken, allow the default action
-- end)

return config
