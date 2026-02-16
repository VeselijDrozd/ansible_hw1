#!/bin/bash

# Read inventory file and run containers
docker run -d --name centos9 centos:9 sleep infinity
docker run -d --name fedora fedora:latest sleep infinity
docker run -d --name ubuntu ubuntu:latest sleep infinity

# Install Python on CentOS 9
docker exec centos9 yum install -y python3

# Install Python on Fedora
docker exec fedora dnf install -y python3

# Run Ansible playbook
ansible-playbook -i ./playbook/inventory/prod.yml ./playbook/site.yml --ask-vault-pass