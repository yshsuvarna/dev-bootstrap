#!/usr/bin/env bash

install_github_cli() {
  if command_exists gh; then
    log_info "GitHub CLI already installed."
    return 0
  fi

  if [[ "$DB_PACKAGE_MANAGER" != "apt" ]]; then
    log_warn "Automatic GitHub CLI installation is implemented for apt only."
    return 0
  fi

  if [[ "${DB_DRY_RUN:-0}" == "1" ]]; then
    log_info "dry-run: install GitHub CLI apt repository and package"
    return 0
  fi

  local keyring="/etc/apt/keyrings/githubcli-archive-keyring.gpg"
  local list_file="/etc/apt/sources.list.d/github-cli.list"
  local arch
  local tmp_key
  local tmp_list

  arch="$(dpkg --print-architecture)"
  tmp_key="$(mktemp)"
  tmp_list="$(mktemp)"

  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg -o "$tmp_key"
  printf 'deb [arch=%s signed-by=%s] https://cli.github.com/packages stable main\n' "$arch" "$keyring" >"$tmp_list"

  db_sudo mkdir -p /etc/apt/keyrings
  db_sudo install -m 644 "$tmp_key" "$keyring"
  db_sudo install -m 644 "$tmp_list" "$list_file"
  rm -f "$tmp_key" "$tmp_list"

  db_sudo apt-get update
  db_sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y gh
}

configure_github_cli() {
  if command_exists gh; then
    log_info "GitHub CLI detected."
  else
    log_warn "GitHub CLI is not installed. Install instructions: https://github.com/cli/cli/blob/trunk/docs/install_linux.md"
  fi
}
