# CloudPress — AWS WordPress Infrastructure

CloudPress is a production-style WordPress deployment built on AWS EC2
to demonstrate practical Cloud Engineering, DevOps, Linux administration,
networking and infrastructure skills.

## Project Objectives

- Provision an AWS EC2 virtual machine
- Configure secure SSH access
- Administer an Ubuntu Linux server
- Deploy Apache
- Install and configure PHP
- Install and configure MySQL
- Deploy WordPress
- Configure AWS Security Groups
- Implement Linux server security
- Configure swap and troubleshoot memory issues
- Add HTTPS
- Implement monitoring
- Automate infrastructure using Terraform
- Document troubleshooting and operational procedures

## Architecture

Internet
   |
AWS Security Group
   |
EC2 Ubuntu Server
   |
Apache
   |
PHP
   |
WordPress
   |
MySQL

## Technologies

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
- Git
- GitHub
- Terraform
- GitHub Actions

## Current Status

- [x] EC2 instance launched
- [x] SSH configured
- [x] Apache installed
- [x] PHP installed
- [x] MySQL installed
- [x] 2 GB swap configured
- [ ] MySQL database configured
- [ ] WordPress deployed
- [ ] HTTPS configured
- [ ] Monitoring configured
- [ ] Terraform automation completed

## Security

SSH access is restricted through the AWS Security Group.

Sensitive credentials, SSH keys and WordPress configuration files are
excluded from source control.

## Portfolio Goal

This project demonstrates a real-world cloud infrastructure workflow,
including deployment, Linux administration, troubleshooting, security,
monitoring and infrastructure automat.
