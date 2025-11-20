
-- Status line bar --
local lualine = require('config.utils').get_package('lualine')

-- stylua: ignore
local colors = {
  blue   = '#80a0ff',
  cyan   = '#79dac8',
  black  = '#080808',
  white  = '#c6c6c6',
  red    = '#f05060',
  violet = '#d183e8',
  grey   = '#303030',
  new    = '#c09fbf',
  yellow = '#e0df8F'
}

local bubbles_theme = {
  normal = {
    a = { fg = colors.black, bg = colors.new },
    b = { fg = colors.black, bg = colors.new },
    c = { fg = colors.black, },
  },
  inactive_sections = {
    a = { fg = colors.black, bg = colors.new, gui = 'bold'},
    b = { fg = colors.black, bg = "#16161D" },
    c = { fg = colors.black, bg = nil },
  },
  insert = {
      a = { fg = colors.black, bg = colors.red },
      b = { fg = colors.black, bg = colors.red },
  },
  visual = {
      a = { fg = colors.black, bg = colors.yellow },
      b = { fg = colors.black, bg = colors.yellow },
  },
  replace = {
      a = { fg = colors.black, bg = colors.red },
      b = { fg = colors.black, bg = colors.red },
  },
}


if lualine then
	lualine.setup {
	  options = {
		    disabled_filetypes = { 'packer', 'fern', 'undotree', 'diff' },
		    ignore_focus = {},
        theme = bubbles_theme,
	      component_separators = '',
	      section_separators = { left = '', right = '' },
	  },
	  sections = {
	    lualine_a = {{ 'mode', separator = { left = '' }, right_padding = 2 }},
	    lualine_b = { 'filesize', 'branch' },
      lualine_c = {
          '%=', { 'filename', 'file_status', path = 1 },
          --[[ add your center compoentnts here in place of this comment ]]
      },
	    lualine_x = {},
	    lualine_y = { 'filetype', 'progress' },
      lualine_z = {
          { 'location', separator = { right = '' }, left_padding = 2 },
      },
	  },
	  inactive_sections = {
	    lualine_a = { },
	    lualine_b = { },
      lualine_c = {
          '%=', { 'filename', 'file_status', path = 1 },
          --[[ add your center compoentnts here in place of this comment ]]
      },
	    lualine_x = {},
	    lualine_y = { },
      lualine_z = {
          { },
      },
	  },
    winbar = {
	    lualine_a = {},
	    lualine_b = {{ 'filename', separator = { left = '', right = ''}, right_padding = 2 }},
      lualine_c = {
          '%=', --[[ add your center compoentnts here in place of this comment ]]
      },
      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
    inactive_winbar = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = {
          '%=', --[[ add your center compoentnts here in place of this comment ]]
      },
      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
	  tabline = {},
	  extensions = {},
	}
end
