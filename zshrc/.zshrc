export PATH="/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin:$PATH"

export PATH="$HOME/scripts:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

export EDITOR="nvim"
if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
    export MOZ_ENABLE_WAYLAND=1
fi

# ==========================================
# 2. GESTOR DE PLUGINS (Zinit)
# ==========================================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab
zinit snippet OMZP::git

# ==========================================
# 3. ESTILOS Y AUTOCOMPLETADO
# ==========================================
# Cargamos los estilos ANTES de inicializar compinit
zstyle ":completion:*" matcher-list "m:{a-z}={A-Za-z}"
zstyle ":completion:*" list-colors "${(s.:.)LS_COLORS}"
zstyle ":completion:*" menu no
zstyle ":fzf-tab:complete:cd:*" fzf-preview "ls --color $realpath"
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls -la --color=always $realpath'

autoload -U compinit && compinit

# ==========================================
# 4. HISTORIAL Y ATAJOS DE TECLADO
# ==========================================
bindkey -e
bindkey "^p" history-search-backwards
bindkey "^n" history-search-forward

HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# ==========================================
# 5. ALIAS
# ==========================================
alias ls="ls --color"
alias c="clear"
alias q="exit"
alias web="tmux-session"

# ==========================================
# 6. INTEGRACIONES DE APLICACIONES (Al final)
# ==========================================
# Ahora que el PATH está bien, podemos cargar Starship y FZF
eval "$(starship init zsh)"
eval "$(fzf --zsh)"

if command -v zoxide &>/dev/null; then
    eval "$(zoxide init --cmd cd zsh)"
fi

zinit cdreplay -q


# Load Angular CLI autocompletion.
source <(ng completion script)

export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin"

