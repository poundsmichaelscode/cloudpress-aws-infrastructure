#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run as root: sudo bash $0"
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive

apt update
apt upgrade -y

apt install -y \
  apache2 \
  mysql-server \
  php \
  libapache2-mod-php \
  php-mysql \
  php-curl \
  php-gd \
  php-intl \
  php-mbstring \
  php-xml \
  php-zip \
  curl \
  wget \
  unzip

systemctl enable --now apache2
systemctl enable mysql

echo
echo "Apache:"
systemctl --no-pager --full status apache2 || true

echo
echo "PHP:"
php -v

echo
echo "MySQL:"
mysql --version

echo
echo "LAMP packages installed."
echo "Configure the database and WordPress credentials manually."
