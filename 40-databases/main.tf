# Provision the EC2 Instance
resource "aws_instance" "mongodb" {
  ami           = local.ami_id
  instance_type = "t3.small"
  subnet_id = local.public_subnet_id
  vpc_security_group_ids = [local.bastion_sg_id]
    tags = local.common_tags
}