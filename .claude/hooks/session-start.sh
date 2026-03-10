#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code on the web sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

REPO_URL="https://github.com/roffletech/havard-homepage.git"
REPO_DIR="${CLAUDE_PROJECT_DIR}/havard-homepage"

# Clone the private repo if it hasn't been cloned yet
if [ ! -d "$REPO_DIR/.git" ]; then
  echo "Cloning roffletech/havard-homepage..."
  git clone "$REPO_URL" "$REPO_DIR"
else
  echo "Repo already cloned, fetching latest..."
  git -C "$REPO_DIR" fetch origin
fi

# Fetch PR #1 branch and check it out
echo "Checking out PR #1 branch (feat/legendary-website)..."
git -C "$REPO_DIR" checkout feat/legendary-website 2>/dev/null || \
  git -C "$REPO_DIR" checkout -b feat/legendary-website origin/feat/legendary-website

echo "Private repo access configured. havard-homepage is ready at: $REPO_DIR"
