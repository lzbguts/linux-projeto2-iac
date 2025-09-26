#!/bin/bash

echo -e "\033[1;31mAtualizando sistema...\033[0m"

apt update
apt upgrade -y

echo -e "\033[1;31mInstalando pacotes...\033[0m"

apt install apache2 -y
apt install unzip -y

echo -e "\033[1;31mCarregando website...\033[0m"

mkdir /tmp/website

wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip -P /tmp/website
unzip /tmp/website/main.zip -d /tmp/website

rm -rf /var/www/html/
mkdir /var/www/html

mv /tmp/website/linux-site-dio-main/* /var/www/html

rm -rf /tmp/website

echo -e "\033[1;31mWebsite carregado com sucesso!\033[0m"
