# PATHと、PATHを通すツールの初期化

# Homebrew
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# 自分で置いたコマンド
[[ -d ~/Documents/Applications/bin ]] && path=(~/Documents/Applications/bin $path)

# Google Cloud SDK（補完はcompinitの後に読むので40-completion.zsh）
[[ -f $HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc ]] && source $HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc

# pnpmのグローバルインストール先（pnpm add -g）
if [[ -d ~/Library/pnpm ]]; then
  export PNPM_HOME=~/Library/pnpm
  path=($PNPM_HOME $path)
fi

# Dockerの補完（compinitより前にfpathへ入れる）
[[ -d ~/.docker/completions ]] && fpath=(~/.docker/completions $fpath)

typeset -U path fpath
