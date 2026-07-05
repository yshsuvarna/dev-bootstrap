#!/usr/bin/env bash

configure_go() {
  if command_exists go; then
    log_info "Go detected: $(go version)"
  else
    log_warn "Go not found; skipping Go tooling."
  fi
}
