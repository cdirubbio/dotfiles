# dotfiles

My zsh config, kubectl plugins and CLI tools for macOS.

```sh
git clone https://github.com/cdirubbio/dotfiles.git
cd dotfiles
make setup
```

`make setup` is safe to re-run. It installs Homebrew if missing, then the packages and plugins below, and symlinks `~/.zshrc` to this repo (an existing file is backed up first). Keep the clone where it is, since the links point into it. Run `make` to list the individual steps.

| File | Contents |
| --- | --- |
| `.zshrc` | Shell config and kubectl aliases |
| `Brewfile` | Homebrew packages, including the `ctx`, `ns` and `radar` kubectl plugins |
| `krew-plugins.txt` | kubectl plugins installed with krew, one per line |
| `kubectl-enter` | `kubectl enter <node>`: debug shell on a node |
| `kubectl-ekslogs` | `kubectl ekslogs <node>...`: download EKS node log bundles |
