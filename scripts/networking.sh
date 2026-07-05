#!/usr/bin/env bash

check_networking_tools() {
  local tools=(dig nslookup tcpdump tshark nmap traceroute whois nc)
  local failures=0
  local tool
  for tool in "${tools[@]}"; do
    if command_exists "$tool"; then
      doctor_pass "networking: $tool"
    else
      doctor_fail "networking: $tool missing"
      failures=$((failures + 1))
    fi
  done
  return "$failures"
}
