SHELL := /bin/bash

DOTFILES := $(CURDIR)
BIN_DIR  := $(HOME)/.local/bin
PLUGINS  := $(wildcard kubectl-*)

# A fresh Homebrew install is not on PATH yet, so cover every default prefix
# (Apple Silicon, Intel, Linux).
export PATH := /opt/homebrew/bin:/usr/local/bin:/home/linuxbrew/.linuxbrew/bin:$(HOME)/.krew/bin:$(PATH)

.DEFAULT_GOAL := help
.PHONY: help setup brew packages krew plugins link

help: ## Show available targets
	@awk -F ':.*## ' '/^[a-z]+:.*## / {printf "  %-10s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: ## Install everything and link the dotfiles
	@$(MAKE) brew
	@$(MAKE) packages
	@$(MAKE) krew
	@$(MAKE) plugins
	@$(MAKE) link
	@echo "Done. Open a new shell or run: exec zsh"

brew: ## Install Homebrew if missing
	@command -v brew >/dev/null || \
		/bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

packages: ## Install the Brewfile (does not upgrade existing packages)
	brew bundle install --no-upgrade --file="$(DOTFILES)/Brewfile"

krew: ## Install the plugins in krew-plugins.txt
	kubectl krew update
	kubectl krew install < "$(DOTFILES)/krew-plugins.txt"

plugins: ## Link this repo's kubectl-* plugins into ~/.local/bin
	@mkdir -p "$(BIN_DIR)"
	@for p in $(PLUGINS); do \
		chmod +x "$(DOTFILES)/$$p" && \
		ln -sfn "$(DOTFILES)/$$p" "$(BIN_DIR)/$$p" && \
		echo "linked $(BIN_DIR)/$$p" || exit 1; \
	done

link: ## Link ~/.zshrc, backing up any existing file
	@src="$(DOTFILES)/.zshrc"; dst="$(HOME)/.zshrc"; \
	if [ "$$(readlink "$$dst")" = "$$src" ]; then echo "$$dst already linked"; exit 0; fi; \
	if [ -e "$$dst" ] || [ -L "$$dst" ]; then \
		backup="$$dst.backup.$$(date +%Y%m%d%H%M%S)"; \
		mv "$$dst" "$$backup" && echo "backed up $$dst to $$backup" || exit 1; \
	fi; \
	ln -s "$$src" "$$dst" && echo "linked $$dst"
