<p align="center">
  <img src="./assets/banner.svg" alt="PrivateByte atlantis-vps-starter banner" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-111317?style=flat-square&labelColor=090a0b" alt="MIT License" />
  <img src="https://img.shields.io/badge/iac-Terraform%20%2F%20OpenTofu-111317?style=flat-square&labelColor=090a0b" alt="Terraform & OpenTofu" />
  <img src="https://img.shields.io/badge/policy-lockfile%3Dreadonly-111317?style=flat-square&labelColor=090a0b" alt="Lockfile Readonly" />
  <a href="https://privatebyte.com/blog/self-hosted-terraform-cloud-alternatives-atlantis-vps"><img src="https://img.shields.io/badge/PrivateByte-Full%20Guide-fafafa?style=flat-square&labelColor=090a0b" alt="Full Guide" /></a>
</p>

# Hardened Atlantis VPS Starter (`atlantis-vps-starter`)

A minimal, security-hardened **Atlantis** deployment template for running independent, PR-driven Terraform or OpenTofu automation on a Linux KVM VPS (2 GB to 4 GB RAM).

## Security Defaults Included

| Control | Configuration | Purpose |
|---|---|---|
| **Network binding** | `127.0.0.1:4141:4141` + `Caddyfile` | Never exposes Atlantis directly on `0.0.0.0`; TLS terminated cleanly at proxy |
| **PR approval gates** | `apply_requirements: [approved, mergeable]` | Blocks unreviewed or conflicting PRs from executing `atlantis apply` |
| **Lockfile enforcement** | `init -lockfile=readonly`, `allow_custom_workflows: false` | Prevents silent provider checksum drift and untrusted repo workflow overrides |
| **Safe state backup** | `migrate-state.sh` (`umask 077` + SHA-256 + JSON check) | Pulls & verifies encrypted-ready state backups prior to `terraform init -migrate-state` |

## Quick Start

```bash
git clone https://github.com/privatebyte-com/atlantis-vps-starter.git
cd atlantis-vps-starter
cp .env.example .env
chmod 600 .env
# Edit .env with your GitHub bot token, repo allowlist, and webhook secret (`openssl rand -hex 32`)
docker compose up -d
```

## Full Guides & Related Resources

* [Self-Hosted Terraform Cloud Alternatives: Atlantis on a VPS](https://privatebyte.com/blog/self-hosted-terraform-cloud-alternatives-atlantis-vps)
* [HashiCorp HCSEC-2026-64: HCP Terraform Suspension & Defense Guide](https://privatebyte.com/blog/hashicorp-hcsec-2026-64-terraform-vault-supply-chain-defense)
* [How to Self-Host Forgejo Actions Runners on a VPS](https://privatebyte.com/blog/how-to-self-host-forgejo-actions-runner-vps)
* [Server Migration Assessment & KVM VPS Plans](https://privatebyte.com/migrate)

Maintained by [PrivateByte](https://privatebyte.com/servers) (unmetered KVM SSD VPS from `$1.99/mo` Nano and `$5.99/mo` Flare 2 GB with automated 7-day daily backups).

## License

MIT
