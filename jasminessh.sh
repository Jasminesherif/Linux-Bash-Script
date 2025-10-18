#!/bin/bash
administrator=192.168.1.20
username=administrator
if ping -c 1 ${administrator}; then
echo "Host is reachable"
ssh "${username}@${administrator}" "
sudo -S apt update -y
echo "Installing Apache2, MySQL and Php"
sudo -S apt install apache2 
sudo -S apt install mysql-server 
sudo -S apt install php
echo "Checking status before restarting and enabling"
sudo -S systemctl status apache2
sudo -S systemctl status mysql
echo "Restarting and enabling the webservers"
sudo -S systemctl start apache2
sudo -S systemctl enable apache2
sudo -S systemctl start mysql 
sudo -S systemctl enable mysql
echo "Checking server status"
sudo -S systemctl status apache2
sudo -S systemctl status mysql
php --version
"
else
echo "Host unreachable"
fi
