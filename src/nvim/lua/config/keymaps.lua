-- キーマップ

-- ; でコマンドラインに入る
vim.keymap.set('n', ';', ':')
-- Esc を2回で検索のハイライトを消す
vim.keymap.set('n', '<Esc><Esc>', '<Cmd>nohlsearch<CR>', { silent = true })
