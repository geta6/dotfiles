# dotfiles

macOS の環境構築と設定ファイル。パッケージ、設定ファイルのリンク、macOS の設定、ランタイムをリポジトリ直下の `mise.toml` に宣言し、`mise bootstrap` で適用する。

## 構成

| パス | 内容 |
|---|---|
| `bin/setup` | 新しいマシンの初回セットアップ（mise を入れて `mise bootstrap` を呼ぶまで） |
| `mise.toml` | `mise bootstrap` の宣言（Homebrew・cask・App Store、`[dotfiles]`、Dock と Finder の設定、宣言で書けない手順の `bootstrap` タスク） |
| `src/mise/config.toml` | グローバルなツール（node lts、pnpm、ts_ls）。`~/.config/mise/config.toml` にリンクする |
| `src/zsh/` | zsh の設定。`zshrc` が `~/.zshrc`、ディレクトリが `~/.config/zsh` になり、`*.zsh` を番号順に読む。プラグインは antidote で `plugins.txt` から読む |
| `src/` のほか | git、nvim、herdr、ssh などの設定 |
| `lib/` | Terminal.app の Iceberg プロファイル、docker の設定 |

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

| iCloud の Mise | リンク先 |
|---|---|
| `gitconfig.local` | `~/.config/git/config.local`（`src/git/config` が include する。なければ無視される） |
| `ssh/*.conf` | `~/.ssh/config.d/*.conf`（`src/ssh/config` が Include する）。秘密鍵は置かない |

リンクがなければ公開分だけが適用される。

## ふだんの更新

- 設定を変えたら `mise bootstrap`（設定ファイルだけなら `mise dot apply`）
- 状態の確認は `mise bootstrap status`、`mise dot status`
- `mise.toml` から消したパッケージや macOS の設定は、mise が元に戻さないので手で消す
