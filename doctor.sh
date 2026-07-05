#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=scripts/common.sh
source "$ROOT/scripts/common.sh"
# shellcheck source=scripts/helpers.sh
source "$ROOT/scripts/helpers.sh"
# shellcheck source=scripts/fonts.sh
source "$ROOT/scripts/fonts.sh"
# shellcheck source=scripts/networking.sh
source "$ROOT/scripts/networking.sh"

usage_common() {
  cat <<EOF
Usage: ./doctor.sh [--help]

Validate a dev-bootstrap environment.
EOF
}

check_command() {
  local name=$1
  local command_name=${2:-$1}
  if command_exists "$command_name"; then
    doctor_pass "$name"
  else
    doctor_fail "$name missing"
    DB_DOCTOR_FAILURES=$((DB_DOCTOR_FAILURES + 1))
  fi
}

check_powerlevel10k() {
  if [[ -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]]; then
    doctor_pass "Powerlevel10k"
  else
    doctor_fail "Powerlevel10k missing"
    DB_DOCTOR_FAILURES=$((DB_DOCTOR_FAILURES + 1))
  fi
}

main() {
  if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
    usage_common
    exit 0
  fi

  DB_DOCTOR_FAILURES=0
  db_detect_os
  db_print_context

  check_command "Git" git
  check_command "Zsh" zsh
  check_powerlevel10k
  check_nerd_font
  check_command "tmux" tmux
  check_command "Docker" docker
  check_command "GitHub CLI" gh
  check_command "Python" python3
  check_command "Rust" rustc
  check_command "Go" go
  check_command "Node" node
  check_command "Java" java
  check_networking_tools || DB_DOCTOR_FAILURES=$((DB_DOCTOR_FAILURES + $?))

  if ((DB_DOCTOR_FAILURES > 0)); then
    log_error "Doctor found $DB_DOCTOR_FAILURES missing required component(s)."
    exit 1
  fi
  log_success "Doctor checks passed."
}

main "$@"
