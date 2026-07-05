#!/usr/bin/env bash

install_apt_packages() {
  local package_file="$DB_ROOT/packages/apt.txt"
  if [[ "$DB_PACKAGE_MANAGER" != "apt" ]]; then
    log_warn "Only apt installation is implemented today. Detected: ${DB_PACKAGE_MANAGER:-none}"
    return 0
  fi

  log_info "Updating apt metadata."
  db_sudo apt-get update

  local packages=()
  while IFS= read -r package; do
    [[ -z "$package" || "$package" =~ ^# ]] && continue
    packages+=("$package")
  done <"$package_file"

  local available=()
  local missing=()
  local package
  for package in "${packages[@]}"; do
    if apt-cache show "$package" >/dev/null 2>&1; then
      available+=("$package")
    else
      missing+=("$package")
    fi
  done

  if ((${#missing[@]})); then
    log_warn "Unavailable apt packages skipped: ${missing[*]}"
  fi

  if ((${#available[@]})); then
    log_info "Installing apt packages."
    db_sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y "${available[@]}"
  fi
}

install_package_manifests() {
  install_apt_packages
}
