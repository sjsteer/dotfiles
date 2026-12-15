# ~/.zshrc: interactive shell config (managed in ~/dotfiles)

# ---------- History ----------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups hist_reduce_blanks

# ---------- Completion ----------
# HOMEBREW_PREFIX is set by `brew shellenv` in .zprofile
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  FPATH="$HOMEBREW_PREFIX/share/zsh-completions:$HOMEBREW_PREFIX/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                          # arrow-key menu on Tab
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'      # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ---------- Node (fnm): auto-switches version on cd if .nvmrc/.node-version exists ----------
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"

# ---------- fzf (Ctrl-R history, Ctrl-T files, Alt-C cd) ----------
command -v fzf >/dev/null && source <(fzf --zsh)

# ---------- Prompt ----------
command -v starship >/dev/null && eval "$(starship init zsh)"

# ---------- Plugins (keep syntax-highlighting last) ----------
[[ -r "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] &&
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -r "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] &&
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# ---------- Machine-specific overrides (not in git) ----------
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local
