# Provision the EC2 Instance
resource "aws_instance" "bastion" {
  ami           = local.ami_id
  instance_type = "t3.small"
  subnet_id = local.database_subnet_ids
  vpc_security_group_ids = [local.mongodb_sg_id]
    tags = local.common_tags
}