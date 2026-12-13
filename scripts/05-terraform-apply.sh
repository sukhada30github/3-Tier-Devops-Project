#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../terraform"
: "${TF_VAR_db_password:?Set TF_VAR_db_password first}"
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
read -r -p "Apply the full AWS infrastructure? Type yes: " ANSWER
[[ "$ANSWER" == "yes" ]] || { echo "Stopped."; exit 0; }
terraform apply tfplan
terraform output
