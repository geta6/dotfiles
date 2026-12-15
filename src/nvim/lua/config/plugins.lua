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
-- 色はIcebergのダークとライトで持ち、'background'に合わせて選ぶ
-- 'background'は端末の明暗からnvimが決め、変わるとicebergも読み直される。そのときlualineも作り直す
local palettes = {
  dark = {
    bg = '#1e2132', fg = '#c6c8d1', gray = '#6b7089',
    green = '#b4be82', blue = '#84a0c6', purple = '#a093c7', orange = '#e2a478', red = '#e27878',
  },
  light = {
    bg = '#dcdfe7', fg = '#33374c', gray = '#8389a3',
    green = '#668e3d', blue = '#2d539e', purple = '#7759b4', orange = '#c57339', red = '#cc517a',
  },
}

local function setup_lualine()
  local c = palettes[vim.o.background] or palettes.dark
  local function mode(color)
    local plain = { fg = c.gray, bg = c.bg }
    return { a = { fg = c.bg, bg = color, gui = 'bold' }, b = plain, c = plain, x = plain, y = plain, z = plain }
  end
  require('lualine').setup({
    options = {
      theme = {
        normal = mode(c.green),
        insert = mode(c.blue),
        visual = mode(c.purple),
        replace = mode(c.orange),
        command = mode(c.red),
        inactive = mode(c.gray),
      },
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
end

setup_lualine()
vim.api.nvim_create_autocmd('OptionSet', {
  pattern = 'background',
  callback = setup_lualine,
  desc = '明暗が変わったらステータスラインの色を作り直す',
})

-- 行番号の横にgitの差分を出す
require('gitsigns').setup()

-- 覚えやすい名前のコマンド
-- :PackUpdateプラグインを更新する（確認画面で:writeすると反映、:quitで取りやめ）
-- :PackStatus通信せずに、入っているプラグインと版を確かめる
vim.api.nvim_create_user_command('PackUpdate', function() vim.pack.update() end, { desc = 'プラグインを更新する' })
vim.api.nvim_create_user_command('PackStatus', function() vim.pack.update(nil, { offline = true }) end, { desc = '入っているプラグインと版を確かめる' })
