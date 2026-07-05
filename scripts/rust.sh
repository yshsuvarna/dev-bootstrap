#!/usr/bin/env bash

configure_rust() {
  if command_exists cargo; then
    log_info "cargo detected; installing cargo tools."
    local package
    while IFS= read -r package; do
      [[ -z "$package" || "$package" =~ ^# ]] && continue
      if cargo install --list | grep -q "^${package} "; then
        log_info "cargo package already installed: $package"
      else
        db_run cargo install "$package"
      fi
    done <"$DB_ROOT/packages/cargo.txt"
  else
    log_warn "cargo not found; skipping Rust tooling."
  fi
}
