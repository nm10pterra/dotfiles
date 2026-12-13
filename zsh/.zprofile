
# ====================
# Homebrew
# ====================

if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ====================
# Path
# ====================

typeset -U path PATH
export PATH="$HOME/.local/bin:$PATH"
