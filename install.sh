#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=scripts/common.sh
source "$ROOT/scripts/common.sh"
# shellcheck source=scripts/helpers.sh
source "$ROOT/scripts/helpers.sh"
# shellcheck source=scripts/packages.sh
source "$ROOT/scripts/packages.sh"
# shellcheck source=scripts/git.sh
source "$ROOT/scripts/git.sh"
# shellcheck source=scripts/zsh.sh
source "$ROOT/scripts/zsh.sh"
# shellcheck source=scripts/powerlevel10k.sh
source "$ROOT/scripts/powerlevel10k.sh"
# shellcheck source=scripts/plugins.sh
source "$ROOT/scripts/plugins.sh"
# shellcheck source=scripts/tmux.sh
source "$ROOT/scripts/tmux.sh"
# shellcheck source=scripts/fonts.sh
source "$ROOT/scripts/fonts.sh"
# shellcheck source=scripts/docker.sh
source "$ROOT/scripts/docker.sh"
# shellcheck source=scripts/python.sh
source "$ROOT/scripts/python.sh"
# shellcheck source=scripts/node.sh
source "$ROOT/scripts/node.sh"
# shellcheck source=scripts/rust.sh
source "$ROOT/scripts/rust.sh"
# shellcheck source=scripts/go.sh
source "$ROOT/scripts/go.sh"
# shellcheck source=scripts/java.sh
source "$ROOT/scripts/java.sh"
# shellcheck source=scripts/github-cli.sh
source "$ROOT/scripts/github-cli.sh"
# shellcheck source=scripts/lazygit.sh
source "$ROOT/scripts/lazygit.sh"
# shellcheck source=scripts/nvim.sh
source "$ROOT/scripts/nvim.sh"
# shellcheck source=scripts/symlinks.sh
source "$ROOT/scripts/symlinks.sh"

usage_common() {
  cat <<EOF
Usage: ./install.sh [--help] [--dry-run] [--yes]

Provision an Ubuntu or WSL development environment.
EOF
}

main() {
  db_parse_flags "$@"
  db_require_linux
  db_detect_os
  db_print_context

  if ! db_is_ubuntu_like; then
    log_error "Only Ubuntu/Debian-like systems are supported today."
    exit 1
  fi

  install_package_manifests
  configure_zsh
  install_powerlevel10k
  install_zsh_plugins
  configure_git
  offer_ssh_key
  configure_tmux
  install_fonts
  configure_docker
  configure_python
  configure_node
  configure_rust
  configure_go
  configure_java
  install_github_cli
  configure_github_cli
  configure_lazygit
  configure_nvim
  create_config_symlinks

  log_success "dev-bootstrap installation complete."
  "$ROOT/doctor.sh"
}

main "$@"
