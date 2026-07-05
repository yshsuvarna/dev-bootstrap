#!/usr/bin/env bash

install_oh_my_zsh() {
  if [[ -d "$HOME/.oh-my-zsh" ]]; then
    log_info "Oh My Zsh already installed."
    return 0
  fi
  log_info "Installing Oh My Zsh."
  db_run git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
}

configure_default_shell() {
  if ! command_exists zsh; then
    log_warn "zsh is not installed; cannot change default shell."
    return 0
  fi

  local zsh_path
  zsh_path="$(command -v zsh)"
  if [[ "${SHELL:-}" == "$zsh_path" ]]; then
    log_info "Default shell is already zsh."
    return 0
  fi

  log_warn "Default shell is not zsh. Run: chsh -s \"$zsh_path\""
}

configure_zsh() {
  install_oh_my_zsh
  configure_default_shell
}
