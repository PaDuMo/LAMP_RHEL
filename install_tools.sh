#!/bin/bash

# Cargar variables
source .env

echo "Instalando herramientas adicionales..."

# phpMyAdmin
echo "Descargando phpMyAdmin..."
cd $WEB_ROOT
sudo wget $PHPMYADMIN_URL -O phpmyadmin.zip
sudo unzip phpmyadmin.zip
sudo mv phpMyAdmin-*-all-languages $PHPMYADMIN_DIR
sudo chown -R apache:apache $PHPMYADMIN_DIR

# Adminer
echo "Descargando Adminer..."
sudo wget $ADMINER_URL -O $ADMINER_FILE
sudo chown apache:apache $ADMINER_FILE

echo "Reiniciando Apache..."
sudo systemctl restart $APACHE_PACKAGE

echo "phpMyAdmin y Adminer instalados correctamente."
