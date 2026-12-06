# Deduplicate PATH entries automatically
typeset -U path PATH

# Homebrew (inlined from `brew shellenv` to avoid subprocess on every login shell)
export HOMEBREW_PREFIX="/opt/homebrew"
export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
export HOMEBREW_REPOSITORY="/opt/homebrew"
fpath[1,0]="/opt/homebrew/share/zsh/site-functions"
export FPATH
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
[ -z "${MANPATH-}" ] || {
  export MANPATH="${MANPATH%"${MANPATH##*[!:]}"}"
  export MANPATH=":${MANPATH#"${MANPATH%%[!:]*}"}"
}

path=(
  "$HOME/.local/bin"
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "/Library/Frameworks/Python.framework/Versions/3.12/bin"
  $path
  "$HOME/flutter/bin"
  "/Applications/Obsidian.app/Contents/MacOS"
)
export PATH
