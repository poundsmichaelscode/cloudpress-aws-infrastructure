# CloudPress — AWS WordPress Infrastructure

A portfolio-focused AWS Cloud/DevOps project that deploys WordPress on an Ubuntu EC2 instance and documents the infrastructure, Linux administration, troubleshooting, security, and automation work behind it.

## Live Deployment

**WordPress site:** http://3.253.0.178/

> The WordPress administration URL and credentials are intentionally not documented in this public repository.

## Project Goals

- Launch and administer an AWS EC2 virtual machine
- Configure SSH key-based access
- Deploy Apache, PHP, MySQL, and WordPress
- Configure AWS Security Groups
- Troubleshoot Linux service and memory failures
- Configure swap for a memory-constrained lab instance
- Document deployment and security procedures
- Provide Bash automation scripts
- Provide a Terraform starter configuration
- Validate infrastructure code with GitHub Actions

## Architecture

```mermaid
flowchart TD
    User[Internet User] -->|HTTP/HTTPS| SG[AWS Security Group]
    Admin[Administrator] -->|SSH 22 - trusted IP only| SG
    SG --> EC2[Ubuntu EC2 Instance]
    EC2 --> Apache[Apache]
    Apache --> PHP[PHP]
    PHP --> WP[WordPress]
    WP --> MySQL[(MySQL)]
    EC2 --> EBS[(EBS Storage)]
```

## Technology Stack

- AWS EC2
- AWS VPC
- AWS Security Groups
- Ubuntu Linux
- SSH
- Apache
- PHP
- MySQL
- WordPress
- Bash
- Git / GitHub
- Terraform
- GitHub Actions

## Repository Structure

```text
cloudpress-aws-infrastructure/
├── .github/workflows/
│   └── terraform-validate.yml
├── diagrams/
│   └── README.md
├── docs/
│   ├── architecture.md
│   ├── deployment-guide.md
│   ├── security.md
│   ├── troubleshooting.md
│   └── screenshots/
│       └── README.md
├── scripts/
│   ├── configure-swap.sh
│   ├── install-lamp.sh
│   ├── install-wordpress.sh
│   └── server-health-check.sh
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

## Current Project Status

- [x] EC2 instance launched
- [x] Ubuntu server accessed through SSH
- [x] Apache installed
- [x] PHP installed
- [x] MySQL installed
- [x] MySQL OOM issue diagnosed
- [x] 2 GB swap configured
- [x] WordPress deployed
- [x] Public WordPress endpoint available
- [ ] Add project screenshots
- [ ] Add custom domain
- [ ] Configure HTTPS
- [ ] Add CloudWatch monitoring
- [ ] Recreate infrastructure using Terraform
- [ ] Add automated backup and recovery procedure

## Security Notes

The repository intentionally excludes:

- SSH private keys (`*.pem`, `*.key`)
- AWS credentials
- WordPress `wp-config.php`
- Database passwords
- Terraform state files
- Terraform variable files containing secrets
- Environment files
- Database backups

Never commit production credentials or private keys to GitHub.

## Key Troubleshooting Story

During deployment, MySQL repeatedly failed during InnoDB initialization because the EC2 instance had approximately 1 GB of RAM and no swap configured.

The failure was diagnosed using:

```bash
sudo systemctl status mysql
free -h
```

The service reported:

```text
Result: oom-kill
```

A 2 GB swap file was provisioned and enabled, after which MySQL could be restarted.

See [`docs/troubleshooting.md`](docs/troubleshooting.md).

## Portfolio Skills Demonstrated

- Linux server administration
- Cloud compute provisioning
- SSH administration
- TCP/IP and firewall rules
- Web server deployment
- Database administration
- Resource troubleshooting
- Incident documentation
- Infrastructure as Code
- CI validation
- Secure source-control practices

## Resume Project Description

**CloudPress — AWS WordPress Infrastructure Deployment**

Designed and deployed a WordPress workload on AWS EC2 using Ubuntu, Apache, PHP, and MySQL. Configured SSH access and Security Group rules, troubleshot a Linux OOM failure affecting MySQL, implemented swap-based recovery for a memory-constrained lab instance, and documented deployment, security, and infrastructure automation procedures in GitHub.

## Disclaimer

This is a learning and portfolio environment. A production deployment should include a custom domain, HTTPS, monitoring, backups, stronger IAM controls, automated patching, and a database/infrastructure architecture sized for real workload requirements.
