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
# stashがあるときに≡を出す
zstyle :prompt:pure:git:stash show yes
autoload -Uz promptinit && promptinit && prompt pure
# プロンプトを出した時刻（時:分:秒）を、フォルダとgitの行の右端に補助の色で出す。前のコマンドが終わった時刻の目安になる。
# 前のコマンドが失敗したときは、時刻の左に終了コードを赤で出す（❯が赤くなるだけでは1か127か130かわからない）。
# RPROMPTは入力の行にしか出ないので、カーソルを1行上げて書き、元の行に戻す（%{…%}は幅に数えない）。
# zshは上の行に何があるか知らないので、フォルダやgitの表示が長いと上書きする。先頭の空白はそのときの区切りで、
# 終了コードの有無にかかわらず左端に1つだけ出す（終了コードは自分の右にだけ空白を持つ）
RPROMPT=$'%{\e[1A%} %(?..%F{red}%?%f )%F{8}%*%f%{\e[1B%}'
