#!/bin/bash

# Cargar variables
source .env

echo "Actualizando sistema..."
sudo dnf update -y

echo "Instalando Apache..."
sudo dnf install -y $APACHE_PACKAGE
sudo systemctl enable --now $APACHE_PACKAGE

echo "Instalando PHP y módulos..."
sudo dnf install -y $PHP_PACKAGES
sudo systemctl restart $APACHE_PACKAGE

echo "Instalando MariaDB..."
sudo dnf install -y $DB_PACKAGE
sudo systemctl enable --now mariadb

echo "LAMP instalado correctamente."
