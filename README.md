# dotfiles

## 導入

先にiCloudとApp Storeにサインインしておく。
iCloudは非公開の設定の同期、App Storeはmasでのインストールに使う。

```console
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/geta6/dotfiles/main/bin/setup)"
```

`bin/setup`はmiseが入るまでの手順（Homebrew、mise、clone、`mise trust`、非公開の設定のリンク）だけを受け持つ。
`mise bootstrap --dry-run`で変わる内容を見せてから適用する。
冪等性を保つ。
パッケージや設定の中身は`mise.toml`だけに書く。

## 非公開設定

公開しない設定はリポジトリの外、iCloud Driveの`Mise/`に置く。

```console
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/Mise/mise.local.toml mise.local.toml
mise trust mise.local.toml
```

もしリンク先が存在しなければ公開分だけ適用される。

## GitHubトークン

GitHubのAPIは認証がないとIPアドレスごとに1時間60回まで、ZedやHomebrewがツールを落とせなくなることがある。
マシンごとに、公開リポジトリを読むだけのトークンをキーチェーンに置いておく。

1. GitHubの [Settings → Developer settings → Fine-grained tokens](https://github.com/settings/personal-access-tokens) で新しいトークンを作る
   - 名前はマシンの名前にする（手放すときにそのマシンの分だけ消せる）
   - Repository accessは「Public repositories」、Permissionsは何も足さない
2. 作ったトークンをキーチェーンに入れる（`-w`を最後に置くと入力を求められ、シェルの履歴に残らない）

```console
security add-generic-password -U -a "$USER" -s github-public-token -w
```

`src/zsh/15-github.zsh`がシェルの起動時に読み出し、`GITHUB_TOKEN`と`HOMEBREW_GITHUB_API_TOKEN`に入れる。
`-U`を付けているので、トークンを作り直したときも同じコマンドで上書きできる。

## ふだんの更新

- 設定を変えたら`mise bootstrap`する（設定ファイルだけなら`mise dot apply`）
- 状態の確認は`mise bootstrap status`、`mise dot status`
- `mise.toml`から消したパッケージやmacOSの設定は手で消す
- Zedとghの設定を変えるときはリポジトリのファイルを直す
  - リポジトリにあるキーを画面で変えても次のmise適用で戻っちゃう
  - リポジトリから消したキーは手元の設定ファイルに残るので、手元でも消す
- htopの設定を画面で変えたら、変えた項目を`src/htop/htoprc`に写す
- nvimのプラグインは`:PackUpdate`で更新し、`nvim-pack-lock.json`の差分をコミットする
  - 更新があれば1日1回通知される（`:PackCheck`で今すぐ確かめる）
