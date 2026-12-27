
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# Keep last: macOS (/etc/zprofile) and Homebrew put their own paths ahead of .zshenv's
typeset -U path PATH
export PATH="$HOME/.local/bin:$PATH"
