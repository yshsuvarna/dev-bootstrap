# Security

dev-bootstrap is designed to configure a development machine without collecting
or committing secrets.

Never commit private keys, cloud credentials, kubeconfigs, Git credentials,
tokens, or generated machine-local configuration. The repository `.gitignore`
contains broad deny rules for common secret locations and file extensions, but
contributors are responsible for reviewing changes before publishing.

Report security issues privately to the repository maintainers once a public
repository exists. Do not open a public issue for credential exposure.
