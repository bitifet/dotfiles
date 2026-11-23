#!/usr/bin/env bash
# npm global packages (agentp, carlino, qrcat, etc.)
# Run this whenever you install a new Node version via nvm.

CATEGORY="npm-globals"
DESCRIPTION="npm global packages (agentp, carlino, qrcat)"

install() {
    # Load nvm if available
    if [ -s "$HOME/.nvm/nvm.sh" ]; then
        set +eu
        . "$HOME/.nvm/nvm.sh"
        set -eu
    fi

    if ! command -v npm &>/dev/null; then
        err "npm not found. Install Node.js first (40-node.sh)."
        return 1
    fi

    npm install -g agentp
    npm install -g carlino
    npm install -g qrcat
    ok "Global npm packages installed"
}
