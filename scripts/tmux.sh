#!/usr/bin/env bash

configure_tmux() {
  if command_exists tmux; then
    log_info "tmux is installed."
  else
    log_warn "tmux is not installed."
  fi
}
