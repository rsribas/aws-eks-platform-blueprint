# AWS EKS Platform Blueprint

Reference **golden path** for a production-minded Amazon EKS platform:

- Terraform modules for **VPC**, **EKS**, and **cluster add-ons**
- Environment overlay (`envs/dev`) with remote-state-ready wiring
- **GitHub Actions** for `terraform fmt` / `validate` / plan on PRs
- Opinionated defaults: private nodes, IRSA-ready OIDC, baseline observability stubs

This is a **portfolio / teaching blueprint** — not a click-to-prod SaaS. Replace placeholders, review cost, and harden before any real account.

## Architecture

```text
                    ┌─────────────────────────────┐
                    │     GitHub Actions CI       │
                    │  fmt · validate · plan      │
                    └──────────────┬──────────────┘
                                   │
                    ┌──────────────▼──────────────┐
                    │   terraform/envs/dev        │
                    │   (root module composition) │
                    └──────────────┬──────────────┘
           ┌───────────────────────┼───────────────────────┐
           ▼                       ▼                       ▼
    modules/vpc              modules/eks            modules/addons
    (subnets, NAT)           (control plane,        (metrics-server,
                              managed node groups,   AWS LB controller
                              OIDC for IRSA)         stubs)
```

## Layout

```text
terraform/
  modules/
    vpc/          Network foundation
    eks/          Cluster + managed node group
    addons/       Cluster add-on placeholders
  envs/
    dev/          Example composition + variables
.github/workflows/
  terraform.yml   PR checks
docs/
  decisions.md    Design notes (ADRs-lite)
scripts/
  bootstrap.sh    Local tooling checks
```

## Prerequisites

- Terraform `>= 1.5`
- AWS credentials with permissions to manage VPC/EKS (for real applies)
- `kubectl` / `aws` CLI optional for post-apply verification

## Quick start (local validate)

```bash
./scripts/bootstrap.sh
cd terraform/envs/dev
terraform init -backend=false
terraform validate
```

> **Note:** `terraform plan` / `apply` require a real AWS account and (recommended) an S3 + DynamoDB remote backend. Backend config is commented in `envs/dev` so CI can validate without credentials.

## Design choices

| Choice | Why |
| --- | --- |
| Private node subnets | Reduce attack surface; egress via NAT |
| Managed node groups | Lower ops toil vs self-managed ASGs for most teams |
| OIDC provider enabled | Foundation for IRSA (no long-lived node IAM keys for pods) |
| Separate modules | Compose the same building blocks across environments |
| CI plan-only by default | Safe for public repos; apply stays a human gate |

## Cost warning

EKS control plane + NAT Gateways + nodes incur continuous cost. Destroy lab environments when idle.

## License

MIT — use, fork, and adapt freely.
