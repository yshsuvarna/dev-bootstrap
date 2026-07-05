#!/usr/bin/env bash

install_powerlevel10k() {
  local theme_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
  clone_or_update https://github.com/romkatv/powerlevel10k.git "$theme_dir"
}
