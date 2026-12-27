#!/usr/bin/env bash
# Set up a Mac from this repo. Safe to re-run.
#   git clone https://github.com/sjsteer/dotfiles ~/dotfiles && ~/dotfiles/install.sh
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Symlink $DOTFILES/$1 -> ~/$2, backing up any real file already there.
link() {
  local src="$DOTFILES/$1" dest="$HOME/$2"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "$dest.backup.$(date +%Y%m%d%H%M%S)"
    echo "  backed up existing $dest"
  fi
  ln -sfn "$src" "$dest"
  echo "  linked ~/$2"
}

echo "==> Homebrew"
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "==> Symlinks"
link Brewfile        Brewfile
link zsh/.zshrc      .zshrc
link zsh/.zprofile   .zprofile
link zsh/.zshenv     .zshenv
link git/.gitconfig  .gitconfig
mkdir -p "$HOME/.config"
link starship/starship.toml .config/starship.toml
if [[ -f "$DOTFILES/vscode/settings.json" ]]; then
  mkdir -p "$HOME/Library/Application Support/Code/User"
  link vscode/settings.json "Library/Application Support/Code/User/settings.json"
else
  echo "  no saved VS Code settings yet: skipping"
fi

echo "==> Trust third-party taps used in the Brewfile"
for tap in azure/bicep azure/functions azure/kubelogin hashicorp/tap; do
  brew tap "$tap"
  brew trust "$tap"
done

echo "==> brew bundle"
brew bundle --file="$DOTFILES/Brewfile"

echo "==> VS Code extensions"
EXTENSIONS="$DOTFILES/vscode/extensions.sh"
# Pause the watcher so it can't save a half-installed list.
"$EXTENSIONS" unwatch
if [[ -f "$DOTFILES/vscode/extensions.txt" ]]; then
  if "$EXTENSIONS" install; then
    "$EXTENSIONS" watch
  else
    echo "  !! some extensions failed to install, so changes are not being saved to extensions.txt."
    echo "     Fix or remove them in vscode/extensions.txt, then re-run install.sh."
  fi
else
  "$EXTENSIONS" save
  "$EXTENSIONS" watch
fi

echo "==> iTerm2: load settings from $DOTFILES/iterm2"
if [[ -f "$DOTFILES/iterm2/com.googlecode.iterm2.plist" ]]; then
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES/iterm2"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
else
  echo "  no saved iTerm2 settings yet: skipping"
fi

if [[ ! -f "$HOME/.gitconfig.local" ]]; then
  echo
  echo "!! Set this machine's git email:"
  echo "   git config --file ~/.gitconfig.local user.email you@example.com"
fi

echo
echo "Done. Open a new terminal tab to pick up the shell changes."
