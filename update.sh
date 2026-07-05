#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=scripts/common.sh
source "$ROOT/scripts/common.sh"
# shellcheck source=scripts/helpers.sh
source "$ROOT/scripts/helpers.sh"

usage_common() {
  cat <<EOF
Usage: ./update.sh [--help] [--dry-run] [--yes]

Update the dev-bootstrap checkout and rerun install.
EOF
}

main() {
  db_parse_flags "$@"
  if [[ -d "$ROOT/.git" ]]; then
    log_info "Updating repository."
    db_run git -C "$ROOT" pull --ff-only
  else
    log_warn "This directory is not a Git checkout; skipping pull."
  fi

  local install_args=()
  [[ "${DB_DRY_RUN:-0}" == "1" ]] && install_args+=(--dry-run)
  [[ "${DB_ASSUME_YES:-0}" == "1" ]] && install_args+=(--yes)
  "$ROOT/install.sh" "${install_args[@]}"
}

main "$@"
