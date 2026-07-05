#!/usr/bin/env bash

configure_python() {
  if command_exists pipx; then
    db_run pipx ensurepath
    install_pipx_packages
  fi
}

install_pipx_packages() {
  local package_file="$DB_ROOT/packages/pipx.txt"
  while IFS= read -r package; do
    [[ -z "$package" || "$package" =~ ^# ]] && continue
    if pipx list 2>/dev/null | grep -q "package ${package} "; then
      log_info "pipx package already installed: $package"
    else
      db_run pipx install "$package"
    fi
  done <"$package_file"
}
