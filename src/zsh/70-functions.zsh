# cd したら ls する
chpwd() {
  ls
}

# プロセスを名前で探す
psx() {
  ps ax | grep -v grep | grep -i $1
}

# プロセスを名前で探し、1つずつ確認して kill する
killgrep() {
  local p
  for p in $(ps -ef | grep -v grep | grep "$1" | awk 'NR>1' | awk '{ print $2 }'); do
    echo -n "kill: $(ps $p | tail -1) [Y/n]:"
    if read -q; then
      kill -s KILL "$p"
      echo ' Kill'
    else
      echo ' Abort'
    fi
  done
}

# カレントディレクトリのファイル数と容量
count() {
  echo $(( $(ls -l | wc -l) - 1 )) $(du -sh $@)
}
