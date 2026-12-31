# Provision the EC2 Instance
resource "aws_instance" "bastion" {
  ami                         = local.ami_id
  instance_type               = "t3.small"
  subnet_id                   = local.public_subnet_id
  associate_public_ip_address = true
  key_name                    = "roboshop-bastion-key"
  iam_instance_profile        = aws_iam_instance_profile.bastion.name
  vpc_security_group_ids      = [local.bastion_sg_id]
  tags                        = local.common_tags
}