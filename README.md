# vprofile-infra

Minimal Terraform configuration for a cost-optimized Amazon EKS cluster deployed in public subnets only.

## Overview

This repository provisions:

- VPC with a `/16` CIDR block
- Public subnets in 2 availability zones
- Internet gateway and public route table
- EKS cluster in the public subnet network
<<<<<<< HEAD
- Managed node group with one `t3.large` worker in public subnets
=======
- Managed node group with one `t3.large` worker in public subnets
>>>>>>> 2df636b453c52cb1e1ec38feccaa1bac7b25c8b1
- EBS CSI driver via IRSA using the AWS managed addon

## Requirements

- Terraform >= 1.3.0
- AWS CLI configured with valid credentials
- S3 bucket for Terraform remote state created beforehand

## AWS Region and Cluster

- Region: `eu-north-1`
- Cluster name: `vprofile-eks-cluster`

## Backend

The remote backend is configured in `backend.tf` using an S3 bucket. Update the bucket name before the first run if needed.

## Initial setup

```bash
terraform init
terraform plan
terraform apply
```

## Useful commands

```bash
terraform fmt -recursive
terraform validate
terraform output
```

## Notes

- No private subnets are used.
- No NAT gateway is provisioned to keep costs minimal.
- The EBS CSI driver addon is enabled using IRSA, and the AWS addon creates the Kubernetes service account automatically.
