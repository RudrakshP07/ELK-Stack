#!/bin/bash

# Update & Upgrade
sudo apt update && sudo apt upgrade -y

# Install required packages
sudo apt install apt-transport-https wget curl gnupg -y

# Add Elasticsearch GPG Key
wget -qO - https://artifacts.elastic.co/GPG-KEY-elasticsearch | sudo apt-key add -

# Add Elastic repo
echo "deb https://artifacts.elastic.co/packages/7.x/apt stable main" | sudo tee /etc/apt/sources.list.d/elastic-7.x.list

# Update again
sudo apt update

# Install Elastic Stack components
sudo apt install elasticsearch logstash kibana -y

# Enable and start Elasticsearch
sudo systemctl enable elasticsearch
sudo systemctl start elasticsearch

# Enable and start Logstash
sudo systemctl enable logstash
sudo systemctl start logstash

# Enable and start Kibana
sudo systemctl enable kibana
sudo systemctl start kibana

echo "ELK Stack installation and setup complete."
