# Terraform AWS Modular Infrastructure

## Overview

This project provisions AWS infrastructure using Terraform modules and follows Infrastructure as Code (IaC) best practices.

The infrastructure includes:

* VPC
* Public Subnets
* Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* EC2 Instance
* AWS Key Pair
* Docker Installation
* Remote Backend (S3)
* Environment-specific deployments using tfvars files

---

## Architecture

```text
Internet
    |
Internet Gateway
    |
Public Subnets
    |
NAT Gateway
    |
Private Subnets

EC2 Instance
    |
Security Group
    |
VPC
```

---

## Project Structure

```text
terraform/
│
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
│
├── environments/
│   ├── dev.tfvars
│   ├── stage.tfvars
│   └── prod.tfvars
│
└── modules/
    ├── vpc/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── security-group/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

---

## Prerequisites

Install the following tools:

* AWS Account
* AWS CLI
* Terraform >= 1.5

Verify installation:

```bash
aws sts get-caller-identity

terraform version
```

Configure AWS credentials:

```bash
aws configure
```

---

# Remote Backend Setup (S3)

Terraform state is stored remotely in an S3 bucket.

## Create Backend Bucket

```bash
aws s3api create-bucket \
  --bucket lokesh-terraform-state \
  --region ap-south-1 \
  --create-bucket-configuration LocationConstraint=ap-south-1
```

Verify:

```bash
aws s3 ls
```

Expected:

```text
lokesh-terraform-state
```

---

## Configure Backend

Create backend.tf:

```hcl
terraform {
  backend "s3" {
    bucket = "lokesh-terraform-state"
    key    = "docker/terraform.tfstate"
    region = "ap-south-1"
  }
}
```

Initialize backend:

```bash
terraform init
```

If prompted:

```text
Do you want to copy existing state?
```

Answer:

```text
yes
```

---

# Modules

## VPC Module

Creates:

* VPC
* Public Subnets
* Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Route Table Associations

Outputs:

* VPC ID
* Public Subnet IDs
* Private Subnet IDs

---

## Security Group Module

Creates:

* Security Group
* Ingress Rules
* Egress Rules

Outputs:

* Security Group ID

---

## EC2 Module

Creates:

* Ubuntu EC2 Instance
* AWS Key Pair
* Docker Installation using User Data

Outputs:

* Instance ID
* Public IP
* Private IP

---

# Terraform Commands

Initialize:

```bash
terraform init
```

Format:

```bash
terraform fmt -recursive
```

Validate:

```bash
terraform validate
```

Plan:

```bash
terraform plan -var-file="environments/dev.tfvars"
```

Apply:

```bash
terraform apply -var-file="environments/dev.tfvars"
```

Destroy:

```bash
terraform destroy -var-file="environments/dev.tfvars"
```

---

# Environment Deployments

## Development

```bash
terraform apply -var-file="environments/dev.tfvars"
```

## Staging

```bash
terraform apply -var-file="environments/stage.tfvars"
```

## Production

```bash
terraform apply -var-file="environments/prod.tfvars"
```

---

# Docker Installation

Docker is automatically installed during EC2 provisioning.

User Data:

```bash
#!/bin/bash

curl -fsSL https://get.docker.com -o install-docker.sh
sh install-docker.sh

usermod -aG docker ubuntu
```

Verify:

```bash
docker --version
```

---

# Access EC2

Example:

```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@<public-ip>
```

Terraform Output:

```bash
terraform output ssh_format
```

Example:

```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@13.xx.xx.xx
```

---

# Outputs

Available outputs:

```bash
terraform output
```

Includes:

* VPC ID
* Public Subnets
* Private Subnets
* Security Group ID
* Instance ID
* Public IP
* Private IP
* SSH Command

---

# Destroy Infrastructure

Development:

```bash
terraform destroy -var-file="environments/dev.tfvars"
```

Staging:

```bash
terraform destroy -var-file="environments/stage.tfvars"
```

Production:

```bash
terraform destroy -var-file="environments/prod.tfvars"
```

---

# Delete Backend S3 Bucket

After destroying infrastructure, the Terraform state file still exists in S3.

## Remove State Files

```bash
aws s3 rm s3://lokesh-terraform-state --recursive
```

Verify:

```bash
aws s3 ls s3://lokesh-terraform-state
```

No objects should remain.

---

## Delete S3 Bucket

```bash
aws s3api delete-bucket \
  --bucket lokesh-terraform-state \
  --region ap-south-1
```

Verify:

```bash
aws s3 ls
```

The bucket should no longer appear.

---

# Complete Cleanup Workflow

```bash
terraform destroy -var-file="environments/dev.tfvars"

aws s3 rm s3://lokesh-terraform-state --recursive

aws s3api delete-bucket \
  --bucket lokesh-terraform-state \
  --region ap-south-1
```
