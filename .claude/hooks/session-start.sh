#!/bin/bash
set -euo pipefail

# Only run in remote (web) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Setting up claude-code session environment..."

# Install gh CLI if not present
if ! command -v gh &>/dev/null; then
  echo "Installing gh CLI..."
  apt-get install -y gh
else
  echo "gh CLI already available: $(gh --version | head -1)"
fi

# Ensure bun is available
if ! command -v bun &>/dev/null; then
  echo "Installing bun..."
  curl -fsSL https://bun.sh/install | bash
  export PATH="$HOME/.bun/bin:$PATH"
else
  echo "bun already available: $(bun --version)"
fi

echo "Session environment ready."
