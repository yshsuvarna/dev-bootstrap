# Troubleshooting

## apt cannot find a package

Run `sudo apt update`, then rerun `./install.sh`. Some packages such as `eza` or
`lazygit` may not be available on older Ubuntu releases; dev-bootstrap logs a
warning and continues.

## Zsh is installed but not my default shell

Run `chsh -s "$(command -v zsh)"` manually, then sign out and back in.

## Fonts look wrong in WSL

Install a Nerd Font in Windows and configure Windows Terminal to use it.
`doctor.sh` performs only a best-effort font check from Linux.

## Git identity prompts keep appearing

Set your identity manually:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```
