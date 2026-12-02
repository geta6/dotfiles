# 関数

# cd したら ls する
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

# カレントディレクトリのファイル数と容量
count() {
  echo $(( $(ls -l | wc -l) - 1 )) $(du -sh "$@")
}
