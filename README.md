# Terraform Project — EC2 + EBS

Overview

This repository contains Terraform code to deploy an EC2 instance with an attached EBS volume, an Elastic IP, and a security group. The configuration is modular: modules are provided for EC2, EBS, Security Group, and Elastic IP; the `app/` directory contains the root configuration that wires modules together.


Prerequisites

- Terraform >= 1.14.3
- AWS account and credentials configured (the example uses profile `michel_cred` in `app/main.tf`)
- A key pair registered in AWS (example key name: `michel_keypair`) and the corresponding private key file stored locally at `creds/michel_keypair.pem`.

Security note

- Never commit the `creds/` folder or any `.pem` files to source control. `.gitignore` is configured to ignore common sensitive files and Terraform state files.
- Restrict SSH access in the security group to your IP address (avoid `0.0.0.0/0` for port 22).

Usage (from repo root, run inside `app/`)

```bash
cd app
terraform init
terraform plan 
terraform apply
```

Key variables

- `availability_zone` — Availability Zone where both EC2 and EBS will be created (they must match).
- `key_name` — Name of the EC2 key pair registered in AWS.
- `private_key` — (passed from root using `file("../creds/michel_keypair.pem")`) contents of the private key for remote connection.

Common issues and troubleshooting

- SSH authentication failed: ensure `key_name` matches the AWS key pair and `creds/michel_keypair.pem` is the corresponding private key. Verify the correct SSH username for the AMI (`ubuntu` for Ubuntu images, `ec2-user` for Amazon Linux).
- InvalidVolume.ZoneMismatch: the EBS volume and EC2 instance must be in the same Availability Zone.
- `file()` errors: call `file()` only in the root module and pass the value to child modules via variables.
