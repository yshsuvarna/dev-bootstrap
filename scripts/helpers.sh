#!/usr/bin/env bash

if [[ -n "${DEV_BOOTSTRAP_HELPERS_SH:-}" ]]; then
  return 0
fi
readonly DEV_BOOTSTRAP_HELPERS_SH=1

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

ensure_dir() {
  local dir=$1
  [[ -d "$dir" ]] || db_run mkdir -p "$dir"
}

backup_path() {
  local path=$1
  if [[ -e "$path" && ! -L "$path" ]]; then
    local backup="${path}.backup.$(date +%Y%m%d%H%M%S)"
    log_warn "Preserving existing $path as $backup"
    db_run mv "$path" "$backup"
  fi
}

safe_symlink() {
  local source=$1
  local target=$2
  ensure_dir "$(dirname -- "$target")"

  if [[ -L "$target" ]]; then
    local current
    current="$(readlink -- "$target")"
    if [[ "$current" == "$source" ]]; then
      log_info "Symlink already exists: $target"
      return 0
    fi
    log_warn "Replacing symlink $target -> $current"
    db_run rm -- "$target"
  fi

  backup_path "$target"
  db_run ln -s "$source" "$target"
  log_success "Linked $target"
}

append_line_once() {
  local file=$1
  local line=$2
  ensure_dir "$(dirname -- "$file")"
  touch "$file"
  if ! grep -Fxq -- "$line" "$file"; then
    printf '%s\n' "$line" >>"$file"
  fi
}

read_nonempty() {
  local prompt=$1
  local value=""
  while [[ -z "$value" ]]; do
    read -r -p "$prompt: " value
  done
  printf '%s\n' "$value"
}

clone_or_update() {
  local repo=$1
  local dest=$2
  if [[ -d "$dest/.git" ]]; then
    log_info "Updating $(basename -- "$dest")"
    db_run git -C "$dest" pull --ff-only
  else
    ensure_dir "$(dirname -- "$dest")"
    db_run git clone --depth=1 "$repo" "$dest"
  fi
}
