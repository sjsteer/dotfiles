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

Settings are symlinked (see the table above). Extensions are `vscode "publisher.name"` lines in `Brewfile`, installed by `brew bundle`.

To save an existing Mac's setup, run this once:

```sh
cd ~/dotfiles
mkdir -p vscode
cp -i ~/Library/Application\ Support/Code/User/settings.json vscode/settings.json
(echo; echo "# VS Code extensions"; code --list-extensions | sed 's/.*/vscode "&"/') >> Brewfile
./install.sh
```

Check `vscode/settings.json` for tokens before committing. Turn off Settings and Extensions in VS Code's Settings Sync so it doesn't compete with this repo.

Newly installed extensions aren't added automatically: add a `vscode` line to `Brewfile` for each one you want to keep.
