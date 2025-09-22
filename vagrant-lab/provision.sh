#!/usr/bin/env bash
echo "Installing Apache and setting up ..."

# Instala Apache
yum install -y httpd >/dev/null 2>&1

# Copia arquivos HTML do diretório compartilhado
cp -r /vagrant/html/* /var/www/html/ 2>/dev/null || true

# Habilita e inicia Apache

systemctl start httpd
