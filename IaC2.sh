#!/bin/bash

echo "Baixando as Atualizações"
apt update -y
pause

echo "Atualizando os pacotes baixados "
apt upgrade -y
pause

echo "Instalando servidor web Apache"
apt install apache2 -y
pause

echo "Instalando descompactador Unzip"
apt install unzip -y


cd /tmp
wget https://github.com/marciomsm-commits/Linux-Infraestrutura-IaC/archive/refs/heads/main.zip
unzip main.zip 
cd Linux-Infraestrutura-IaC-main
cp -R . /var/www/html/

