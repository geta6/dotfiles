-- nvimの設定（~/.config/nvimにリンクする）。主な編集はZedで、nvimはgit commitや小さな修正に使う
-- 既定値から変えるものだけを書く。読み込む順にoptions → keymaps → plugins → lsp
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

require('config.options')
require('config.keymaps')
require('config.plugins')
-- プラグインの更新の通知（外すときはこの行を消す）
require('config.pack-checker')
require('config.lsp')
