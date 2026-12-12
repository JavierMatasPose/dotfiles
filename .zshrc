# =============================================================================
# 1. PATH (Deduplicado con array nativo de Zsh)
# =============================================================================
typeset -U path PATH
export BUN_INSTALL="$HOME/.bun"
path=(
    $HOME/.local/bin
    $HOME/.bun/bin
    $HOME/.opencode/bin
    /usr/local/go/bin
    $HOME/.local/opt/odin-dev-2026-11a/odin-linux-amd64-nightly+2026-11-03
    $path
)
export PATH

# =============================================================================
# 2. Historial & Opciones
# =============================================================================
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt append_history
setopt share_history
setopt hist_ignore_space
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# =============================================================================
# 3. Completions & Caché rápida (Corte de 24h)
# =============================================================================
# Fpath para completions adicionales (zsh-completions)
if [[ -d "${XDG_DATA_HOME:-$HOME/.local/share}/zinit/plugins/zsh-users---zsh-completions/src" ]]; then
    fpath=("${XDG_DATA_HOME:-$HOME/.local/share}/zinit/plugins/zsh-users---zsh-completions/src" $fpath)
fi

autoload -Uz compinit
setopt extendedglob
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi

# Case-insensitive y colores de completado
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no

# =============================================================================
# 4. Plugins (Nativos de Arch / Sin gestor externo)
# =============================================================================
# zsh-autosuggestions (sistema)
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# fzf-tab (debe cargarse después de compinit)
for fzftab in \
    /usr/share/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh \
    "${XDG_DATA_HOME:-$HOME/.local/share}/zinit/plugins/Aloxaf---fzf-tab/fzf-tab.plugin.zsh" \
    "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh"; do
    if [[ -f "$fzftab" ]]; then
        source "$fzftab"
        break
    fi
done

# =============================================================================
# 5. Estilos y Paleta (Ghostty / Noche Jade)
# =============================================================================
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

# =============================================================================
# 6. Keybindings (Vim mode)
# =============================================================================
bindkey -v
export KEYTIMEOUT=1
bindkey '^z' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# =============================================================================
# 7. Integraciones
# =============================================================================
# fzf
source <(fzf --zsh)

# zoxide
eval "$(zoxide init zsh)"

# bun completions
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# SSH agent (solo arranca si no existe sesión)
if [ -z "$SSH_AUTH_SOCK" ]; then
    eval "$(ssh-agent -s)" > /dev/null
    ssh-add ~/.ssh/id_ed25519 2>/dev/null
fi

# =============================================================================
# 8. Aliases & Funciones
# =============================================================================
# Navegación y utilidades
alias ..='cd ..'
alias ls='eza --icons'
alias ll='eza -l --icons'
alias la='eza -la --icons'
alias yay='paru'
alias vim='nvim'
alias v='nvim'
alias av='source .venv/bin/activate'
alias obs='z obsidian'

# Configs y cheatsheet
alias ecs='nvim ~/etc/cheatsheet.md'
alias ezsh='nvim ~/.zshrc'
alias eghsty='nvim ~/.config/ghostty/config'

# Servicios y herramientas (corregidos para Arch/CachyOS)
alias ollama_serve='sudo systemctl stop ollama && ollama serve'
alias fv='nvim $(fzf --preview="bat --color=always {}")'
alias tmuxg='ghostty -e tmux'
alias bpill='cmatrix -C cyan -u 9 -B -s'
alias bonsai="cbonsai -l -m ' Javier says Hi!'"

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

# xdg-open desacoplado sin ruido de job control
open() {
    xdg-open "$@" &>/dev/null &|
}

# =============================================================================
# 9. SSH Port Forwarding (Omarchy)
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

gvai() {
    case "${1-}" in
        create)
            shift
            local root
            root=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
            graph-viewer describe "$root" --ai --workers 2 "$@" && gv open
            ;;
        open)
            gv open
            ;;
        *)
            echo "Usage: gvai create [flags] | gvai open" >&2
            return 2
            ;;
    esac
}

# =============================================================================
# 10. Resaltado de sintaxis & Prompt (Carga al final estricto)
# =============================================================================
# zsh-syntax-highlighting debe ser el último plugin cargado
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Starship Prompt
eval "$(starship init zsh)"
