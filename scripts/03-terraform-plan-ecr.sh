#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../terraform"
: "${TF_VAR_db_password:?Set TF_VAR_db_password first}"
terraform fmt -recursive
terraform init
terraform validate
terraform plan
read -r -p "Create only the ECR repository now? Type yes: " ANSWER
[[ "$ANSWER" == "yes" ]] || { echo "Stopped."; exit 0; }
terraform apply -target=aws_ecr_repository.app
terraform output ecr_repository_url
