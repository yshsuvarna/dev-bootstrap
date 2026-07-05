#!/usr/bin/env bash

configure_java() {
  if command_exists java; then
    log_info "Java detected: $(java -version 2>&1 | head -n 1)"
  else
    log_warn "Java not found; skipping Java tooling."
  fi
}
