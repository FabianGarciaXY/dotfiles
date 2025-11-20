local post_setup = require('config.post_setup')


-- Neovide only settings
if vim.g.neovide then
  vim.g.neovide_padding_top = 24
  vim.g.neovide_padding_bottom = 2
  vim.g.neovide_padding_right = 14
  vim.g.neovide_padding_left = 14
	vim.g.neovide_remember_window_size = true

	-- Shadow and borders
	vim.g.neovide_floating_shadow = true
	vim.g.neovide_floating_z_height = 10
	vim.g.neovide_light_angle_degrees = 45
	vim.g.neovide_light_radius = 5
	vim.g.neovide_floating_corner_radius = 0.8
	vim.g.neovide_show_border = false

	-- Cursor
	vim.g.neovide_cursor_vfx_mode = 'railgun'
	vim.g.neovide_cursor_vfx_opacity = 140.0
	vim.g.neovide_cursor_vfx_particle_lifetime = 1.4
	vim.g.neovide_cursor_vfx_particle_speed = 40.0
	vim.g.neovide_cursor_vfx_particle_phase = 1.5
	vim.g.neovide_cursor_vfx_particle_curl = 1.2

	vim.g.transparency = 0.1
	vim.g.neovide_normal_opacity = 0.98
	vim.g.neovide_background_color = '#420A25' -- '#0f1117'
	vim.g.neovide_window_blurred = true

  vim.cmd('hi EndOfBuffer guifg=bg')		-- Hide '~' by default
  vim.cmd([[colorscheme kanagawa]])
  vim.cmd([[set cursorline cursorcolumn]])
else
  print("INFO: Not using neovide :0 uwu")
  vim.opt.guifont = 'FiraCode Nerd Font Mono:h10'

  require('smear_cursor').enabled = true
  require('smear_cursor').setup({
    smear_insert_mode = true,
    legacy_computing_symbols_support = true,
    smear_between_neighbor_lines = true,
    smear_between_buffers = true,
    stiffness = 0.8,
    trailing_stiffness = 0.3,      -- 0.3      [0, 1]
    distance_stop_animating = 0.8, -- 0.1      > 0
    never_draw_over_target = false,
    cursor_color = "#fbd5b7",
  })
  require('neoscroll').setup({
    mappings = {                 -- Keys to be mapped to their corresponding default scrolling animation
      '<C-u>', '<C-d>',
      -- '<C-b>', '<C-f>',
      '<C-y>', '<C-e>',
      'zt', 'zz', 'zb',
    },
    hide_cursor = true,          -- Hide cursor while scrolling
    stop_eof = true,             -- Stop at <EOF> when scrolling downwards
    respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
    cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
    duration_multiplier = 0.5,   -- Global duration multiplier
    easing = 'quadratic',           -- Default easing function
    pre_hook = nil,              -- Function to run before the scrolling animation starts
    post_hook = nil,             -- Function to run after the scrolling animation ends
    performance_mode = false,    -- Disable "Performance Mode" on all buffers.
    ignored_events = {           -- Events ignored while scrolling
      'WinScrolled', 'CursorMoved'
    },
  })

  -- Set colorscheme
  post_setup.on_load()
  post_setup.set_term_bg_color()

end

