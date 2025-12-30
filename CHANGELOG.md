# Changelog

This project follows the "Keep a Changelog" format and [Semantic Versioning](https://semver.org/).

All notable changes to this project will be documented in this file.

## [Unreleased]
- Initial Terraform project scaffolding: modules for EC2, EBS, Security, Elastic IP.

## [1.0.0] - 2025-12-30
- Initial Terraform project scaffolding: modules for EC2, EBS, Security, Elastic IP and root `app` configuration.
- Added `.gitignore` to ignore credentials, Terraform state and local artifacts.
- Notes: Please verify SSH key pairing and restrict security group SSH access.