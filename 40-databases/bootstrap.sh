#!/bin/bash

component=$1
environment=$2
dnf install ansible -y
cd /home/ec2-user
git clone https://github.com/MadireddyManojKumar/roboshop_ansible_v3.git
cd roboshop_ansible_v3
git pull
#ansible-playbook -i inventory.ini -c local -e component=mongodb main.yaml
ansible-playbook  -i inventory.ini -e component=$component -e env=$environment main.yaml