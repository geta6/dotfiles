# dotfiles

## 構成

| パス                   | 内容                                                                                                                                                                                                     |
| ---------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `bin/setup`            | マシンの初回セットアップ（miseを入れて`mise bootstrap`を呼ぶまで）                                                                                                                                       |
| `mise.toml`            | `mise bootstrap`の宣言（Homebrew・cask・AppStore、`[dotfiles]`、DockとFinderの設定、宣言で書けない手順の`bootstrap`タスク）。以前のdotfilesが置いていたファイルも、ここで`mode = "absent"`と宣言して消す |
| `src/mise/config.toml` | グローバルなツール（node lts、pnpm、ts_ls）。`~/.config/mise/config.toml`にリンクする                                                                                                                    |
| `src/zsh/`             | zshの設定。`zshrc`が`~/.zshrc`、ディレクトリが`~/.config/zsh`になり、`*.zsh`を番号順に読む。プラグインはantidoteで`plugins.txt`から読む                                                                  |
| `src/git/`             | gitの設定と、どのリポジトリでも無視するファイル。`~/.config/git/`にリンクする                                                                                                                            |
| `src/nvim/`            | nvimの設定。プラグインはnvim本体のvim.packで入れ、版を`nvim-pack-lock.json`に記録する                                                                                                                    |
| `src/zed/`、`src/gh/`  | Zedとghの設定。リポジトリに書いたキーだけを手元の設定ファイルに書き込む（merge）                                                                                                                         |
| `src/htop/`            | htopの設定。htopが終了時に書き直すので、リンクではなくコピーする                                                                                                                                         |
| `src/`のほか           | herdr、ripgrep、sshなどの設定。それぞれの置き場所にリンクする                                                                                                                                            |
| `lib/`                 | Terminal.appのIcebergプロファイル、dockerの設定                                                                                                                                                          |
| `.luarc.json`          | Zedなどでnvimの設定を開いたときのlua-language-serverの設定                                                                                                                                               |

## 新しいマシンで

先にiCloudとApp Storeにサインインしておく（iCloudは非公開の設定の同期、App Storeはmasでのインストールに使う）。

```console
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/geta6/dotfiles/main/bin/setup)"
```

リポジトリが非公開のうちはraw URLを認証なしで取れないので、`gh auth login`で認証してcloneしてから`./bin/setup`を実行する。

`bin/setup`はmiseが入るまでの手順（Homebrew、mise、clone、`mise trust`、非公開の設定のリンク）だけを受け持ち、`mise bootstrap --dry-run`で変わる内容を見せてから適用する。何度実行しても同じ結果になる。パッケージや設定の中身は`mise.toml`だけに書く。

## 非公開の設定

このリポジトリは公開できる状態に保ち、公開しない設定はリポジトリの外に置く。置き場所はiCloud Driveの`Mise/`で、リポジトリの`mise.local.toml`（gitの管理外）をそこの`mise.local.toml`へのシンボリックリンクにする。

```console
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/Mise/mise.local.toml mise.local.toml
mise trust mise.local.toml
```

| iCloudのMise      | リンク先                                                                          |
| ----------------- | --------------------------------------------------------------------------------- |
| `gitconfig.local` | `~/.config/git/config.local`（`src/git/config`がincludeする。なければ無視される） |
| `ssh/*.conf`      | `~/.ssh/config.d/*.conf`（`src/ssh/config`がIncludeする）。秘密鍵は置かない       |

リンクがなければ公開分だけが適用される。

## ふだんの更新

- 設定を変えたら`mise bootstrap`（設定ファイルだけなら`mise dot apply`）
- 状態の確認は`mise bootstrap status`、`mise dot status`
- `mise.toml`から消したパッケージやmacOSの設定は、miseが元に戻さないので手で消す
- Zedとghの設定を変えるときは、リポジトリのファイルを直す。リポジトリにあるキーを画面で変えても、次の適用でリポジトリの値に戻る
- htopの設定を画面で変えたら、変えた項目を`src/htop/htoprc`に写す
- nvimのプラグインは`:PackUpdate`で更新し、`nvim-pack-lock.json`の差分をコミットする。更新があれば1日1回通知される（`:PackCheck`で今すぐ確かめる）
