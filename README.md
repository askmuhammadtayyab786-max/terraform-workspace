# Terraform AWS Workspace Infrastructure

Terraform project that provisions AWS infrastructure for multiple environments (**testing**, **dev**, **production**) from a single codebase using **Terraform workspaces**.

## What it does

- Provisions a VPC, subnet, security group and EC2 instance per environment
- Creates a versioned, locked-down S3 application bucket (all public access blocked)
- Stores remote state in S3 with DynamoDB state locking, so concurrent `terraform apply` runs never corrupt state
- Uses `terraform.workspace` to automatically select the right instance type, storage size and name per environment, no manual variable overrides needed

## Environments

| Workspace    | Instance Type | Storage |
|--------------|---------------|---------|
| `testing`    | t3.small      | 8 GB    |
| `dev`        | t3.small      | 10 GB   |
| `production` | t3.micro      | 20 GB   |

## Project structure

```
.
|-- backend.tf   # Remote S3 backend + DynamoDB state locking
|-- main.tf      # Provider, variables, outputs
|-- ec2.tf       # VPC, subnet, security group, EC2 instance
`-- s3.tf        # Versioned, public-access-blocked S3 bucket
```

## Usage

```bash
# Initialize backend and providers
terraform init

# Create / select a workspace
terraform workspace new dev
terraform workspace select dev

# Review and apply
terraform plan
terraform apply
```

Switch environments anytime with:

```bash
terraform workspace select production
terraform apply
```

## Security notes

- S3 application bucket has block_public_acls, block_public_policy, ignore_public_acls and restrict_public_buckets all enabled
- State file is encrypted in S3 and locked via DynamoDB during every apply
- Security group only opens port 22 (SSH) inbound, tighten the CIDR before production use

## Tech stack

Terraform - AWS (VPC, EC2, S3, DynamoDB) - Infrastructure as Code
