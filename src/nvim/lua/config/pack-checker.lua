-- プラグインの更新があるかを1日1回バックグラウンドで確かめ、あれば通知する
-- 要らなくなったら init.lua の require('config.pack-checker') の行を消すだけで外せる
-- :PackCheck で、間隔に関係なく今すぐ確かめる

local interval = 24 * 60 * 60
-- 最後に確かめた時刻は、このファイルの更新時刻で持つ
local stamp = vim.fs.joinpath(vim.fn.stdpath('state'), 'pack-checker')

local function due()
  local stat = vim.uv.fs_stat(stamp)
  return not stat or os.time() - stat.mtime.sec >= interval
end

local function touch()
  local file = io.open(stamp, 'w')
  if file then file:close() end
end

-- 各プラグインのリモートの最新のコミットを git ls-remote で取り、入っている版と比べる
local function check(opts)
  opts = opts or {}
  if not opts.force and not due() then return end
  touch()

  local plugins = vim.pack.get(nil, { info = false })
  local pending, outdated = #plugins, {}
  local function done()
    pending = pending - 1
    if pending > 0 then return end
    vim.schedule(function()
      if #outdated > 0 then
        table.sort(outdated)
        vim.notify('プラグインの更新があります: ' .. table.concat(outdated, ', ') .. '（:PackUpdate）')
      elseif opts.force then
        vim.notify('プラグインはすべて最新です')
      end
    end)
  end

  for _, plugin in ipairs(plugins) do
    -- version を書いていなければ既定のブランチ（HEAD）と比べる。ブランチ名を書いたらそのブランチと比べる
    local ref = type(plugin.spec.version) == 'string' and plugin.spec.version or 'HEAD'
    vim.system({ 'git', 'ls-remote', plugin.spec.src, ref }, { text = true }, function(res)
      local sha = res.code == 0 and res.stdout:match('^(%x+)') or nil
      if sha and sha ~= plugin.rev then table.insert(outdated, plugin.spec.name) end
      done()
    end)
  end
end

vim.api.nvim_create_user_command('PackCheck', function() check({ force = true }) end, { desc = 'プラグインの更新があるか今すぐ確かめる' })

-- 起動が終わってから確かめる（起動を遅くしない）
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function() vim.defer_fn(check, 1000) end,
})
