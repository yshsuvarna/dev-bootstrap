#!/usr/bin/env bash

check_nerd_font() {
  if fc-list 2>/dev/null | grep -qi "Nerd Font"; then
    doctor_pass "Nerd Font detected"
  else
    doctor_warn "Nerd Font not detected; install one in your terminal host."
  fi
}

install_fonts() {
  log_info "Font installation is intentionally manual. Use a Nerd Font in your terminal."
}
