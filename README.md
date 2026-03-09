# Terraform GCP Compute Engine Project

This repository contains Terraform code to deploy a **Google Cloud Compute Engine VM** with HTTP and HTTPS firewall rules.

## Features
- Creates a **service account** for the VM
- Deploys a **VM instance** with CentOS Stream 10
- Configures **firewall rules** for HTTP and HTTPS
- Outputs the VM **external IP** for SSH access

## Usage

1. Clone the repository
2. Add your GCP service account JSON key locally
3. Run:
   ```bash
   terraform init
   terraform validate
   terraform plan
   terraform apply

