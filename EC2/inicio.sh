#!/bin/bash

dnf install -y httpd

systemctl enable --now httpd

echo "<h1>Hola, soy Sebastian y este es mi servidor EC2</h1>" > /var/www/html/index.html
