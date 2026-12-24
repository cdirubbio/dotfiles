# Shell (required by .zshrc)
brew "starship"
brew "zoxide"
brew "yazi"
brew "go"

# Kubernetes
brew "kubernetes-cli"
brew "krew"
brew "kubectx" # kubectl ctx / kubectl ns
brew "skyhook-io/tap/radar", trusted: true # kubectl radar
brew "helm"
brew "k9s"
brew "cilium-cli"
brew "minikube"
brew "crane"
brew "fluxcd/tap/flux", trusted: true
brew "controlplaneio-fluxcd/tap/flux-operator", trusted: true

brew "awscli" unless File.exist?("/usr/local/bin/aws")
brew "eksctl"
brew "aws/tap/eks-node-viewer", trusted: true

# Secrets
brew "age"
brew "sops"
brew "gnupg"

# CLI utilities
brew "bash"
brew "gh"
brew "neovim"
brew "fzf"
brew "fd"
brew "jq"
brew "yq"
brew "tree"
brew "watch"
brew "htop"
brew "moreutils"
# Skipped if installed with opencode's own installer
brew "opencode" unless File.exist?(File.expand_path("~/.opencode/bin/opencode"))

# Mac apps
if OS.mac?
  cask "ghostty"
  cask "maccy"
end
