# ====================
# Shell Settings
# ====================

export EDITOR="vim"
export VISUAL="$EDITOR"

bindkey -e

setopt AUTO_CD
setopt INTERACTIVE_COMMENTS


# ====================
# History
# ====================

HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=50000

setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY
setopt HIST_SAVE_NO_DUPS


# ====================
# Completion
# ====================

autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'


# ====================
# Aliases
# ====================

alias ll='ls -lah'


# ====================
# Node Version Manager
# ====================

export NVM_DIR="$HOME/.nvm"

if [[ -n "$HOMEBREW_PREFIX" ]]; then
    if [[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ]]; then
        source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
    fi
fi

# ====================
# CLI Integrations
# ====================

# Fuzzy Finder
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# Zoxide
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi


# ====================
# Plugins
# ====================

if [[ -n "$HOMEBREW_PREFIX" ]]; then
    # Autosuggetion
    if [[ -r "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
        source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    fi

    #Syntax highlight
    if [[ -r "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
        source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
    fi
fi


# ====================
# pnpm
# ====================

export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
