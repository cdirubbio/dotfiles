#!/bin/bash
# Bootstrap: curl -fsSL https://config.dirubbio.com | bash
# Clones (or updates) the dotfiles repo, then runs `make setup`.
set -euo pipefail

REPO="https://github.com/cdirubbio/dotfiles.git"
DIR="${DOTFILES_DIR:-$HOME/Documents/dotfiles}"

# git and make come from the Xcode Command Line Tools
prereqs_macos() {
    if ! xcode-select -p >/dev/null 2>&1; then
        xcode-select --install || true
        echo "Finish installing the Command Line Tools, then run this again." >&2
        exit 1
    fi
}

# zsh, plus what Homebrew needs: https://docs.brew.sh/Homebrew-on-Linux
prereqs_linux() {
    local cmd missing="" sudo="sudo"

    if [ "$(id -u)" -eq 0 ]; then
        sudo=""
        # Homebrew only allows root inside containers
        if [ ! -f /.dockerenv ] && [ ! -f /run/.containerenv ]; then
            echo "Homebrew refuses to run as root. Run this as a normal user with sudo." >&2
            exit 1
        fi
    fi

    for cmd in git make gcc curl file ps zsh; do
        command -v "$cmd" >/dev/null || missing="$missing $cmd"
    done
    [ -n "$missing" ] || return 0
    echo "Installing prerequisites (missing:$missing)"

    # </dev/null keeps package managers from reading this script off stdin
    if command -v apt-get >/dev/null; then
        $sudo apt-get update </dev/null
        $sudo env DEBIAN_FRONTEND=noninteractive \
            apt-get install -y build-essential procps curl file git zsh </dev/null
    elif command -v dnf >/dev/null; then
        $sudo dnf install -y gcc make procps-ng curl file git zsh </dev/null
    elif command -v pacman >/dev/null; then
        # -Syu because Arch does not support partial upgrades
        $sudo pacman -Syu --needed --noconfirm base-devel procps-ng curl file git zsh </dev/null
    else
        echo "No supported package manager (apt, dnf, pacman). Install these first:$missing" >&2
        exit 1
    fi
}

# Wrapped in a function so a partially downloaded script does nothing.
main() {
    case "$(uname -s)" in
        Darwin) prereqs_macos ;;
        Linux)  prereqs_linux ;;
        *)      echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
    esac

    if [ -d "$DIR/.git" ]; then
        git -C "$DIR" pull --ff-only
    else
        mkdir -p "$(dirname "$DIR")"
        git clone "$REPO" "$DIR"
    fi

    # When piped into bash, stdin is this script; Homebrew needs the terminal
    # to ask for a password.
    if (exec </dev/tty) 2>/dev/null; then
        make -C "$DIR" setup </dev/tty
    else
        make -C "$DIR" setup
    fi

    case "${SHELL:-}" in
        */zsh) ;;
        *) echo "Your login shell is not zsh. To switch: chsh -s $(command -v zsh)" ;;
    esac
}

main "$@"
