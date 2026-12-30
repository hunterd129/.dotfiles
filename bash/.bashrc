# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ===============================
# Aliases
# ===============================

alias vim='nvim'
alias vi='nvim'

set -o vi

# Eza
alias ls='eza --group-directories-first --git --icons always'
alias ll='eza -lhAobn --no-permissions --group-directories-first --icons always --git'
alias tree='eza --tree --icons always'

# Other
#alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias cat='bat'
alias find='fd'
#alias cd='z'
alias rm='rm -Iv'
alias cp='cp -v'
alias pacsrch="
    pacman -Ss --color=always |
    paste -d ' ' - - |
    fzf --ansi --height 95% --preview 'pacman -Si
    {1}' --preview-window=right:50%:wrap
"

# Sad excuse for sudeoedit but doas.
doasedit() {
    doas rvim "$@"
}

# Zoxide
eval "$(zoxide init --cmd cd bash)"

shopt -s autocd
# ===============================
# fzf
# ===============================

# --- CTRL+r fzf reverse search ---
eval "$(fzf --bash)"

# --- Bindings & comp ---
if [[ -f /usr/share/fzf/key-bindings.bash ]]; then
    source /usr/share/fzf/key-bindings.bash
    source /usr/share/fzf/completion.bash
fi

#================================
# exports
#================================
# --- Path ---
export PATH="$HOME/.local/bin:$PATH"

# --- fzf ---
export _FZF_PREVIEW_CMD='bat --color=always --style=plain,numbers --line-range=:499 {}'
export FZF_CTRL_T_OPTS="--preview '$_FZF_PREVIEW_CMD'"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --strip-cwd-prefix'
export FZF_DEFAULT_OPTS='
  --height=75%
  --layout=reverse
  --border=rounded
  --prompt="  "
  --pointer="  "
  --preview-window=right:65%:wrap:border-left
'
# --- Bat manpager ---
export MANPAGER="bat -l man -p"
# --- Custom var ---
walls="$HOME/Pictures/Wallpapers"
# --- XDG dirs ---
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# --- Bash history ---
HISTFILE="$XDG_STATE_HOME/bash/history"
HISTSIZE=100000
HISTFILESIZE=100000
shopt -s histappend
HISTCONTROL=ignoreboth

# EDITOR
export EDITOR=nvim
export VISUAL=nvim
#================================
# Context aware prompt
#================================
if [[ "$(tty)" == /dev/tty[0-9]* ]]; then
    PS1='\[\e[38;5;39m\]\w\n\[\e[38;5;189m\]>\[\e[0m\] '
else
    eval "$(starship init bash)"
fi
