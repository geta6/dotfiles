# antidote でプラグインを読み込む。一覧は plugins.txt
# plugins.txt を変えたときだけ静的なバンドルを作り直し、ふだんはバンドルを source するだけにする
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

# pure（plugins.txt で fpath に入れてある）
autoload -Uz promptinit && promptinit && prompt pure
