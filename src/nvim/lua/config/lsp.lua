-- LSPと補完。サーバーの設定はnvim-lspconfigのものを使い、ここでは有効にするものだけを決める
-- サーバー本体はmise（src/mise/config.toml）とbrewで入れる
--   ts_ls: typescript-language-server（miseのnpm）
--   biome: biome（brew。biome.jsonがあるプロジェクトだけで動く）
vim.lsp.enable({ 'ts_ls', 'biome' })

-- 補完のメニューは1件でも出し、勝手に選ばない
vim.o.completeopt = 'menuone,noselect,popup'

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    -- 入力に合わせて補完を出す（nvim本体の補完。<C-y> で確定）
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

    -- Biomeが付いたバッファは、保存するときにBiomeで整形する（Zedと同じ）
    if client.name == 'biome' then
      vim.api.nvim_create_autocmd('BufWritePre', {
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = ev.buf, name = 'biome' })
        end,
      })
    end
  end,
})
