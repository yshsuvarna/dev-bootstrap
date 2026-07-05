#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=scripts/common.sh
source "$ROOT/scripts/common.sh"
# shellcheck source=scripts/helpers.sh
source "$ROOT/scripts/helpers.sh"
# shellcheck source=scripts/symlinks.sh
source "$ROOT/scripts/symlinks.sh"

usage_common() {
  cat <<EOF
Usage: ./uninstall.sh [--help] [--dry-run]

Remove dev-bootstrap-managed symlinks. Packages and user data are preserved.
EOF
}

main() {
  db_parse_flags "$@"
  remove_config_symlinks
  log_success "dev-bootstrap-managed symlinks removed."
}

main "$@"
