# Deployment Guide

## 1. Launch an Ubuntu EC2 Instance

Create an Ubuntu EC2 instance and configure a Security Group with:

- SSH (22) from the administrator's trusted IP
- HTTP (80) from the Internet
- HTTPS (443) from the Internet

Create or select an SSH key pair.

## 2. Connect Through SSH

From your local machine:

```bash
chmod 400 /path/to/your-key.pem
ssh -i /path/to/your-key.pem ubuntu@YOUR_PUBLIC_IP
```

## 3. Update the Server

```bash
sudo apt update
sudo apt upgrade -y
```

## 4. Install the LAMP Components

You may use:

```bash
sudo bash scripts/install-lamp.sh
```

or run the package commands manually on the server.

## 5. Configure Swap for a Small Lab Instance

```bash
sudo bash scripts/configure-swap.sh
```

Verify:

```bash
free -h
sudo swapon --show
```

## 6. Verify Services

```bash
sudo systemctl status apache2 --no-pager
sudo systemctl status mysql --no-pager
php -v
mysql --version
```

## 7. Create a WordPress Database

Enter MySQL:

```bash
sudo mysql
```

Example SQL:

```sql
CREATE DATABASE wordpress_db
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER 'wordpress_user'@'localhost'
  IDENTIFIED BY 'REPLACE_WITH_A_STRONG_PASSWORD';

GRANT ALL PRIVILEGES ON wordpress_db.*
  TO 'wordpress_user'@'localhost';

FLUSH PRIVILEGES;
EXIT;
```

Do not place the real password in GitHub.

## 8. Install WordPress

Use `scripts/install-wordpress.sh` or install manually.

After copying WordPress to `/var/www/html`, configure WordPress through the browser.

## 9. Validate the Deployment

Public endpoint:

```text
http://3.253.0.178/
```

Server checks:

```bash
curl -I http://localhost
sudo ss -tulpn
sudo systemctl status apache2 --no-pager
sudo systemctl status mysql --no-pager
```

## 10. Capture Portfolio Evidence

Add sanitized screenshots to `docs/screenshots/`.

Never include:

- passwords
- private keys
- AWS credentials
- secret environment variables
