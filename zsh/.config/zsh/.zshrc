# =========================================================
# History
# =========================================================

HISTFILE="$XDG_DATA_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000
FUNCNEST=100

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# =========================================================
# Shell behaviour
# =========================================================

setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT
walls="$HOME/Pictures/Wallpapers"

# Plugins and plugin manager
source "$ZDOTDIR/plugins.zsh"

# zoxide
eval "$(zoxide init zsh)"

# =========================================================
# Fuzzy finder
# =========================================================
source <(fzf --zsh)

if [[ -f /usr/share/fzf/key-bindings.zsh ]]; then
	source /usr/share/fzf/key-bindings.zsh
	source /usr/share/fzf/completion.zsh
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

# =========================================================
# Completion
# =========================================================
autoload -Uz compinit

compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

zstyle ':completion:*' menu select

# Case insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# =========================================================
# Aliases
# =========================================================

# Editor
alias v='nvim'
alias vim='nvim'

# Eza
alias ls='eza --group-directories-first --icons always --git'
alias ll='eza -lhAobn --no-permissions --group-directories-first --icons always --git'
alias tree='eza --tree --icons always'

# Reuse ls completions for eza
compdef eza=ls

# Other
alias grep='rg --color=auto'
alias diff='diff --color-auto'
alias cat='bat'
alias find='fd'
alias cd='z'
alias rm='rm -Iv'
alias cp='cp -v'
alias pacsrch="pacman -Ss --color=always | paste -d ' ' - - | fzf --ansi --height 95% --preview 'pacman -Si {1}' --preview-window=right:50%:wrap"

# Basic version of sudoedit/sudo -e
doasedit() {
	doas rvim "$@"
}

# ---------- PATH ----------

export PATH="$HOME/.local/bin:$PATH"

# =========================================================
# Appearance
# =========================================================

# Context aware prompt
if [[ "$(tty)" == /dev/tty[0-9]* ]]; then
	PROMPT=$'%K{black}%F{cyan}%~%k%f\n%F{magenta}>%f '
else
	eval "$(starship init zsh)"
fi

