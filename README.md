# Terraform: S3 Bucket + IAM Role with Full Access

This Terraform config creates:
- An S3 bucket (with a random suffix for global uniqueness)
- An IAM role
- An IAM policy granting `s3:*` on that bucket
- Attaches the policy to the role

## Prereqs
- Terraform >= 1.5
- AWS credentials configured (env vars, shared config, or IAM role)

## Usage

```bash
terraform init
terraform plan -var-file=example.tfvars
terraform apply -var-file=example.tfvars
