local wezterm = require('wezterm')
local config = wezterm.config_builder()

wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
  return string.format(' %d ', tab.tab_index + 1)
end)

-- Font settings
config.font = wezterm.font('Dank Mono', { weight = 'Bold' })
config.font_size = 14
config.freetype_load_flags = 'NO_HINTING'
config.line_height = 1

-- Colours
config.color_scheme = "Catppuccin Mocha"

-- Appearance
config.window_decorations = "TITLE | RESIZE"
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.window_close_confirmation = 'AlwaysPrompt'
config.skip_close_confirmation_for_processes_named = {}
-- Tab bar colours (Catppuccin Mocha)
config.colors = {
  split = '#45475a',
  tab_bar = {
    background = '#1e1e2e',
    active_tab = {
      bg_color = '#313244',
      fg_color = '#cdd6f4',
    },
    inactive_tab = {
      bg_color = '#1e1e2e',
      fg_color = '#6c7086',
    },
    inactive_tab_hover = {
      bg_color = '#45475a',
      fg_color = '#cdd6f4',
    },
    new_tab = {
      bg_color = '#1e1e2e',
      fg_color = '#6c7086',
    },
    new_tab_hover = {
      bg_color = '#45475a',
      fg_color = '#cdd6f4',
    },
  },
}

-- 1px line below the tab bar, matching the pane separator colour
config.window_frame = {
  border_top_height = '1px',
  border_top_color = '#45475a',
}

-- Leader key: Ctrl+A (like tmux)
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

-- Keybindings
config.keys = {
  -- Pass Ctrl+A through to the shell (press twice, like tmux send-prefix)
  { key = 'a', mods = 'LEADER|CTRL', action = wezterm.action.SendKey { key = 'a', mods = 'CTRL' } },

  -- Word navigation (shell readline: Alt-b / Alt-f)
  { key = 'LeftArrow',  mods = 'OPT', action = wezterm.action.SendString '\x1bb' },
  { key = 'RightArrow', mods = 'OPT', action = wezterm.action.SendString '\x1bf' },

  -- Pane splits
  { key = '|', mods = 'LEADER', action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-', mods = 'LEADER', action = wezterm.action.SplitVertical   { domain = 'CurrentPaneDomain' } },

  -- Pane navigation (LEADER + Arrow)
  { key = 'LeftArrow',  mods = 'LEADER', action = wezterm.action.ActivatePaneDirection 'Left'  },
  { key = 'RightArrow', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection 'Right' },
  { key = 'UpArrow',    mods = 'LEADER', action = wezterm.action.ActivatePaneDirection 'Up'    },
  { key = 'DownArrow',  mods = 'LEADER', action = wezterm.action.ActivatePaneDirection 'Down'  },

  -- Pane select overlay (LEADER + q, like tmux prefix+q)
  { key = 'q', mods = 'LEADER', action = wezterm.action.PaneSelect { mode = 'Activate' } },

  -- Zoom pane (LEADER + z, like tmux)
  { key = 'z', mods = 'LEADER', action = wezterm.action.TogglePaneZoomState },

  -- New tab (LEADER + c, like tmux)
  { key = 'c', mods = 'LEADER', action = wezterm.action.SpawnTab 'CurrentPaneDomain' },

  -- Tab navigator overlay (LEADER + w, like tmux prefix+w)
  { key = 'w', mods = 'LEADER', action = wezterm.action.ShowTabNavigator },

  -- Close tab with confirmation (LEADER+& like tmux; CMD+W for both single and multi-tab)
  { key = '&', mods = 'LEADER', action = wezterm.action.CloseCurrentTab { confirm = true } },
  { key = 'w', mods = 'CMD',    action = wezterm.action.CloseCurrentTab { confirm = true } },
}

-- Miscellaneous
config.prefer_egl = true
config.max_fps = 120

return config
