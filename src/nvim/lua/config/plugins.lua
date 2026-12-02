-- プラグイン。nvim 本体の vim.pack で入れる
-- 入っている版は nvim-pack-lock.json（このディレクトリ。リポジトリで管理する）に記録される
-- 更新は :lua vim.pack.update()。確認画面で :write すると反映される
local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  gh('cocopon/iceberg.vim'),
  gh('nvim-lualine/lualine.nvim'),
  gh('lewis6991/gitsigns.nvim'),
  -- LSP の各サーバーの設定集（vim.lsp.enable が読む lsp/*.lua）
  gh('neovim/nvim-lspconfig'),
})

vim.cmd.colorscheme('iceberg')

-- ステータスライン
require('lualine').setup({
  options = {
    theme = 'iceberg_dark',
    -- フォントにアイコンがない環境でも崩れないよう、区切りは記号を使わない
    icons_enabled = false,
    section_separators = '',
    component_separators = '|',
  },
})

-- 行番号の横に git の差分を出す
require('gitsigns').setup()
