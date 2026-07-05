#!/usr/bin/env bash

configure_lazygit() {
  if command_exists lazygit; then
    log_info "lazygit detected."
  else
    log_warn "lazygit not found; package availability depends on your Ubuntu release."
  fi
}
