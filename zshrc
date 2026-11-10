# =============================================================================
# .zshrc
# =============================================================================

# -----------------------------------------------------------------------------
# Path
# -----------------------------------------------------------------------------
typeset -U path PATH


# -----------------------------------------------------------------------------
# Oh My Zsh
# -----------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

ZSH_THEME="robbyrussell"

plugins=(
    git
)

source $ZSH/oh-my-zsh.sh


# -----------------------------------------------------------------------------
# Homebrew
# -----------------------------------------------------------------------------
export BREW_PREFIX="/opt/homebrew"
eval "$($BREW_PREFIX/bin/brew shellenv)"


# -----------------------------------------------------------------------------
# Editor
# -----------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"


# -----------------------------------------------------------------------------
# zsh-vi-mode
# -----------------------------------------------------------------------------
if [[ -f "$BREW_PREFIX/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh" ]]; then
    source "$BREW_PREFIX/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh"
fi


# Cursor: Rosé Pine pink normal/visual mode
function zvm_after_init() {
    ZVM_INSERT_MODE_CURSOR='\e[2 q\e]112\a'
    ZVM_NORMAL_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_VISUAL_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_VISUAL_LINE_MODE_CURSOR='\e[2 q\e]12;#ebbcba\a'
    ZVM_OPPEND_MODE_CURSOR='\e[2 q\e]112\a'

    bindkey -M viins '^Y' fzf-cd-widget
    bindkey -M vicmd '^Y' fzf-cd-widget

    bindkey -M viins '^R' fzf-history-widget

    # Keep Alt-C unbound; ~/.fzf.zsh binds it in both vi keymaps
    bindkey -M viins '\ec' undefined-key
    bindkey -M vicmd '\ec' undefined-key
}

zvm_after_init


# -----------------------------------------------------------------------------
# Autosuggestions
# -----------------------------------------------------------------------------
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#888888'


# -----------------------------------------------------------------------------
# History
# -----------------------------------------------------------------------------
HISTFILE=~/.zhistory
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt EXTENDED_HISTORY        # store timestamp; use `fc -li` or `history -i` to view
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE       # commands prefixed with a space aren't recorded
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY             # expand !! etc. into buffer instead of running immediately
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY           # sync history across open terminals live


# -----------------------------------------------------------------------------
# Directory stack
# -----------------------------------------------------------------------------
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT


# -----------------------------------------------------------------------------
# Completion
# -----------------------------------------------------------------------------
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'


# -----------------------------------------------------------------------------
# Zoxide
# -----------------------------------------------------------------------------
eval "$(zoxide init zsh --cmd cd)"


# -----------------------------------------------------------------------------
# fzf
# -----------------------------------------------------------------------------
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

export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# -----------------------------------------------------------------------------
# macOS clipboard integration
# -----------------------------------------------------------------------------

# Yanks go to the system clipboard. ZVM_SYSTEM_CLIPBOARD_ENABLED would also copy
# deletes and changes, so this overrides the hook zsh-vi-mode calls after each.
function zvm_clipboard_copy_buffer() {
    [[ $funcstack[2] == zvm_yank ]] || return 0
    print -rn -- "$CUTBUFFER" | pbcopy
}

# zsh-vi-mode sets up vicmd keys on first use, replacing any bound earlier.
function zvm_after_lazy_keybindings() {
    bindkey -M vicmd 'p' zvm_paste_clipboard_after
    bindkey -M vicmd 'P' zvm_paste_clipboard_before
}


# -----------------------------------------------------------------------------
# Prevent delete/change replacing clipboard
# -----------------------------------------------------------------------------

function vi-delete-char-no-yank {
    zle vi-delete-char
}

zle -N vi-delete-char-no-yank
bindkey -M vicmd 'x' vi-delete-char-no-yank


function vi-delete-line-no-yank {
    local saved_cutbuffer="$CUTBUFFER"

    zle vi-kill-line

    CUTBUFFER="$saved_cutbuffer"
}

zle -N vi-delete-line-no-yank
bindkey -M vicmd 'D' vi-delete-line-no-yank


# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
alias ls='eza --icons=auto'
alias ll='eza -lah --icons=auto'
alias lt='eza --tree --icons=auto --level=2'
alias grep='rg'

alias vim='nvim'
alias vi='nvim'
alias python='python3'
alias pip='pip3'
alias reload='source ~/.zshrc'


# -----------------------------------------------------------------------------
# OpenCode
# -----------------------------------------------------------------------------
export PATH="$HOME/.opencode/bin:$PATH"


# -----------------------------------------------------------------------------
# .NET
# -----------------------------------------------------------------------------
export DOTNET_ROOT="/usr/local/share/dotnet"
export PATH="$DOTNET_ROOT:$PATH"


fbr() {
    local branch
    branch=$(git branch --all | grep -v HEAD | fzf | sed 's/.* //;s#remotes/[^/]*/##')
    [ -n "$branch" ] && git checkout "$branch"
}

fs() {
    local file line
    read -r file line <<<"$(fzf --ansi --disabled --bind 'change:reload:rg --line-number --no-heading --color=always {q} || true' --delimiter ':' | awk -F: '{print $1, $2}')"
    [ -n "$file" ] && nvim "+$line" "$file"
}

fco() {
    local commit
    commit=$(git log --oneline --color=always | fzf --ansi | cut -d' ' -f1)
    [ -n "$commit" ] && git checkout "$commit"
}


# Delete local branches whose upstream remote branch is gone
cleanup-branches() {
    git rev-parse --is-inside-work-tree >/dev/null 2>&1 || {
        echo "Error: Not inside a Git repository."
        return 1
    }

    git fetch --prune || {
        echo "Error: Git fetch failed. Aborting."
        return 1
    }

    local branches
    branches=(${(f)"$(git for-each-ref \
        --format='%(refname:short) %(upstream:track)' refs/heads \
        | awk '$2 == "[gone]" {print $1}')"})

    if (( ${#branches[@]} == 0 )); then
        echo "No branches with deleted upstreams found."
        return 0
    fi

    echo "The following local branches have deleted upstreams:"
    printf '  %s\n' "${branches[@]}"

    echo
    read -q "REPLY?Delete these branches? [y/N] "
    echo

    if [[ "$REPLY" != "y" ]]; then
        echo "Aborted."
        return 0
    fi

    local branch
    for branch in "${branches[@]}"; do
        git branch -D -- "$branch" || return 1
    done

    echo "Branch cleanup complete."
}


fenv() {
    env | fzf
}

export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"


# -----------------------------------------------------------------------------
# Syntax highlighting (LAST, after every zle -N)
# -----------------------------------------------------------------------------
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
