# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Deduplicate PATH entries automatically
typeset -U path PATH

# Prompt (Powerlevel10k)
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Autosuggestions
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# History setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# Keybindings (vi mode + arrow-key history search)
bindkey -v
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# Aliases
alias ls="eza --icons=auto"
alias img='chafa'

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# PATH & environment
path=(
  "$HOME/.local/bin"
  "/opt/homebrew/opt/ruby/bin"
  "$HOME/.antigravity/antigravity/bin"
  "/usr/local/opt/python/libexec/bin"
  $path
  /bin
  /usr/bin
  /usr/local/bin
  /sbin
)
export PATH
export CLASSPATH="$HOME/antlr4-4.9.2-complete.jar"

# ---- Lazy-load NVM (0ms startup, default Node immediately on PATH) ----
export NVM_DIR="$HOME/.nvm"
if [[ -r "$NVM_DIR/alias/default" ]]; then
  _nvm_default="$(<"$NVM_DIR/alias/default")"
  _nvm_default="${_nvm_default#v}"
  _nvm_bins=("$NVM_DIR"/versions/node/v${_nvm_default}*/bin(NOn))
  (( ${#_nvm_bins} )) && path=("${_nvm_bins[1]}" $path)
  unset _nvm_default _nvm_bins
fi

nvm() {
  unfunction nvm
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
  nvm "$@"
}

# ---- Cached Zoxide init (avoids subprocess on every shell) ----
_zoxide_cache="${XDG_CACHE_HOME:-$HOME/.cache}/zoxide-init.zsh"
if [[ ! -r "$_zoxide_cache" || /opt/homebrew/bin/zoxide -nt "$_zoxide_cache" ]]; then
  mkdir -p "${_zoxide_cache:h}"
  zoxide init --cmd cd zsh >| "$_zoxide_cache"
fi
source "$_zoxide_cache"
unset _zoxide_cache

# ---- Fast cached compinit (rebuilds dump at most once per 24h) ----
autoload -Uz compinit
_zcompdump_old=(${HOME}/.zcompdump(N.mh+24))
if (( ${#_zcompdump_old} )) || [[ ! -f ${HOME}/.zcompdump ]]; then
  compinit
else
  compinit -C
fi
unset _zcompdump_old

# ---- Lazy-load Angular CLI (ng) completion on first Tab completion ----
_ng_lazy_completion() {
  unfunction _ng_lazy_completion
  local _ng_cache="${XDG_CACHE_HOME:-$HOME/.cache}/ng-completion.zsh"
  if [[ ! -r "$_ng_cache" ]]; then
    mkdir -p "${_ng_cache:h}"
    ng completion script >| "$_ng_cache" 2>/dev/null
  fi
  [[ -s "$_ng_cache" ]] && source "$_ng_cache"
  _normal
}
compdef _ng_lazy_completion ng

# Syntax highlighting (must remain last)
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
