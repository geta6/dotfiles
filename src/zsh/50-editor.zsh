# エディタ。nvim があれば vi・vim も nvim にする
if (( $+commands[nvim] )); then
  export VISUAL=nvim EDITOR=nvim SUDO_EDITOR=nvim
  alias vi=nvim vim=nvim
else
  export VISUAL=vi EDITOR=vi SUDO_EDITOR=vi
fi
