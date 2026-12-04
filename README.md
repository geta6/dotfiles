# dotfiles

`bin/setup`はmiseが入るまでの手順だけ担当する。
パッケージや設定の中身は`mise.toml`だけに書いて分散させない。

## 導入

先にiCloudとApp Storeにサインインしとく。
iCloudは非公開の設定の同期、App Storeはmasでのインストールに使う。

```console
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/geta6/dotfiles/main/bin/setup)"
```

公開しない設定はリポジトリの外に置く。
iCloudの同期フォルダに設置しておく、先に「常にダウンロード」に設定しておくこと。
もしファイルが存在しなくとも止まらず、ある分だけ適用される。

```console
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/Mise/mise.local.toml mise.local.toml
mise trust mise.local.toml
```

## GitHubトークン

GitHubのAPIは認証がないとIPごと60回/h、ZedやHomebrewがツールを落とせなくなることがある。
マシンごとにトークンをキーチェーンに置いておく。

1. GitHubの [Settings → Developer settings → Fine-grained tokens](https://github.com/settings/personal-access-tokens) で新しいトークンを作る
   - 名前はマシンの名前にする（手放すときにそのマシンの分だけ消せる）
   - Repository accessは「Public repositories」、Permissionsは何も足さない
2. 作ったトークンをキーチェーンに入れる（`-w`を最後に置くと入力を求められ、シェルの履歴に残らない）
   - `src/zsh/15-github.zsh`がシェル起動時に読み出す

```console
security add-generic-password -U -a "$USER" -s github-public-token -w
```

## ふだんの更新

- 設定を変えたら`mise bootstrap`する（設定ファイルだけなら`mise dot apply`）
- 状態の確認は`mise bootstrap status`、`mise dot status`
- `mise.toml`から消したパッケージやmacOSの設定は手で消す
- Zedとghの設定を変えるときはリポジトリのファイルを直す
  - アプリ側の設定を変えても次のmise適用で戻っちゃう
  - リポジトリから消したキーもアプリ側の設定に残る、アプリ側で消す必要がある
- htopの設定を画面で変えたら、`src/htop/htoprc`に写す
- nvimのプラグインは`:PackUpdate`で更新し、`nvim-pack-lock.json`の差分をコミットする
  - 更新があれば1日1回通知される（`:PackCheck`で今すぐ確かめる）
