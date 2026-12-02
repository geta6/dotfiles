# Homebrew
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

[[ -d ~/bin ]] && path=(~/bin $path)
[[ -d ~/Documents/Applications/bin ]] && path=(~/Documents/Applications/bin $path)

if [[ -n $HOMEBREW_PREFIX ]]; then
  # z
  [[ -f $HOMEBREW_PREFIX/etc/profile.d/z.sh ]] && source $HOMEBREW_PREFIX/etc/profile.d/z.sh
  # Google Cloud SDK（補完は compinit の後に読むので 40-completion.zsh）
  [[ -f $HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc ]] && source $HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc
  # OpenJDK
  [[ -d $HOMEBREW_PREFIX/opt/openjdk/bin ]] && path=($HOMEBREW_PREFIX/opt/openjdk/bin $path)
fi
export CLOUDSDK_PYTHON_SITEPACKAGES=1

# Android SDK
[[ -d ~/Library/Android/sdk/platform-tools ]] && path=(~/Library/Android/sdk/platform-tools $path)

# pnpm のグローバルインストール先
if [[ -d ~/Library/pnpm ]]; then
  export PNPM_HOME=~/Library/pnpm
  path=($PNPM_HOME $path)
fi

# Docker の補完（compinit より前に fpath へ入れる）
[[ -d ~/.docker/completions ]] && fpath=(~/.docker/completions $fpath)

typeset -U path fpath
