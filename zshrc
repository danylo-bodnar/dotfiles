# =============================================================================
# .zshrc (clean + safe setup)
# =============================================================================
# --- Path deduplication ---
typeset -U path PATH
# =============================================================================
# Oh My Zsh
# =============================================================================
export ZSH="$HOME/.oh-my-zsh"
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

ZSH_THEME="robbyrussell"
# NOTE: OMZ's built-in vi-mode plugin only emulates basic vi operators/motions
# (dw, d$, cw, ...). It does NOT support text objects (di", ci(, yi[, etc.)
# or vim-surround (ys/cs/ds) — that's a zsh limitation, not a config issue.
# zsh-vi-mode (below, via zinit) is a much fuller vi emulation that supports
# both text objects and per-mode cursor shape switching out of the box, so
# we no longer load OMZ's vi-mode plugin here.
plugins=(git)
source $ZSH/oh-my-zsh.sh
# =============================================================================
# Homebrew
# =============================================================================
# Hardcoded for faster startup (avoids subprocess on every shell open)
export BREW_PREFIX="/opt/homebrew"
# =============================================================================
# zsh-vi-mode (replaces OMZ's vi-mode plugin)
# Install once: brew install zsh-vi-mode  (or clone jeffreytse/zsh-vi-mode)
# =============================================================================
if [[ -f "$BREW_PREFIX/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh" ]]; then
    source "$BREW_PREFIX/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh"
fi

# Cursor: steady block everywhere, Rosé Pine pink in normal + visual mode
function zvm_after_init() {
    ZVM_INSERT_MODE_CURSOR='\e[2 q\e]112\a'
    ZVM_NORMAL_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_VISUAL_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_VISUAL_LINE_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_OPPEND_MODE_CURSOR='\e[2 q\e]112\a'
}
zvm_after_init
# =============================================================================
# Vi mode clipboard (after OMZ / zsh-vi-mode)
# =============================================================================
function vi-yank-pbcopy {
    zle vi-yank
    echo "$CUTBUFFER" | pbcopy
}
zle -N vi-yank-pbcopy
bindkey -M vicmd 'y' vi-yank-pbcopy
# =============================================================================
# Editor
# =============================================================================
export EDITOR='nvim'
export VISUAL='nvim'
# =============================================================================
# Autosuggestions
# =============================================================================
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#888888'
# =============================================================================
# Syntax highlighting
# =============================================================================
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
# =============================================================================
# History
# =============================================================================
HISTFILE=~/.zhistory
HISTSIZE=10000
SAVEHIST=10000
HISTTIMEFORMAT="%F %T "   # timestamps for forensics (e.g. when did I run that?)
setopt append_history
setopt hist_expire_dups_first
setopt hist_ignore_all_dups
setopt hist_find_no_dups
setopt hist_reduce_blanks
setopt inc_append_history
# =============================================================================
# Directory stack
# =============================================================================
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT
# =============================================================================
# Zoxide (better cd)
# =============================================================================
eval "$(zoxide init zsh --cmd cd)"
# =============================================================================
# fzf
# =============================================================================
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

bindkey -r '\ec'                # unbind alt-c
bindkey '^Y' fzf-cd-widget       # Ctrl-Y — free in vi-mode, nothing else claims it
# =============================================================================
# Aliases
# =============================================================================
alias ls='eza --icons=auto'
alias ll='eza -lah --icons=auto'
alias vim='nvim'
alias vi='nvim'
alias python='python3'
# =============================================================================
# opencode
# =============================================================================
export PATH="$HOME/.opencode/bin:$PATH"
#==============================================================================
# =============================================================================
# FZF
# =============================================================================
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS="
  --height=40%
  --layout=reverse
  --border=none
  --info=hidden
  --no-scrollbar
  --no-separator
  --prompt=''
  --pointer=''
  --marker=''
  --color=fg:-1,bg:-1,hl:-1,fg+:-1,bg+:-1,hl+:-1,gutter:-1
"

# Ctrl-T (insert filename)
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS=""

# Alt-C (cd into directory)
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_ALT_C_OPTS=""

# Ctrl-R (history)
export FZF_CTRL_R_OPTS=""

export DOTNET_ROOT="/usr/local/share/dotnet"
export PATH="$DOTNET_ROOT:$PATH"

# =============================================================================
# Vi mode clipboard (macOS system clipboard integration)
# =============================================================================

# Yank -> macOS clipboard
function vi-yank-pbcopy {
    zle vi-yank
    print -rn -- "$CUTBUFFER" | pbcopy
}

zle -N vi-yank-pbcopy
bindkey -M vicmd 'y' vi-yank-pbcopy


# Paste from macOS clipboard
function vi-paste-system {
    LBUFFER+=$(pbpaste)
}

zle -N vi-paste-system
bindkey -M vicmd 'p' vi-paste-system


# Paste before cursor from macOS clipboard
function vi-paste-system-before {
    LBUFFER=$(pbpaste)$LBUFFER
}

zle -N vi-paste-system-before
bindkey -M vicmd 'P' vi-paste-system-before


# =============================================================================
# Prevent delete/change commands from replacing clipboard
# =============================================================================

# Delete character forward without touching clipboard
function vi-delete-char-no-yank {
    zle vi-delete-char
}

zle -N vi-delete-char-no-yank
bindkey -M vicmd 'x' vi-delete-char-no-yank


# Delete/change line without copying deleted text
function vi-delete-line-no-yank {
    local saved_cutbuffer="$CUTBUFFER"
    zle vi-kill-line
    CUTBUFFER="$saved_cutbuffer"
}

zle -N vi-delete-line-no-yank
bindkey -M vicmd 'D' vi-delete-line-no-yank
