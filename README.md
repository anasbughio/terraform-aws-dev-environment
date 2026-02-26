# AWS VPC & EC2 Terraform Deployment

This project uses **Terraform** to provision a basic AWS infrastructure for a development environment. It creates a **VPC, public subnet, internet gateway, route table, security group, key pair, and an EC2 instance** with automated SSH configuration.

---

## Features

- **VPC Setup**
  - Custom VPC (`10.123.0.0/16`) with DNS support enabled.
- **Subnet**
  - Public subnet (`10.123.1.0/24`) in `us-east-1a`.
  - Auto-assigns public IPs for EC2 instances.
- **Internet Gateway & Routing**
  - Internet gateway attached to VPC.
  - Public route table with a default route to the IGW.
- **Security**
  - Security group allowing all inbound and outbound traffic (for development purposes).
- **EC2 Instance**
  - Launches a `t3.micro` instance using a specified AMI.
  - Configured with a key pair for SSH access.
  - Optional `user_data` script for instance initialization.
- **Automation**
  - Uses Terraform `local-exec` provisioner to generate SSH config dynamically based on OS (`Windows` or `Linux/macOS`).

---

## Requirements

- Terraform ≥ 1.0
- AWS Account & CLI configured
- Public SSH key (`~/.ssh/mtckey.pub`)
- AMI available for your region (referenced in `data.aws_ami.server_ami.id`)

---

## Usage

1. Clone the repository:

```bash
git clone <repo-url>
cd <repo-folder>