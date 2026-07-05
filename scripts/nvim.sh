#!/usr/bin/env bash

configure_nvim() {
  if command_exists nvim; then
    log_info "Neovim detected."
  else
    log_warn "Neovim is not installed by default; install it if you want the included config."
  fi
}
