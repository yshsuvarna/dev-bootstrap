#!/usr/bin/env bash

create_config_symlinks() {
  safe_symlink "$DB_ROOT/configs/zsh/.zshrc" "$HOME/.zshrc"
  safe_symlink "$DB_ROOT/configs/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
  safe_symlink "$DB_ROOT/configs/tmux/.tmux.conf" "$HOME/.tmux.conf"
  safe_symlink "$DB_ROOT/configs/nvim/init.lua" "$HOME/.config/nvim/init.lua"
  safe_symlink "$DB_ROOT/configs/btop/btop.conf" "$HOME/.config/btop/btop.conf"
}

remove_config_symlinks() {
  local targets=(
    "$HOME/.zshrc"
    "$HOME/.p10k.zsh"
    "$HOME/.tmux.conf"
    "$HOME/.config/nvim/init.lua"
    "$HOME/.config/btop/btop.conf"
  )
  local target
  for target in "${targets[@]}"; do
    if [[ -L "$target" ]]; then
      local current
      current="$(readlink -- "$target")"
      if [[ "$current" == "$DB_ROOT"* ]]; then
        db_run rm -- "$target"
        log_success "Removed symlink $target"
      fi
    fi
  done
}
