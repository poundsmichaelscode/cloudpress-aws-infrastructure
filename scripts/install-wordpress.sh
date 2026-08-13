#!/usr/bin/env bash
set -euo pipefail

WEB_ROOT="${WEB_ROOT:-/var/www/html}"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

if [[ $EUID -ne 0 ]]; then
  echo "Run as root: sudo bash $0"
  exit 1
fi

echo "Downloading WordPress..."
wget -q https://wordpress.org/latest.tar.gz -O "$TMP_DIR/latest.tar.gz"

tar -xzf "$TMP_DIR/latest.tar.gz" -C "$TMP_DIR"

echo "Backing up existing web root if needed..."
if [[ -d "$WEB_ROOT" ]] && [[ -n "$(ls -A "$WEB_ROOT" 2>/dev/null || true)" ]]; then
  backup="${WEB_ROOT}.backup.$(date +%Y%m%d%H%M%S)"
  cp -a "$WEB_ROOT" "$backup"
  echo "Backup created: $backup"
fi

mkdir -p "$WEB_ROOT"
rm -rf "${WEB_ROOT:?}/"*
cp -a "$TMP_DIR/wordpress/." "$WEB_ROOT/"

chown -R www-data:www-data "$WEB_ROOT"
find "$WEB_ROOT" -type d -exec chmod 755 {} \;
find "$WEB_ROOT" -type f -exec chmod 644 {} \;

systemctl restart apache2

echo "WordPress files installed to $WEB_ROOT"
echo "Complete database configuration through the browser or create wp-config.php securely on the server."
echo "Do not commit wp-config.php to GitHub."
