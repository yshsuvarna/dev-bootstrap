#!/usr/bin/env bash

if [[ -n "${DEV_BOOTSTRAP_COMMON_SH:-}" ]]; then
  return 0
fi
readonly DEV_BOOTSTRAP_COMMON_SH=1

set -Eeuo pipefail
IFS=$'\n\t'

DB_SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
DB_ROOT="$(cd -- "$DB_SCRIPT_DIR/.." && pwd -P)"
readonly DB_SCRIPT_DIR DB_ROOT

# shellcheck source=scripts/logging.sh
source "$DB_SCRIPT_DIR/logging.sh"

DB_OS_ID="unknown"
DB_OS_LIKE=""
DB_IS_WSL=0
DB_PACKAGE_MANAGER=""

on_error() {
  local exit_code=$?
  local line_no=${1:-unknown}
  log_error "Command failed at line ${line_no} with exit code ${exit_code}."
  exit "$exit_code"
}
trap 'on_error "$LINENO"' ERR

usage_common() {
  cat <<EOF
Usage: $0 [--help] [--dry-run] [--yes]

Options:
  --help     Show help.
  --dry-run  Print actions without changing the system.
  --yes      Assume yes for non-sensitive prompts.
EOF
}

db_parse_flags() {
  DB_DRY_RUN=0
  DB_ASSUME_YES=0
  while (($#)); do
    case "$1" in
      --help | -h)
        usage_common
        exit 0
        ;;
      --dry-run)
        DB_DRY_RUN=1
        ;;
      --yes | -y)
        DB_ASSUME_YES=1
        ;;
      *)
        log_error "Unknown option: $1"
        usage_common
        exit 2
        ;;
    esac
    shift
  done
  export DB_DRY_RUN DB_ASSUME_YES
}

db_detect_os() {
  if [[ -r /etc/os-release ]]; then
    # shellcheck disable=SC1091
    source /etc/os-release
    DB_OS_ID="${ID:-unknown}"
    DB_OS_LIKE="${ID_LIKE:-}"
  fi

  if grep -qiE '(microsoft|wsl)' /proc/version 2>/dev/null; then
    DB_IS_WSL=1
  fi

  if command -v apt-get >/dev/null 2>&1; then
    DB_PACKAGE_MANAGER="apt"
  elif command -v dnf >/dev/null 2>&1; then
    DB_PACKAGE_MANAGER="dnf"
  elif command -v pacman >/dev/null 2>&1; then
    DB_PACKAGE_MANAGER="pacman"
  elif command -v brew >/dev/null 2>&1; then
    DB_PACKAGE_MANAGER="brew"
  fi

  export DB_OS_ID DB_OS_LIKE DB_IS_WSL DB_PACKAGE_MANAGER
}

db_require_linux() {
  if [[ "$(uname -s)" != "Linux" ]]; then
    log_error "dev-bootstrap currently supports Linux and WSL. macOS support is planned."
    exit 1
  fi
}

db_confirm() {
  local prompt=$1
  if [[ "${DB_ASSUME_YES:-0}" == "1" ]]; then
    return 0
  fi
  read -r -p "$prompt [y/N] " reply
  [[ "$reply" =~ ^[Yy]$ ]]
}

db_run() {
  if [[ "${DB_DRY_RUN:-0}" == "1" ]]; then
    log_info "dry-run: $*"
    return 0
  fi
  "$@"
}

db_sudo() {
  if [[ ${EUID:-$(id -u)} -eq 0 ]]; then
    db_run "$@"
  else
    db_run sudo "$@"
  fi
}

db_is_ubuntu_like() {
  [[ "$DB_OS_ID" == "ubuntu" || "$DB_OS_LIKE" == *"ubuntu"* || "$DB_OS_LIKE" == *"debian"* ]]
}

db_print_context() {
  log_info "OS: ${DB_OS_ID} (${DB_OS_LIKE:-no ID_LIKE})"
  if [[ "$DB_IS_WSL" == "1" ]]; then
    log_info "WSL detected."
  fi
  log_info "Package manager: ${DB_PACKAGE_MANAGER:-none detected}"
}
