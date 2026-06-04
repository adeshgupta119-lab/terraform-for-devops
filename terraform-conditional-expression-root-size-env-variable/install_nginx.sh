#!/bin/bash
# Update package list
sudo apt-get update

# Install NGINX
sudo apt install nginx -y

# Start and enable NGINX to run on boot
sudo systemctl start nginx
sudo systemctl enable nginx 

echo "<h1>NGINX installed and running by Adesh. </h1>" | sudo tee /var/www/html/index.html