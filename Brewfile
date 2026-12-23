# Shayne's Brew File

# Usage:  brew bundle --file=~/Brewfile
# Check:  brew bundle check --file=~/Brewfile
# Prune anything not listed:  brew bundle cleanup --file=~/Brewfile --force

# ---------- Core CLI ----------
brew "git"
brew "gh"
brew "jq"
brew "wget"
brew "ollama"

# ---------- Shell ----------
brew "zsh-completions"          # extra tab-completion definitions
brew "zsh-autosuggestions"      # grey "ghost text" suggestions from history (→ to accept)
brew "zsh-syntax-highlighting"  # colours commands green/red as you type
brew "fzf"                      # fuzzy Ctrl-R history, Ctrl-T file picker
brew "starship"                 # fast prompt: git status, language versions, etc.

# ---------- Fonts ----------
cask "font-jetbrains-mono-nerd-font"   # icons for starship; set in iTerm2 > Profiles > Text

# ---------- Containers & Kubernetes ----------
cask "orbstack"                  # Docker + local Kubernetes
brew "kubernetes-cli"            # kubectl (OrbStack bundles an older one)
brew "helm"                      # install/manage charts
brew "k9s"                       # full-screen cluster UI
brew "kubectx"                   # kubectx / kubens: switch cluster / namespace
brew "stern"                     # tail logs from many pods at once

# ---------- Azure ----------
tap "azure/bicep"
tap "azure/functions"
tap "azure/kubelogin"
tap "hashicorp/tap"
cask "azure-cli"                         # az: login, manage resources
brew "azure-dev"                         # azd: Azure Developer CLI: `azd up`
brew "azure/kubelogin/kubelogin"         # Entra ID login for AKS (not the core "kubelogin")
brew "azcopy"                            # fast bulk copy to/from Storage
brew "azure/bicep/bicep"                 # Bicep IaC
brew "hashicorp/tap/terraform"           # Terraform IaC
brew "azure/functions/azure-functions-core-tools@4"  # run Functions locally: `func start`
cask "microsoft-azure-storage-explorer"  # GUI for blobs/queues/tables

# ---------- Languages ----------
brew "uv"                # Python: then `uv python install 3.12`
brew "fnm"               # Node:   then `fnm install --lts`

# ---------- Apps ----------
cask "visual-studio-code"
cask "claude-code"
cask "t3-code"                   # T3 Code: minimal GUI for AI code agents
cask "iterm2"
cask "vorssaint"
