# Contributing

Thanks for helping make dev-bootstrap boring in the best possible way: predictable, repeatable, and safe.

## Development

Run the local checks before opening a pull request:

```sh
shellcheck install.sh bootstrap.sh doctor.sh uninstall.sh update.sh scripts/*.sh
shfmt -d install.sh bootstrap.sh doctor.sh uninstall.sh update.sh scripts/*.sh
markdownlint '**/*.md'
```

## Standards

- Use Bash strict mode in executable scripts.
- Keep modules small and idempotent.
- Do not perform work at source time inside `scripts/*.sh`.
- Never overwrite user configuration without backing it up.
- Never commit secrets or machine-local credential state.
- Prefer adding provider-specific functions over hardcoding OS assumptions.

## Pull Requests

Include a short summary, testing notes, and any platform assumptions. For behavior changes, update docs and tests in the same PR.
