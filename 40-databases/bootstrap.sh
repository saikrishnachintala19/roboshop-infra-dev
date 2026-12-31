#!/bin/bash
set -euxo pipefail

exec > >(tee /var/log/mongodb-bootstrap.log) 2>&1

dnf install -y git python3-pip
python3 -m pip install --upgrade pip ansible-core

if ! systemctl is-active --quiet amazon-ssm-agent; then
  dnf install -y "https://s3.ap-southeast-2.amazonaws.com/amazon-ssm-ap-southeast-2/latest/linux_amd64/amazon-ssm-agent.rpm"
fi
systemctl enable --now amazon-ssm-agent

cd /home/ec2-user
if [ -d roboshop-ansible-v3/.git ]; then
  cd roboshop-ansible-v3
  git pull --ff-only
else
  git clone https://github.com/saikrishnachintala19/roboshop-ansible-v3.git
  cd roboshop-ansible-v3
fi

/usr/local/bin/ansible-playbook \
  -e component=mongodb \
  -e env=${environment} \
  main.yaml
