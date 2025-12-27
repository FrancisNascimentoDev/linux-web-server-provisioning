#!/bin/bash

# Atualiza o servidor
echo "Atualizando o servidor..."
sudo apt-get update
sudo apt-get upgrade -y

# Instala Apache2 e unzip
echo "Instalando Apache2 e unzip..."
sudo apt-get install apache2 -y
sudo apt-get install unzip -y

# Baixa e copia os arquivos da aplicação
echo "Baixando e copiando os arquivos da aplicação..."

cd /tmp || exit
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cd linux-site-dio-main || exit
sudo cp -R * /var/www/html/

# Ajusta permissões (opcional, mas recomendado)
sudo chown -R www-data:www-data /var/www/html/
sudo chmod -R 755 /var/www/html/

# Reinicia o Apache
sudo systemctl restart apache2

echo "Aplicação instalada com sucesso!"
