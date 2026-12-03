-- プラグイン。nvim本体のvim.packで入れる
-- 入っている版はnvim-pack-lock.json（このディレクトリ。リポジトリで管理する）に記録される
-- 更新は:PackUpdate（下で定義）。確認画面で:writeすると反映される
local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  gh('cocopon/iceberg.vim'),
  gh('nvim-lualine/lualine.nvim'),
  gh('lewis6991/gitsigns.nvim'),
  -- LSPの各サーバーの設定集（vim.lsp.enableが読むlsp/*.lua）
  gh('neovim/nvim-lspconfig'),
})

vim.cmd.colorscheme('iceberg')

-- ステータスライン
-- tmuxのバーと色の役割をそろえる。ただしtmuxより軽く、帯にするのは左端のモードだけで、ほかは文字の色だけにする
local c = {
  bg = '#1e2132', fg = '#c6c8d1', gray = '#6b7089',
  green = '#b4be82', blue = '#84a0c6', purple = '#a093c7', orange = '#e2a478', red = '#e27878',
}
local function mode(color)
  local plain = { fg = c.gray, bg = c.bg }
  return { a = { fg = c.bg, bg = color, gui = 'bold' }, b = plain, c = plain, x = plain, y = plain, z = plain }
end
local theme = {
  normal = mode(c.green),
  insert = mode(c.blue),
  visual = mode(c.purple),
  replace = mode(c.orange),
  command = mode(c.red),
  inactive = mode(c.gray),
}

require('lualine').setup({
  options = {
    theme = theme,
    -- フォントにアイコンがない環境でも崩れないよう、区切りは記号を使わない
    icons_enabled = false,
    section_separators = '',
    component_separators = '|',
  },
  sections = {
    -- パスは場所を示すものなので青
    lualine_c = { { 'filename', path = 1, color = { fg = c.blue } } },
  },
})

-- 行番号の横にgitの差分を出す
require('gitsigns').setup()

-- 覚えやすい名前のコマンド
-- :PackUpdateプラグインを更新する（確認画面で:writeすると反映、:quitで取りやめ）
-- :PackStatus通信せずに、入っているプラグインと版を確かめる
vim.api.nvim_create_user_command('PackUpdate', function() vim.pack.update() end, { desc = 'プラグインを更新する' })
vim.api.nvim_create_user_command('PackStatus', function() vim.pack.update(nil, { offline = true }) end, { desc = '入っているプラグインと版を確かめる' })
