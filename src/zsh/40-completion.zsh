# 補完の見た目（compinitの後に設定して、プラグインの既定を上書きする）
zstyle ':completion:*:default' menu select=1
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Google Cloud SDKの補完
[[ -n $HOMEBREW_PREFIX && -f $HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc ]] && source $HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc
