eval "$(starship init zsh)"

# Definir el directorio para alojar zinit y los plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Descargar zinit si no existe
if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Recargar/cargar zinit
source "${ZINIT_HOME}/zinit.zsh"

# Añadir plugins de zsh
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Añadir snippets
zinit snippet OMZP::git

# Cargar autocompletado
autoload -U compinit && compinit


if command -v zoxide &>/dev/null; then
    eval "$(zoxide init --cmd cd zsh)"
fi

zinit cdreplay -q

# Atajos de teclado
bindkey -e
bindkey "^p" history-search-backwards
bindkey "^n" history-search-forward

# Historial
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

# Estilo del autocompletado
zstyle ":completion:*" matcher-list "m:{a-z}={A-Za-z}"
zstyle ":completion:*" list-colors "${(s.:.)LS_COLORS}"
zstyle ":completion:*" menu no
zstyle ":fzf-tab:complete:cd:*" fzf-preview "ls --color $realpath"
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls -la --color=always $realpath'

# Alias
alias ls="ls --color"
alias c="clear"
alias q="exit"
alias web="tmux-session"

# Integraciones del shell
eval "$(fzf --zsh)"

export PATH="$HOME/scripts:$PATH"
export PATH=$PATH:/usr/local/go/bin

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH
export EDITOR="nvim"
if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
    export MOZ_ENABLE_WAYLAND=1
fi
