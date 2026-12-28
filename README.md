# dotfiles

`bin/setup`はmiseが入るまでの手順だけ担当。
パッケージリストや設定は`mise.toml`だけに記載、分散させない。

## 導入

先にiCloud（非公開設定の同期）とAppStore（masでのインストール）にサインインしとく。
終わったら下記コマンドを実行。

```console
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/geta6/dotfiles/main/bin/setup)"
```

非公開設定はiCloudのフォルダに設置しておいて、先に「常にダウンロード」に設定しておく。
もしファイルがなくても、止まらずある分だけ適用される。

## GitHubトークン

GitHub APIは認証がないとIPごと60回/hのレートリミットがある。
ZedのLangServerやHomebrewが動かなくなることがあるので、マシンごとにトークンを生成してキーチェーンに設置。

1. GitHubの [Settings → Developer settings → Fine-grained tokens](https://github.com/settings/personal-access-tokens) で新しいトークンを作る

- 名前はマシンの名前にする（手放すときにそのマシンの分だけ消す）
- Repository accessは「Public repositories」、Permissionsは何も足さない

2. 作ったトークンをキーチェーンに入れる

- -w`を最後に置くと入力を求められ、シェルの履歴に残らない）

```console
security add-generic-password -U -a "$USER" -s github-public-token -w
```

## ふだんの更新作業

- 設定を変えたら`mise bootstrap`する
  - 設定ファイルだけなら`mise dot apply`）
  - 状態の確認は`mise bootstrap status`、`mise dot status`
- 消したパッケージやmacOSの設定は手で消す
  - 宣言にないのに残っているものは`mise run extras`で分かる（報告だけ、`mise bootstrap`の最後にも出る）
  - 残すと決めたものは`lib/extras-ignore`に書く
  - `~/.config`とホーム直下は初回の状態から増えたものだけ出る（`mise run extras --accept`で記録し直す）
  - macOSの設定は対象外
- Zedとghの設定を変えるときはリポジトリのファイルを直す
  - アプリ設定はmiseで上書きされる、アプリにしかない設定はそのまま残る
- htopの設定を画面で変えたら、`src/htop/htoprc`に写す
- nvimのプラグインは`:PackUpdate`で更新し、`nvim-pack-lock.json`の差分をコミットする
  - 更新があれば1日1回通知される（`:PackCheck`で今すぐ確かめる）
