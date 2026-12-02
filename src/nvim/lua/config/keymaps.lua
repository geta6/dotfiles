-- キーマップ

-- ; でコマンドラインに入る
vim.keymap.set('n', ';', ':')
-- Escを2回で検索のハイライトを消す
vim.keymap.set('n', '<Esc><Esc>', '<Cmd>nohlsearch<CR>', { silent = true })
