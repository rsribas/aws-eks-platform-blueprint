# Design decisions (ADR-lite)

## ADR-001 — Module boundaries

**Decision:** Split `vpc`, `eks`, and `addons` into separate Terraform modules.

**Why:** Environments compose the same building blocks with different sizing. Keeps blast radius small when iterating on add-ons without touching network foundations.

## ADR-002 — Managed node groups first

**Decision:** Prefer EKS managed node groups in the blueprint.

**Why:** Good default for platform teams: AWS handles AMI rolling and integration. Self-managed or Karpenter can replace this module later without rewriting VPC/OIDC.

## ADR-003 — IRSA-ready by default

**Decision:** Create the cluster OIDC provider even before sample IRSA roles exist.

**Why:** Avoids a second cluster migration when the first workload needs pod identity. Add-ons like the AWS Load Balancer Controller expect IRSA.

## ADR-004 — CI validates, humans apply

**Decision:** GitHub Actions runs `fmt` / `validate` (and optional `plan` with secrets). No automatic `apply` on `main`.

**Why:** Public portfolio repos should not mutate cloud accounts from forks. Apply remains an intentional operator step.
