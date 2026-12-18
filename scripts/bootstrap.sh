#!/usr/bin/env bash
set -euo pipefail

echo "==> Checking Terraform"
if ! command -v terraform >/dev/null 2>&1; then
  echo "Terraform not found. Install >= 1.5: https://developer.hashicorp.com/terraform/install"
  exit 1
fi

terraform version

echo "==> Formatting modules"
terraform fmt -recursive terraform

echo "==> OK — run: cd terraform/envs/dev && terraform init -backend=false && terraform validate"
