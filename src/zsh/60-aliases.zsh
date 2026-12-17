# エイリアス
alias q=exit
alias ll='ls -lh'
alias la='ls -lah'

if [[ $OSTYPE == darwin* ]]; then
  # GNU版（coreutilsなど）があればg付きのコマンドを使う
  for cmd in sed awk cp mv rm chmod chown mkdir rmdir ln cat head tail date du df wc cut paste tr split sort uniq; do
    (( $+commands[g$cmd] )) && alias $cmd=g$cmd
  done
  for cmd in dir vdir grep egrep fgrep; do
    (( $+commands[g$cmd] )) && alias $cmd="g$cmd --color=auto"
  done
  unset cmd
  if (( $+commands[gls] )); then
    alias ls='gls --group-directories-first --color=auto'
  else
    alias ls='ls --group-directories-first --color=auto'
  fi
else
  alias ls='ls --group-directories-first --color=auto'
fi

(( $+commands[htop] )) && alias top=htop
(( $+commands[gcloud] )) && alias gal='gcloud auth login'

# 名前付きディレクトリ。長いパスをプロンプトで~vaultと短く出し、cd ~vaultでも移動できる
hash -d vault=~/Library/Mobile\ Documents/iCloud~md~obsidian/Documents/Vault
