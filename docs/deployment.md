# Deployment

The site is a static build deployed to a private S3 bucket and served worldwide over HTTPS by CloudFront. All infrastructure is defined in `infra/` with Terraform.

## Prerequisites

1. An AWS account with the AWS CLI configured (`aws configure` or environment variables)
2. Terraform >= 1.5 installed

## One-time setup

```bash
cd infra
terraform init
terraform apply
```

This creates:

- A private S3 bucket (no public access) holding the site files
- A CloudFront distribution with an Origin Access Control so only CloudFront can read the bucket
- The public HTTPS URL of the site (`https://<distribution-id>.cloudfront.net`)

## Deploying updates

After editing the site, run:

```bash
./deploy.sh
```

The script syncs the site files to S3, invalidates the CloudFront cache, and prints the live URL.

## Costs

This setup fits inside the AWS free tier:

- S3 storage for a small static site is well under the 5 GB free allowance
- CloudFront's free tier includes 1 TB of data transfer and 10,000,000 HTTP/HTTPS requests per month
- `PriceClass_100` keeps CloudFront edge locations to the cheapest tier

After the 12-month free tier, CloudFront's always-free allowance still covers 1 TB/month of traffic, so a portfolio site stays effectively free.

## Custom domain (optional)

To serve the site from your own domain (e.g. `www.yourdomain.com`):

1. Register the domain or point its DNS at AWS (Route 53)
2. Add an ACM certificate in `us-east-1` and reference it in the `viewer_certificate` block of `infra/main.tf`
3. Add an `aliases` list to the distribution with your domain
