# AWS Terraform foundation

This repository provides shared AWS modules and isolated `test`, `stage`, and `prod` root modules for one AWS account. Each environment has its own state key; Terraform workspaces are not used for environment separation.

## Layout

- `modules/iam`: EKS control-plane and worker-node roles
- `modules/vpc`: public/private subnets across multiple Availability Zones, internet gateway, and NAT gateways
- `modules/eks`: private EKS control plane and managed node group
- `modules/ec2`: optional private EC2 instance with SSM access and no inbound rules
- `modules/s3`: private, encrypted, versioned application bucket
- `modules/rds`: private PostgreSQL database with managed credentials and backups
- `environments/{test,stage,prod}`: independent root modules and backend keys

## Prerequisites

- Terraform 1.10 or later
- AWS CLI configured with an identity allowed to create the listed AWS resources
- An S3 bucket in the same AWS account for Terraform state

Check the AWS identity before initializing:

```powershell
aws sts get-caller-identity
```

Create the state bucket before running Terraform. Enable versioning, server-side encryption, and S3 Block Public Access on it. Keep it separate from the application buckets managed by this configuration. The backend uses native S3 lock files (`use_lockfile = true`), so no DynamoDB lock table is needed.

In each environment's `backend.hcl`, replace `REPLACE_WITH_TERRAFORM_STATE_BUCKET` with that bucket's name. The three files should use the same bucket and region; their state keys are intentionally different. The backend configuration is not created by this stack, avoiding a bootstrap cycle.

## Initialize and review

Run these commands from the repository root, substituting `test`, `stage`, or `prod` as needed:

```powershell
terraform -chdir=environments/test init -backend-config=backend.hcl
terraform -chdir=environments/test validate
terraform -chdir=environments/test plan
```

Review the plan and the account/region before applying:

```powershell
terraform -chdir=environments/test apply
```

Do not run `apply` until the plan is reviewed. Commit each environment's `.terraform.lock.hcl` after initialization so provider versions remain repeatable.

## Defaults and operations

- EKS and RDS are reachable only through private networking. The EKS endpoint has public access disabled; use an approved network path such as a VPN, Direct Connect, or a controlled in-VPC runner for cluster administration.
- Test and stage use two Availability Zones and one NAT gateway to limit cost. Production uses three Availability Zones and one NAT gateway per zone for availability. NAT gateways, EKS, and RDS incur ongoing AWS charges.
- The EC2 module is disabled by default. Enable it only when a private utility instance is needed.
- RDS creates and manages its master password in AWS Secrets Manager. The password is not placed in Terraform variables, but its secret metadata and database resources are still represented in Terraform state.
- Database deletion protection is enabled for stage and production. Plan and disable it deliberately before a planned database replacement or destruction.
- Update Kubernetes versions and instance sizing through the environment's `terraform.tfvars`, then review the plan. Keep secrets out of Terraform configuration and source control.

This is a baseline, not a complete organizational landing zone. Add account-level guardrails, centralized logging, policy checks, CI plan/apply approvals, and recovery procedures to match your operational requirements.