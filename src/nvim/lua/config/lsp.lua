-- LSP と補完。サーバーの設定は nvim-lspconfig のものを使い、ここでは有効にするものだけを決める
-- サーバー本体は mise（src/mise/config.toml）と brew で入れる
--   ts_ls: typescript-language-server（mise の npm）
--   biome: biome（brew。biome.json があるプロジェクトだけで動く）
vim.lsp.enable({ 'ts_ls', 'biome' })

-- 補完のメニューは1件でも出し、勝手に選ばない
vim.o.completeopt = 'menuone,noselect,popup'

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    -- 入力に合わせて補完を出す（nvim 本体の補完。<C-y> で確定）
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

    -- Biome が付いたバッファは、保存するときに Biome で整形する（Zed と同じ）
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
