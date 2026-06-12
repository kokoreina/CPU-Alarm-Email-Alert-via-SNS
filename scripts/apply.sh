#!/usr/bin/env bash
set -euo pipefail

terraform fmt
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
