# 履歴。HISTSIZE（メモリ）を超えた分は保存されないので、SAVEHIST（ファイル）と同じにする
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
# 複数のシェルで履歴をすぐ追記する
setopt inc_append_history
# 直前と同じコマンドと、先頭が空白のコマンドは残さない
setopt hist_ignore_dups
setopt hist_ignore_space

# ディレクトリ名だけで cd する
setopt auto_cd
# ^S / ^Q で端末を止めない（^Q は 80-zle.zsh で使う）
setopt no_flow_control
