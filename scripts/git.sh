#!/usr/bin/env bash

configure_git() {
  if ! command_exists git; then
    log_warn "git is not installed; skipping Git configuration."
    return 0
  fi

  log_info "Configuring Git defaults without overwriting identity."
  git config --global init.defaultBranch >/dev/null 2>&1 || db_run git config --global init.defaultBranch main
  git config --global core.editor >/dev/null 2>&1 || db_run git config --global core.editor nvim
  git config --global pull.rebase >/dev/null 2>&1 || db_run git config --global pull.rebase false
  git config --global push.autoSetupRemote >/dev/null 2>&1 || db_run git config --global push.autoSetupRemote true

  if command_exists delta; then
    db_run git config --global core.pager "delta"
    db_run git config --global interactive.diffFilter "delta --color-only"
    db_run git config --global delta.navigate true
  fi

  if ! git config --global user.name >/dev/null 2>&1; then
    local name
    name="$(read_nonempty "Git user.name")"
    db_run git config --global user.name "$name"
  fi

  if ! git config --global user.email >/dev/null 2>&1; then
    local email
    email="$(read_nonempty "Git user.email")"
    db_run git config --global user.email "$email"
  fi
}

offer_ssh_key() {
  local ssh_dir="$HOME/.ssh"
  if compgen -G "$ssh_dir/id_*" >/dev/null 2>&1; then
    log_info "Existing SSH key material found; no key will be generated."
    return 0
  fi

  if db_confirm "No SSH key found. Generate an ed25519 key now?"; then
    local email
    email="$(git config --global user.email 2>/dev/null || true)"
    ensure_dir "$ssh_dir"
    chmod 700 "$ssh_dir"
    db_run ssh-keygen -t ed25519 -C "${email:-dev-bootstrap}" -f "$ssh_dir/id_ed25519"
  else
    log_info "Skipping SSH key generation."
  fi
}
