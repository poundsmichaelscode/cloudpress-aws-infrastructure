# Architecture

## Current Lab Architecture

```text
Internet
   |
   | TCP 80 / 443
   v
AWS Security Group
   |
   v
Ubuntu EC2 Instance
   |
   +-- Apache
   |     |
   |     +-- PHP
   |           |
   |           +-- WordPress
   |
   +-- MySQL (local database)
   |
   +-- EBS storage
   |
   +-- 2 GB Linux swap
```

Administrative access:

```text
Administrator Mac
      |
      | SSH TCP/22
      | Source restricted to trusted public IP
      v
AWS Security Group
      |
      v
Ubuntu EC2
```

## Network Rules

| Service | Port | Source | Purpose |
|---|---:|---|---|
| SSH | 22 | Trusted administrator IP only | Remote server administration |
| HTTP | 80 | Public | WordPress web traffic |
| HTTPS | 443 | Public | Encrypted web traffic |
| MySQL | 3306 | Not publicly exposed | Local WordPress database traffic |

## Production Improvements

Future versions should consider:

- HTTPS with a valid TLS certificate
- Custom domain
- CloudWatch metrics and alarms
- Automated backups
- Least-privilege IAM
- Dedicated database tier such as Amazon RDS
- Load balancer and autoscaling for larger workloads
- Private subnets where appropriate
