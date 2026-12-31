#!/bin/bash/

sudo dnf install ansible -y
cd /home/ec2-user/
git clone https://github.com/saikrishnachintala19/roboshop-ansible-v3.git
cd roboshop-ansible-v3
git pull #when you are in second time if you change any repo it reflact here 
ansible-playbook -e component=mongodb main.yaml
