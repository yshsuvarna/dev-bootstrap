#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=scripts/common.sh
source "$ROOT/scripts/common.sh"
# shellcheck source=scripts/helpers.sh
source "$ROOT/scripts/helpers.sh"
# shellcheck source=scripts/git.sh
source "$ROOT/scripts/git.sh"
# shellcheck source=scripts/symlinks.sh
source "$ROOT/scripts/symlinks.sh"

usage_common() {
  cat <<EOF
Usage: ./bootstrap.sh [--help] [--dry-run] [--yes]

Apply user-level configuration and symlinks without installing packages.
EOF
}

main() {
  db_parse_flags "$@"
  db_detect_os
  configure_git
  create_config_symlinks
  log_success "Bootstrap configuration applied."
}

main "$@"
