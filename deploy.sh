#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/infra"

if ! command -v terraform >/dev/null 2>&1; then
  echo "terraform is not installed. See https://developer.hashicorp.com/terraform/downloads" >&2
  exit 1
fi

if ! command -v aws >/dev/null 2>&1; then
  echo "aws CLI is not installed. See https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html" >&2
  exit 1
fi

if ! terraform output -raw cloudfront_distribution_id >/dev/null 2>&1; then
  echo "No Terraform state found. Running 'terraform apply' first..." >&2
  terraform init
  terraform apply
fi

BUCKET=$(terraform output -raw bucket_name)
DISTRIBUTION_ID=$(terraform output -raw cloudfront_distribution_id)

echo "Syncing site to s3://${BUCKET} ..."
aws s3 sync .. "s3://${BUCKET}" \
  --exclude "infra/*" \
  --exclude "docs/*" \
  --exclude ".git/*" \
  --exclude "deploy.sh" \
  --delete

echo "Invalidating CloudFront cache..."
aws cloudfront create-invalidation \
  --distribution-id "${DISTRIBUTION_ID}" \
  --paths "/*" >/dev/null

echo "Done. Site: $(terraform output -raw cloudfront_domain)"
