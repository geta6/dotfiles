# GitHubのAPIの回数制限（IPアドレスごとに1時間60回）に当たらないよう、トークンを付けて問い合わせさせる
# トークンは公開リポジトリを読むだけの、権限のないfine-grainedトークン。キーチェーンに置き、リポジトリには入れない
#   security add-generic-password -U -a "$USER" -s github-public-token -w
# GITHUB_TOKENはZedやmiseが、HOMEBREW_GITHUB_API_TOKENはHomebrewが読む
if [[ -z $GITHUB_TOKEN ]] && (( $+commands[security] )); then
  () {
    local token=$(security find-generic-password -a "$USER" -s github-public-token -w 2>/dev/null)
    [[ -n $token ]] && export GITHUB_TOKEN=$token HOMEBREW_GITHUB_API_TOKEN=$token
  }
fi

# ghはGITHUB_TOKENがあると、ログインしたときの認証よりそちらを優先する。権限のないトークンでは書き込めないので、ghには渡さない
gh() {
  env -u GITHUB_TOKEN gh "$@"
}
