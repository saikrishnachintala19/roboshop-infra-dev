#create resources to accepting the trafic from mongodb to catalouge
resource "aws_vpc_security_group_ingress_rule" "mongodb_sg_catalogue" {
  security_group_id = local.mongodb_sg_id
  referenced_security_group_id = local.catalogue_sg_id #source ,where is traffic coming from
  cidr_ipv4   = "10.0.0.0/8"
  from_port   = 27017
  ip_protocol = "tcp"
  to_port     = 27017
}
