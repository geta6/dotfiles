# rm をゴミ箱送りにする（対話中のシェルだけ。スクリプトや sudo rm は本物の rm のまま）。
# rm のオプション（-r -f -rf -i -v など）は trash に渡さない。trash は -rf を受け付けないため。
# -f のときは rm と同じく、存在しないものは黙って飛ばして 0 を返す。
# trash が入っていなければ何もしない（60-aliases.zsh の rm=grm も外して素の rm にする）。
unalias rm 2>/dev/null
(( $+commands[trash] )) || return 0

rm() {
  local -a files kept
  local force=0 ended=0 arg f
  for arg in "$@"; do
    if (( ! ended )) && [[ $arg == -- ]]; then
      ended=1
    elif (( ! ended )) && [[ $arg == -* ]]; then
      [[ $arg == *f* ]] && force=1
    else
      # 「-」で始まるファイル名を、trash がオプションと取り違えないようにする
      [[ $arg == -* ]] && arg="./$arg"
      files+=("$arg")
    fi
  done
  if (( force )); then
    for f in "${files[@]}"; do
      [[ -e $f || -L $f ]] && kept+=("$f")
    done
    files=("${kept[@]}")
  fi
  (( ${#files[@]} )) || return 0
  command trash "${files[@]}"
}
