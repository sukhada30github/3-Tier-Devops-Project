#!/usr/bin/env bash
set -euo pipefail
sudo systemctl status jenkins --no-pager
sudo -u jenkins docker version
sudo -u jenkins aws sts get-caller-identity
aws ecr describe-repositories --repository-names cloud-messenger-app --region "${AWS_REGION:-eu-north-1}" >/dev/null && echo "✅ ECR access OK"
aws ecs describe-services --cluster cloud-messenger-cluster --services cloud-messenger-service --region "${AWS_REGION:-eu-north-1}" >/dev/null && echo "✅ ECS access OK"
echo "🧩 Install plugins listed in jenkins/plugins.txt"
echo "🆕 Create Pipeline job: cloud-messenger-cicd"
