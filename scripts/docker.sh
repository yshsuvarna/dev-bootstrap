#!/usr/bin/env bash

configure_docker() {
  if command_exists docker; then
    log_info "Docker is installed."
  else
    log_warn "Docker is optional and was not installed by this bootstrap."
  fi
}
