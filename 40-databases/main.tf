# Provision the EC2 Instance
resource "aws_instance" "mongodb" {
  ami                    = local.ami_id
  instance_type          = "t3.small"
  subnet_id              = local.database_subnet_id
  key_name               = var.bastion_key_name
  vpc_security_group_ids = [local.mongodb_sg_id]
  iam_instance_profile   = aws_iam_instance_profile.mongodb.name
  user_data = templatefile("${path.module}/bootstrap.sh", {
    environment = var.environment
  })
  user_data_replace_on_change = true
  tags                        = local.common_tags
}