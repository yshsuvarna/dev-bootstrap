#!/usr/bin/env bash

configure_node() {
  if command_exists npm; then
    log_info "npm detected; installing global npm tools."
    local package
    while IFS= read -r package; do
      [[ -z "$package" || "$package" =~ ^# ]] && continue
      if npm list -g --depth=0 "$package" >/dev/null 2>&1; then
        log_info "npm package already installed: $package"
      else
        db_run npm install -g "$package"
      fi
    done <"$DB_ROOT/packages/npm.txt"
  else
    log_warn "npm not found; skipping Node tooling."
  fi
}
