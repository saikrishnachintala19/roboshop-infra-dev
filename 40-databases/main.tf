# Provision the EC2 Instance
resource "aws_instance" "mongodb" {
  ami                         = local.ami_id
  instance_type               = "t3.small"
  subnet_id                   = local.database_subnet_id
  key_name                    = "roboshop-bastion-key"
  vpc_security_group_ids      = [local.mongodb_sg_id]
  user_data                   = file("${path.module}/bootstrap.sh")
  user_data_replace_on_change = true
  tags                        = local.common_tags
}