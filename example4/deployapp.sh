#!/bin/bash

apt update
apt install apache2 -y
echo "Hello Devops" > /var/www/html/index.html
