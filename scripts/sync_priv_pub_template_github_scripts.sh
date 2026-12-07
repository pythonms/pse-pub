#!/usr/bin/env bash
# Copy documented .github/scripts from this repo into a priv-pub-template checkout.
#
# Usage:
#   ./scripts/sync_priv_pub_template_github_scripts.sh /path/to/priv-pub-template
#   PRIV_PUB_TEMPLATE_ROOT=../priv-pub-template ./scripts/sync_priv_pub_template_github_scripts.sh
#
# After rsync, review and commit in the template repo:
#   git -C "$TARGET" diff .github/scripts
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-${PRIV_PUB_TEMPLATE_ROOT:-}}"

if [ -z "$TARGET" ]; then
  echo "Usage: $0 <priv-pub-template-root>" >&2
  echo "   or set PRIV_PUB_TEMPLATE_ROOT" >&2
  exit 1
fi

if [ ! -d "$TARGET/.git" ] && [ ! -d "$TARGET/.github" ]; then
  echo "Target does not look like priv-pub-template: $TARGET" >&2
  exit 1
fi

mkdir -p "$TARGET/.github/scripts"
rsync -a \
  "$ROOT/.github/scripts/bump_main_version.py" \
  "$ROOT/.github/scripts/build_promote_pr.py" \
  "$ROOT/.github/scripts/sync_main_into_dev.sh" \
  "$TARGET/.github/scripts/"

chmod +x "$TARGET/.github/scripts/sync_main_into_dev.sh"
echo "Synced .github/scripts → $TARGET/.github/scripts"