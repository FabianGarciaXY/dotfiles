
-- Set 'space' as default leader key
vim.g.mapleader = ' '

-- Visual block
vim.keymap.set('n', 'q', '<c-v>', { noremap = true, silent = true })

-- Clear selection
vim.keymap.set('n', '<esc>', ':noh<cr>', { noremap = true, silent = true })

-- Zoxide
vim.keymap.set('n', '<C-z>', ':Zi<CR>', { noremap = true, silent = true })

-- Move whole block paragraph Shift + J | K
vim.keymap.set( 'v' , 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set( 'v' , 'K', ":m '<-2<CR>gv=gv")

-- Tab size change key mappings
vim.keymap.set('n', '<C-Up>', '<C-w>-', { noremap = true })     -- Maximize bottom tab
vim.keymap.set('n', '<C-Down>', '<C-w>+', { noremap = true })   -- Minimize bottom tab
vim.keymap.set('n', '<C-Left>', '<C-w><', { noremap = true })   -- Maximize left tab
vim.keymap.set('n', '<C-Right>', '<C-w>>', { noremap = true })  -- Minimize left tab

-- Clipboard
vim.keymap.set({ 'n', 'x' }, '<C-S-C>', '"+y', { desc = 'Copy system clipboard' })
vim.keymap.set({ 'n', 'x' }, '<C-S-V>', '"+p', { desc = 'Paste system clipboard' })

-- update and save
vim.keymap.set({ 'n' }, '<C-S-a>', ':update<CR>', { desc = 'Update buffer in normal mode' })
vim.keymap.set({ 'i' }, '<C-S-a>', '<Esc>:update<CR>', { desc = 'Update buffer in normal mode' })
vim.keymap.set({ 'n' }, '<C-a>', ':update<CR>', { desc = 'Update buffer in normal mode' })
vim.keymap.set({ 'i' }, '<C-a>', '<Esc>:update<CR>', { desc = 'Update buffer in normal mode' })

-- Fern explorer
vim.keymap.set('n', '<C-q>', ':Fern . -drawer -keep -toggle<CR>', { noremap = true, silent = true, desc = 'New explorer and toggle' })
vim.keymap.set('n', '<C-r>', ':Fern . -drawer -keep -reveal=%<CR>', { noremap = true, silent = true, desc = 'Find buffer' })
vim.keymap.set('n', '<C-t>', ':Fern . -reveal=% -drawer -keep -toggle<CR>', { noremap = true, silent = true, desc = 'Toggle and find buffer' })
vim.keymap.set('n', '<C-S-t>', ':Fern . -reveal=% -drawer -keep -toggle<CR>', { noremap = true, silent = true, desc = 'Toggle and find buffer' })

-- Fuzzy finder lua
local fzf_lua = require('config.utils').get_package('fzf-lua')

if fzf_lua then
	vim.keymap.set('n', '<C-f>', fzf_lua.files, { desc = 'FzfLua: Find files' })
	vim.keymap.set('n', '<C-g>', fzf_lua.live_grep, { desc = 'FzfLua: Live grep' })
	vim.keymap.set('n', '<leader>g', fzf_lua.live_grep, { desc = 'FzfLua: Live grep' })
	-- vim.keymap.set('n', '<C-h>', fzf_lua.help_tags, { desc = 'FzfLua: Find help tags' })
	-- vim.keymap.set('n', '<C-b>', fzf_lua.buffers, { desc = 'FzfLua: Find buffers' })
end

local outline = require('config.utils').get_package('outline')

if outline then
	vim.keymap.set('n', '<leader>o', '<cmd>Outline<CR>', { desc = 'Toggle Outline' })
end

-- Harpoon REQUIRED
local harpoon = require("harpoon")
harpoon:setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end)
vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end)

-- Move between paragraphs
vim.keymap.set('n', '<S-K>', '{', { noremap = true, silent = true })
vim.keymap.set('n', 'J', '}', { noremap = true, silent = true })
vim.keymap.set({ 'n', 'v', 'o' }, 'J', '}', { noremap = true, silent = true })
vim.keymap.set({ 'n', 'v', 'o' }, 'K', '{', { noremap = true, silent = true })
