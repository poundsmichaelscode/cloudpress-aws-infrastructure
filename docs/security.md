# Security Notes

## SSH

- Use key-based SSH authentication.
- Keep the private `.pem` key outside the Git repository.
- Restrict port 22 to a trusted IP rather than `0.0.0.0/0`.
- Disable or tightly control password-based SSH authentication where appropriate.

## AWS Security Group

Recommended inbound rules for this lab:

| Port | Source |
|---:|---|
| 22 | Trusted administrator IP |
| 80 | `0.0.0.0/0` |
| 443 | `0.0.0.0/0` |

Do not expose MySQL port 3306 publicly for this single-server design.

## Credentials

Never commit:

- AWS access keys
- SSH private keys
- database passwords
- WordPress admin passwords
- `wp-config.php`
- `.env` secrets
- Terraform state containing sensitive values

## WordPress

Recommended follow-up improvements:

- Configure HTTPS
- Keep WordPress core/plugins/themes updated
- Use strong administrator credentials
- Remove unused plugins/themes
- Add backups
- Review file permissions
- Consider limiting administrative access
