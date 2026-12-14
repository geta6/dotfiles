# antidoteでプラグインを読み込む。一覧はplugins.txt
# plugins.txtを変えたときだけ静的なバンドルを作り直し、ふだんはバンドルをsourceするだけにする
() {
  local list=~/.config/zsh/plugins.txt
  local bundle=${XDG_CACHE_HOME:-~/.cache}/zsh/plugins.zsh
  if [[ ! $bundle -nt $list ]]; then
    local antidote=${HOMEBREW_PREFIX:-/opt/homebrew}/opt/antidote/share/antidote/antidote.zsh
    [[ -f $antidote ]] || { print -u2 "antidote not found: $antidote"; return 1 }
    mkdir -p ${bundle:h}
    source $antidote
    antidote bundle <$list >|$bundle
  fi
  source $bundle
}

# pure（plugins.txtでfpathに入れてある）
# 色の役割をtmuxとlualineにそろえる（成功は緑、補助の情報は灰青）。
# 名前や番号で指定し、色の値は端末のIcebergプロファイルに任せる（greenは#b4be82、8番は#6b7089）
zstyle :prompt:pure:prompt:success color green
zstyle :prompt:pure:git:branch color 8
autoload -Uz promptinit && promptinit && prompt pure
# プロンプトを出した時刻（時:分:秒）を、フォルダとgitの行の右端に補助の色で出す。前のコマンドが終わった時刻の目安になる。
# RPROMPTは入力の行にしか出ないので、カーソルを1行上げて書き、元の行に戻す（%{…%}は幅に数えない）
RPROMPT=$'%{\e[1A%}%F{8}%*%f%{\e[1B%}'
