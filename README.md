# dev-bootstrap

Production-minded Linux/WSL development environment bootstrapper. Run one command on a fresh machine and get a consistent shell, Git, tmux, editor, language-tooling, and diagnostic baseline.

> Screenshots: placeholder for terminal, tmux, and Powerlevel10k captures.

## Features

- One-command installation with `./install.sh`
- Idempotent modules that are safe to run repeatedly
- Ubuntu and WSL-first architecture
- Modular Bash scripts under `scripts/`
- Configurations stored once in `configs/` and linked into `$HOME`
- Git setup that never overwrites an existing identity
- SSH handling that never creates keys without asking
- Colored logging and `doctor.sh` validation
- Comprehensive secret-focused `.gitignore`
- CI for ShellCheck, shfmt, Markdown lint, and smoke validation

## Installation

```sh
git clone https://github.com/YOUR_ORG/dev-bootstrap.git
cd dev-bootstrap
./install.sh
```

Non-interactive mode for trusted environments:

```sh
./install.sh --yes
```

Preview actions:

```sh
./install.sh --dry-run
```

## Supported Platforms

| Platform | Status |
| --- | --- |
| Ubuntu | Supported first |
| WSL Ubuntu | Supported first |
| Debian | Architecture-ready, best effort |
| Fedora | Planned |
| Arch | Planned |
| macOS | Planned |

## Architecture

Top-level commands are thin entrypoints:

- `install.sh` installs packages, shell tooling, developer utilities, config, and validation.
- `bootstrap.sh` applies user-level config without installing system packages.
- `doctor.sh` checks the installed environment.
- `update.sh` pulls the repo and reruns the installer.
- `uninstall.sh` removes dev-bootstrap-managed symlinks only.

Implementation modules live under `scripts/`. Each module exposes small functions and avoids doing work when sourced, which keeps the project easy to test and extend.

## Configuration

Config files live in `configs/` and are symlinked into `$HOME`:

- Zsh: `~/.zshrc`, `~/.p10k.zsh`
- tmux: `~/.tmux.conf`
- Neovim: `~/.config/nvim/init.lua`
- btop: `~/.config/btop/btop.conf`

Existing real files are backed up before symlinks are created. Existing symlinks managed by this project are updated safely.

## Git and SSH

dev-bootstrap configures safe Git defaults such as `init.defaultBranch=main` and `core.editor=nvim`. It prompts for `user.name` and `user.email` only when missing.

SSH keys are never generated automatically. If no key exists, the installer offers to create an ed25519 key.

## Doctor

```sh
./doctor.sh
```

The doctor checks Git, Zsh, Powerlevel10k, Nerd Fonts best effort, tmux, Docker, GitHub CLI, Python, Rust, Go, Node, Java, and networking tools.

## Troubleshooting

See [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md).

## Roadmap

- Provider modules for Fedora, Arch, macOS, and first-class Debian
- Optional Docker installation module
- Optional language runtime managers
- richer Bats tests
- signed release artifacts

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Contributions should keep scripts ShellCheck-clean, shfmt-formatted, idempotent, and free of secrets.
