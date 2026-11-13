# =============================================================================
# 2. Global ZSH options
# =============================================================================
# Disable Zsh/Oh-My-Zsh auto-title
DISABLE_AUTO_TITLE="true"

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt append_history
setopt sharehistory
setopt hist_ignore_space
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# =============================================================================
# 3. PATH
# =============================================================================
export BUN_INSTALL="$HOME/.bun"
export PATH="/snap/bin:$HOME/.opencode/bin:$BUN_INSTALL/bin:$PATH"

# Homebrew (Linuxbrew)
if [[ -f "/home/linuxbrew/.linuxbrew/bin/brew" ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Local env file
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# =============================================================================
# 4. Zinit plugin manager
# =============================================================================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"


zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# =============================================================================
# 6. Completion + styles
# =============================================================================
autoload -U compinit && compinit

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#80848f'
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#93c4c4,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=#b9bcc4'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#b9bcc4,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#d9c9a3'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#d9c9a3'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#e6c36a'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#e6c36a'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f08585,bold'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#80848f'
export EZA_COLORS='di=38;2;244;244;240;1:ex=38;2;108;195;154;1:ln=38;2;147;196;196:da=38;2;154;158;168:sn=38;2;185;188;196:sb=38;2;154;158;168:uu=38;2;154;158;168:ur=38;2;185;188;196:uw=38;2;108;195;154:ux=38;2;230;195;106:xx=38;2;128;132;143:gm=38;2;230;195;106:ga=38;2;168;199;154:gd=38;2;240;133;133:gn=38;2;168;199;154'
export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:-} --color=fg:#e3e3df,fg+:#f4f4f0,bg:-1,bg+:#34363c,hl:#6cc39a,hl+:#6cc39a,info:#80848f,prompt:#6cc39a,pointer:#6cc39a,marker:#e6c36a,spinner:#6cc39a,header:#9a9ea8,border:#3a3d46,gutter:-1"
export BAT_THEME='ansi'

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no

# =============================================================================
# 7. Keybindings
# =============================================================================
bindkey -v
bindkey '^z' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
# Enable vim mode for line editing
bindkey -v

# =============================================================================
# 8. Integrations
# =============================================================================
# fzf
source <(fzf --zsh)

# zoxide
eval "$(zoxide init zsh)"

# bun completions
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# SSH agent: auto-start and load key once per session
if [ -z "$SSH_AUTH_SOCK" ]; then
   eval "$(ssh-agent -s)" > /dev/null
   ssh-add ~/.ssh/id_ed25519 2>/dev/null
fi

# =============================================================================
# 9. Aliases
# =============================================================================
alias ls='eza --icons'
alias ll='eza -l --icons'
alias la='eza -la --icons'
alias yay="paru"
alias vim='nvim'
alias v='nvim'
alias ollama_serve="sudo service ollama stop && ollama serve"
alias av="source .venv/bin/activate"
alias bpill="cmatrix -C cyan -u 9 -B -s"
alias bonsai="cbonsai -l -m ' Javier says Hi!'"
alias ecs="nvim ~/etc/cheatsheet.md"
alias ezsh="nvim ~/.zshrc"
alias fv='nvim $(fzf --preview="batcat --color=always {}")'
alias tmuxg='ghostty -e tmux'
alias eghsty="nvim ~/.config/ghostty/config"

# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gca='git commit -am'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gb='git branch'
alias gd='git diff'
alias gds='git diff --staged'
alias gp='git push'
alias gpl='git pull'
alias gf='git fetch'
alias gl='git log --oneline --graph --decorate --all'
alias gst='git stash'
alias gstp='git stash pop'
alias grs='git restore --staged'
alias ..='cd ..'
alias obs='z obsidian'

# Funtion alias ONLY Linux
open() {
    xdg-open "$@" &> /dev/null &
}

. "$HOME/.local/share/../bin/env"

# =============================================================================
# 10. SSH Port Forwarding (Omarchy)
# =============================================================================
fip() {
    if [ "$#" -lt 2 ]; then
        echo "Usage: fip <host> <port1> [<port2> ...]"
        return 1
    fi
    local host=$1
    shift
    for port in "$@"; do
        ssh -f -N -L "$port:localhost:$port" "$host"
        echo "Forwarded local port $port to $host:$port"
    done
}

dip() {
    if [ "$#" -eq 0 ]; then
        echo "Usage: dip <port1> [<port2> ...]"
        return 1
    fi
    for port in "$@"; do
        local pid=$(lsof -ti:tcp:"$port" -sTCP:LISTEN)
        if [ -n "$pid" ]; then
            kill "$pid"
            echo "Disconnected port $port"
        else
            echo "No active forward found on port $port"
        fi
    done
}

lip() {
    echo "Active SSH port forwards:"
    lsof -i -n -P | grep -i "ssh" | grep "LISTEN"
}


# Added by Antigravity CLI installer
export PATH="/home/jmatas/.local/bin:$PATH"
export PATH="$PATH:/usr/local/go/bin"
export PATH="/home/jmatas/.local/opt/odin-dev-2026-11a/odin-linux-amd64-nightly+2026-11-03:$PATH"

# Starship · Noche Jade
eval "$(starship init zsh)"
