# Laravo Blogs

Ghost-powered blog infrastructure, deployment configuration, and core email customizations for **Laravo**.

## Repository Structure

- `config/` — Example environment and Ghost configuration files (`*.example`), plus `routes.yaml`.
- `customizations/` — Tracked Ghost core email templates (`emails/`) and patch/apply scripts (`patches/`).
- `deployment/` — Podman Quadlet units (`quadlet/`), Apache reverse proxy config (`apache/`), and systemd backup timers (`systemd/`).
- `scripts/` — Helper scripts for local setup, deployment, backup, and restore.

## Local Development

1. Ensure Node matches `.nvmrc` (`v22.23.5`).
2. Copy `config/config.development.example.json` to `config.development.json`.
3. Run `./scripts/setup-local.sh` to apply email customizations and start Ghost locally.

## Deployment

See `deployment/quadlet/` and `scripts/deploy.sh` for containerized production deployment with Podman Quadlet and Apache.
