# Terraform AWS Infrastructure

Infrastructure as Code for provisioning an Amazon S3 bucket and an Amazon EC2 instance on AWS with Terraform.

## Overview

This project defines AWS resources declaratively, so the environment can be created, reviewed, and destroyed in a repeatable way.

## Resources Provisioned

| Resource | Description |
|----------|-------------|
| `aws_s3_bucket` | S3 bucket with a configurable name |
| `aws_instance` | EC2 instance (`t3.micro`) in `eu-north-1` |
| `aws_ami` (data source) | Looks up the latest Amazon Linux 2023 AMI dynamically |

## Prerequisites

- Terraform 1.x
- AWS CLI, configured with credentials (`aws configure`)
- An AWS account with permissions to create S3 and EC2 resources

## Usage

1. Create a `terraform.tfvars` file (excluded from version control):
   ```hcl
   bucket_name = "your-globally-unique-bucket-name"
   ```
2. Initialize, review, and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
3. Tear down when finished:
   ```bash
   terraform destroy
   ```

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|----------|
| `bucket_name` | Globally unique name of the S3 bucket | `string` | yes |

## Outputs

| Name | Description |
|------|-------------|
| `bucket_arn` | ARN of the S3 bucket |
| `instance_id` | ID of the EC2 instance |
| `instance_public_ip` | Public IP address of the EC2 instance |

## Security

- Credentials are never stored in code; Terraform uses the AWS CLI configuration.
- State files and `.tfvars` files are excluded through `.gitignore`.
- The provider version is pinned, and `.terraform.lock.hcl` is committed for reproducible builds.
- CI authenticates to AWS with OIDC and a read-only role, with no long-lived keys.
- GitHub Actions are pinned to commit SHAs, and permissions are scoped per job.
- Code is scanned with SonarCloud on every pull request.
## Roadmap

- [x] CI pipeline with GitHub Actions (`fmt`, `validate`, `plan`)
- [ ] Remote state in S3
- [ ] Custom VPC with public and private subnets
