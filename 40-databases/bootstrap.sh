#!/bin/bash
set -e

dnf install -y git ansible-core

cd /home/ec2-user
if [ -d roboshop-ansible-v3/.git ]; then
  cd roboshop-ansible-v3
  git pull
else
  git clone https://github.com/saikrishnachintala19/roboshop-ansible-v3.git
  cd roboshop-ansible-v3
fi

ansible-playbook -e component=mongodb main.yaml
