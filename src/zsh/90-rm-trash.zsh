# rmをゴミ箱送りにする（対話中のシェルだけ。スクリプトやsudo rmは本物のrmのまま）。
# rmのオプション（-r -f -rf -i -vなど）はtrashに渡さない。trashは -rfを受け付けないため。
# -fのときはrmと同じく、存在しないものは黙って飛ばして0を返す。
# trashが入っていなければ何もしない（60-aliases.zshのrm=grmも外して素のrmにする）。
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
      # 「-」で始まるファイル名を、trashがオプションと取り違えないようにする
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
