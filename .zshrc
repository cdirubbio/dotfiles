# Homebrew (Apple Silicon, Intel or Linux); must come first so the tools below are found
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [ -x "$brew_bin" ] && eval "$("$brew_bin" shellenv)" && break
done
unset brew_bin

autoload -Uz compinit
compinit


# No mo cluade
alias claude='codex'

kenter() {
    if [ -z "$1" ]; then
        echo "Usage: kenter <node-name>"
        return 1
    fi
    kubectl debug node/$1 --image=public.ecr.aws/amazonlinux/amazonlinux:2023 --profile=sysadmin -it
}

function yy() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}


# Kubernetes Aliases
alias k='kubectl'
alias kctx='kubectx'
alias kns='kubens'
alias kg='kubectl get'
alias kd='kubectl describe'
alias kgp='kubectl get pods'
alias kgn='kubectl get nodes'
alias kgs='kubectl get services'
alias kgd='kubectl get deployments'
alias kdp='kubectl describe pod'
alias kdn='kubectl describe node'
alias kds='kubectl describe service'
alias kdd='kubectl describe deployment'
alias kl='kubectl logs'
alias klf='kubectl logs -f'
alias kex='kubectl exec -it'
alias kdel='kubectl delete'
alias krollout='kubectl rollout'
alias krolloutr='kubectl rollout restart'
alias krollouts='kubectl rollout status'

# Kubernetes Context Management
alias kcuc='kubectl config use-context'
alias kcgc='kubectl config get-contexts'
alias kccc='kubectl config current-context'
alias kk='kubectl -n kube-system'
alias kkgp='kubectl -n kube-system get pods'
alias kkgs='kubectl -n kube-system get services'
alias kkgd='kubectl -n kube-system get deployments'
alias kkdp='kubectl -n kube-system describe pod'
alias kkds='kubectl -n kube-system describe service'
alias kkdd='kubectl -n kube-system describe deployment'
alias kkl='kubectl -n kube-system logs'
alias kklf='kubectl -n kube-system logs -f'
alias kkex='kubectl -n kube-system exec -it'
alias kkdel='kubectl -n kube-system delete'
alias ls='ls --color=always'

# Pod Management
alias kgpw='kubectl get pods -o wide'
alias kgpall='kubectl get pods --all-namespaces'
alias kgpwatch='kubectl get pods -w'

# Kubernetes System Pods
alias ksys='kubectl --namespace kube-system'
alias kgsys='kubectl get --namespace kube-system'


# Useful Functions
export AWS_DEFAULT_REGION='us-east-1'
export AWS_REGION='us-east-1'

eval "$(zoxide init zsh)"

eval "$(starship init zsh)"
. <(flux completion zsh)
alias python=python3

export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"
export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$HOME/.local/bin:$PATH"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"
