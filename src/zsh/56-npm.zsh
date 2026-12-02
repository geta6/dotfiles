# npm の設定。~/.npmrc は npm login がトークンを書き込む場所なので、リポジトリで管理する設定は環境変数で渡す
export npm_config_ignore_scripts=true  # パッケージの install スクリプトを実行しない
export npm_config_min_release_age=1    # 公開から1日たっていない版は入れない
