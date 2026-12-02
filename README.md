# dotfiles

## 構成

| パス                   | 内容                                                                                                                                                                                                               |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `bin/setup`            | マシンの初回セットアップ（mise を入れて `mise bootstrap` を呼ぶまで）                                                                                                                                              |
| `mise.toml`            | `mise bootstrap` の宣言（Homebrew・cask・AppStore、`[dotfiles]`、Dock と Finder の設定、宣言で書けない手順の `bootstrap` タスク）。以前の dotfiles が置いていたファイルも、ここで `mode = "absent"` と宣言して消す |
| `src/mise/config.toml` | グローバルなツール（node lts、pnpm、ts_ls）。`~/.config/mise/config.toml` にリンクする                                                                                                                             |
| `src/zsh/`             | zsh の設定。`zshrc` が `~/.zshrc`、ディレクトリが `~/.config/zsh` になり、`*.zsh` を番号順に読む。プラグインは antidote で `plugins.txt` から読む                                                                  |
| `src/git/`             | git の設定と、どのリポジトリでも無視するファイル。`~/.config/git/` にリンクする                                                                                                                                    |
| `src/nvim/`            | nvim の設定。プラグインは nvim 本体の vim.pack で入れ、版を `nvim-pack-lock.json` に記録する                                                                                                                       |
| `src/zed/`、`src/gh/`  | Zed と gh の設定。リポジトリに書いたキーだけを手元の設定ファイルに書き込む（merge）                                                                                                                                |
| `src/htop/`            | htop の設定。htop が終了時に書き直すので、リンクではなくコピーする                                                                                                                                                 |
| `src/` のほか          | herdr、ripgrep、ssh などの設定。それぞれの置き場所にリンクする                                                                                                                                                     |
| `lib/`                 | Terminal.app の Iceberg プロファイル、docker の設定                                                                                                                                                                |
| `.luarc.json`          | Zed などで nvim の設定を開いたときの lua-language-server の設定                                                                                                                                                    |

## 新しいマシンで

先に iCloud と App Store にサインインしておく（iCloud は非公開の設定の同期、App Store は mas でのインストールに使う）。

```console
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/geta6/dotfiles/main/bin/setup)"
```

リポジトリが非公開のうちは raw URL を認証なしで取れないので、`gh auth login` で認証して clone してから `./bin/setup` を実行する。

`bin/setup` は mise が入るまでの手順（Homebrew、mise、clone、`mise trust`、非公開の設定のリンク）だけを受け持ち、`mise bootstrap --dry-run` で変わる内容を見せてから適用する。何度実行しても同じ結果になる。パッケージや設定の中身は `mise.toml` だけに書く。

## 非公開の設定

このリポジトリは公開できる状態に保ち、公開しない設定はリポジトリの外に置く。置き場所は iCloud Drive の `Mise/` で、リポジトリの `mise.local.toml`（git の管理外）をそこの `mise.local.toml` へのシンボリックリンクにする。

```console
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/Mise/mise.local.toml mise.local.toml
mise trust mise.local.toml
```

| iCloud の Mise    | リンク先                                                                             |
| ----------------- | ------------------------------------------------------------------------------------ |
| `gitconfig.local` | `~/.config/git/config.local`（`src/git/config` が include する。なければ無視される） |
| `ssh/*.conf`      | `~/.ssh/config.d/*.conf`（`src/ssh/config` が Include する）。秘密鍵は置かない       |

リンクがなければ公開分だけが適用される。

## ふだんの更新

- 設定を変えたら `mise bootstrap`（設定ファイルだけなら `mise dot apply`）
- 状態の確認は `mise bootstrap status`、`mise dot status`
- `mise.toml` から消したパッケージや macOS の設定は、mise が元に戻さないので手で消す
- Zed と gh の設定を変えるときは、リポジトリのファイルを直す。リポジトリにあるキーを画面で変えても、次の適用でリポジトリの値に戻る
- htop の設定を画面で変えたら、変えた項目を `src/htop/htoprc` に写す
- nvim のプラグインは `:PackUpdate` で更新し、`nvim-pack-lock.json` の差分をコミットする。更新があれば1日1回通知される（`:PackCheck` で今すぐ確かめる）
