# dotfiles

My Mac setup: Homebrew packages, zsh, git and iTerm2.

## New machine

```sh
xcode-select --install   # git, if not already there
git clone https://github.com/sjsteer/dotfiles ~/dotfiles
~/dotfiles/install.sh
git config --file ~/.gitconfig.local user.email you@example.com
```

`install.sh` symlinks the files below into `~`, so editing either copy changes the repo.

| Repo file        | Linked to      |
| ---------------- | -------------- |
| `Brewfile`       | `~/Brewfile`   |
| `zsh/.zshrc`     | `~/.zshrc`     |
| `zsh/.zprofile`  | `~/.zprofile`  |
| `zsh/.zshenv`    | `~/.zshenv`    |
| `git/.gitconfig` | `~/.gitconfig` |
| `starship/starship.toml` | `~/.config/starship.toml` |
| `vscode/settings.json` | `~/Library/Application Support/Code/User/settings.json` |

## Per-machine settings (never committed)

- `~/.gitconfig.local`: git email (personal vs work)
- `~/.zshrc.local`: aliases, env vars or secrets for this machine only

## Adding a tool

Add it to `Brewfile` first, then run `brew bundle --file=~/Brewfile`, then commit.

## VS Code

Just use VS Code as normal, then commit what changed:

- **Settings** are symlinked (see the table above).
- **Extensions** are listed in `vscode/extensions.txt`. Installing or uninstalling one in VS Code updates the list automatically: `install.sh` sets up a macOS background job (`vscode/extensions.sh watch`) that does it. On a new Mac, `install.sh` installs everything in the list.

To save an existing Mac's setup, run this once. `install.sh` creates the extension list itself:

```sh
cd ~/dotfiles
mkdir -p vscode
cp -i ~/Library/Application\ Support/Code/User/settings.json vscode/settings.json
./install.sh
```

Check `vscode/settings.json` for tokens before committing. Turn off Settings and Extensions in VS Code's Settings Sync so it doesn't compete with this repo.

With more than one Mac, run `install.sh` after pulling, before changing extensions. The list always mirrors the Mac you're on, so it would otherwise drop ones you haven't installed there yet. `install.sh` adds missing extensions but doesn't uninstall any.
