-- オプション（既定値と違うものだけ）

-- 表示
vim.o.number = true
vim.o.cursorline = true
vim.o.cursorcolumn = true
vim.o.wrap = false
vim.o.scrolloff = 5
vim.o.title = true
-- タブだけを見えるようにする（既定は行末の空白なども出す）
vim.o.list = true
vim.o.listchars = 'tab:> '
-- ○ や □ などの幅が曖昧な文字を全角として扱う
vim.o.ambiwidth = 'double'
-- 対応する括弧を 0.1 秒だけ光らせる
vim.o.showmatch = true
vim.o.matchtime = 1

-- 編集
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
-- 行末の1文字先までカーソルを動かせる
vim.o.virtualedit = 'onemore'
-- バッファを切り替えるときなどに自動で保存する
vim.o.autowrite = true
-- スワップファイルは作らず、undo の履歴はファイルに残す（場所は既定の stdpath('state')/undo）
vim.o.swapfile = false
vim.o.undofile = true

-- 検索
vim.o.ignorecase = true
vim.o.smartcase = true

-- コマンドラインの補完は、候補を一覧してから共通部分まで補う
vim.o.wildmode = 'list:longest'

-- リモートプラグインを使わないので、言語ごとの provider は読み込まない
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
