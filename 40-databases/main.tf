# Provision the EC2 Instance
resource "aws_instance" "mongodb" {
  ami                    = local.ami_id
  instance_type          = "t3.small"
  subnet_id              = local.database_subnet_id
  key_name               = "roboshop-bastion-key"
  vpc_security_group_ids = [local.mongodb_sg_id]
  tags                   = local.common_tags
}

resource "terraform_data" "bootstrap" {
  triggers_replace = [aws_instance.mongodb.id]

  connection {
    type        = "ssh"
    user        = "ec2-user"
    host        = aws_instance.mongodb.private_ip
    private_key = file("${path.module}/roboshop-bastion-key.pem")

    bastion_host        = data.aws_instance.bastion.public_ip
    bastion_user        = "ec2-user"
    bastion_private_key = file("${path.module}/roboshop-bastion-key.pem")
  }

  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo /tmp/bootstrap.sh"
    ]
  }
}