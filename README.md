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

## Per-machine settings (never committed)

- `~/.gitconfig.local`: git email (personal vs work)
- `~/.zshrc.local`: aliases, env vars or secrets for this machine only

## Adding a tool

Add it to `Brewfile` first, then run `brew bundle --file=~/Brewfile`, then commit.
