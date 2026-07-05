# Architecture

dev-bootstrap is a small Bash CLI composed of top-level commands and focused
modules under `scripts/`.

- `install.sh` performs a full machine bootstrap.
- `bootstrap.sh` applies configuration symlinks and user-level setup.
- `doctor.sh` validates the resulting environment.
- `update.sh` updates the checkout and reruns safe install steps.
- `uninstall.sh` removes symlinks created by the project while preserving
  installed packages and user data.

Modules expose functions and avoid running work at source time. This keeps the
project testable and allows future operating-system providers to be added
without changing command entrypoints.
