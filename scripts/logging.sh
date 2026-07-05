#!/usr/bin/env bash

if [[ -n "${DEV_BOOTSTRAP_LOGGING_SH:-}" ]]; then
  return 0
fi
readonly DEV_BOOTSTRAP_LOGGING_SH=1

if [[ -t 1 && "${NO_COLOR:-}" != "1" ]]; then
  readonly DB_COLOR_RESET=$'\033[0m'
  readonly DB_COLOR_BLUE=$'\033[34m'
  readonly DB_COLOR_YELLOW=$'\033[33m'
  readonly DB_COLOR_RED=$'\033[31m'
  readonly DB_COLOR_GREEN=$'\033[32m'
else
  readonly DB_COLOR_RESET=""
  readonly DB_COLOR_BLUE=""
  readonly DB_COLOR_YELLOW=""
  readonly DB_COLOR_RED=""
  readonly DB_COLOR_GREEN=""
fi

log_info() {
  printf '%s[INFO]%s %s\n' "$DB_COLOR_BLUE" "$DB_COLOR_RESET" "$*"
}

log_warn() {
  printf '%s[WARN]%s %s\n' "$DB_COLOR_YELLOW" "$DB_COLOR_RESET" "$*" >&2
}

log_error() {
  printf '%s[ERROR]%s %s\n' "$DB_COLOR_RED" "$DB_COLOR_RESET" "$*" >&2
}

log_success() {
  printf '%s[SUCCESS]%s %s\n' "$DB_COLOR_GREEN" "$DB_COLOR_RESET" "$*"
}

doctor_pass() {
  printf '%s[PASS]%s %s\n' "$DB_COLOR_GREEN" "$DB_COLOR_RESET" "$*"
}

doctor_fail() {
  printf '%s[FAIL]%s %s\n' "$DB_COLOR_RED" "$DB_COLOR_RESET" "$*"
}

doctor_warn() {
  printf '%s[WARN]%s %s\n' "$DB_COLOR_YELLOW" "$DB_COLOR_RESET" "$*"
}
