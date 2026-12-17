# If not running interactively, don't do anything
[[ $- != *i* ]] && return

walls="$HOME/Pictures/Wallpapers"

# Aliases

# Editor
alias vim='nvim'
alias v='nvim'

# Eza
alias ls='eza --group-directories-first --git --icons always'
alias ll='eza -lhAobn --no-permissions --group-directories-first --icons always --git'
alias tree='eza --tree --icons always'

# Other
alias grep='rg --color=auto'
alias diff='diff --color-auto'
alias cat='bat'
alias find='fd'
alias cd='z'
alias rm='rm -Iv'
alias cp='cp -v'
alias pacsrch="pacman -Ss --color=always | paste -d ' ' - - | fzf --ansi --height 95% --preview 'pacman -Si {1}' --preview-window=right:50%:wrap"

# Sad exuse for sudeoedit but doas.
doasedit() {
    doas rvim "$@"
}

# Zoxide
eval "$(zoxide init bash)"
#================================
# Fuzzy finder
# ===============================
eval "$(fzf --bash)"

# UI
if [[ -f /usr/share/fzf/key-bindings.bash ]]; then
    source /usr/share/fzf/key-bindings.bash
    source /usr/share/fzf/completion.bash
fi

export FZF_DEFAULT_COMMAND='fd --type f --hidden --strip-cwd-prefix'

# UI
export FZF_DEFAULT_OPTS='
  --height=75%
  --layout=reverse
  --border=rounded
  --prompt="  "
  --pointer="  "
  --preview-window=right:65%:wrap:border-left
'

export _FZF_PREVIEW_CMD='bat --color=always --style=plain,numbers --line-range=:499 {}'
export FZF_CTRL_T_OPTS="--preview '$_FZF_PREVIEW_CMD'"

# ---------- PATH ----------
export PATH="$HOME/.local/bin:$PATH"

# Context aware prompt
if [[ "$(tty)" == /dev/tty[0-9]* ]]; then
    PS1='\[\e[38;5;39m\]\w\n\[\e[38;5;189m\]>\[\e[0m\] '
else
    eval "$(starship init bash)"
fi
