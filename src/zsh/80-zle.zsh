# ... と打つと ../.. に展開する
replace_multiple_dots() {
  local dots=$LBUFFER[-2,-1]
  if [[ $dots == ".." ]]; then
    LBUFFER=$LBUFFER[1,-3]'../'
  fi
  zle self-insert
}
zle -N replace_multiple_dots
bindkey "." replace_multiple_dots

# ^Q で入力中のコマンドを退避し、退避した内容を表示する
show_buffer_stack() {
  zle -M "stack: $LBUFFER$RBUFFER"
  zle push-line-or-edit
}
zle -N show_buffer_stack
bindkey '^Q' show_buffer_stack
