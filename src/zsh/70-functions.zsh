# 関数

# cdしたらlsする
chpwd() {
  ls
}

# プロセスを名前で探す（コマンドライン全体から、大文字小文字を区別せずに）
psx() {
  pgrep -ilf -- "$1"
}

# プロセスを名前で探し、1つずつ確認して強制終了する
killgrep() {
  local pid
  for pid in $(pgrep -f -- "$1"); do
    (( pid == $$ )) && continue
    echo -n "kill: $(ps -o pid=,command= -p $pid) [y/N]: "
    if read -q; then
      kill -KILL $pid
      echo ' Kill'
    else
      echo ' Abort'
    fi
  done
}

# ディレクトリの中身の内訳（引数がなければカレントディレクトリ）
# 見出しの行のあとに、字下げした値の行を並べる
count() {
  emulate -L zsh
  local dir=${1:-.}
  [[ -d $dir ]] || { print -u2 "count: not a directory: ${dir}"; return 1 }

  local -a files=( $dir/*(N.) ) dirs=( $dir/*(N/) ) hfiles=( $dir/.*(N.) ) hdirs=( $dir/.*(N/) )
  local size=${$(du -sh -- $dir 2>/dev/null)[1]}
  # .gitの中は数えない
  local total=$(find $dir -name .git -prune -o -type f -print 2>/dev/null | wc -l)

  print -P "%F{8}Path%f"
  print -P "  %F{blue}${${dir:a}/#$HOME/~}%f"
  print -P "%F{8}Size%f"
  print -P "  %B${size}%b  %F{8}(${total// /} files in total)%f"
  print -P "%F{8}Entries%f"
  print -P "  ${(l:4:)$(( $#files + $#hfiles ))} files        %F{8}(${#hfiles} hidden)%f"
  print -P "  ${(l:4:)$(( $#dirs + $#hdirs ))} directories  %F{8}(${#hdirs} hidden)%f"

  local -a items=( $dir/*(ND) )
  if (( $#items )); then
    print -P "%F{8}Largest%f"
    local s p
    du -sh -- $items 2>/dev/null | sort -hr | head -5 | while IFS=$'\t' read -r s p; do
      print -r -- "  ${(l:4:)s}  ${p:t}$([[ -d $p ]] && print /)"
    done
  fi
}
