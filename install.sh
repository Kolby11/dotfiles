#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
case "${1:-}" in
  '') exec "$repo_dir/stow-manager/.local/bin/dotfiles" apply ;;
  --upstream) exec "$repo_dir/stow-manager/.local/bin/dotfiles" upstream-update ;;
  *) printf 'Usage: %s [--upstream]\n' "$0" >&2; exit 2 ;;
esac
