#create resources to accepting the trafic from mongodb to catalouge
resource "aws_vpc_security_group_ingress_rule" "mongodb_sg_catalogue" {
  security_group_id            = local.mongodb_sg_id   #destination where you are creating the rule 
  referenced_security_group_id = local.catalogue_sg_id #source ,where is traffic coming from
  from_port                    = 27017
  ip_protocol                  = "tcp"
  to_port                      = 27017
}


resource "aws_vpc_security_group_ingress_rule" "mongodb_sg_user" {
  security_group_id            = local.mongodb_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.user_sg_id    #source ,where is traffic coming from
  from_port                    = 27017
  ip_protocol                  = "tcp"
  to_port                      = 27017
}

resource "aws_vpc_security_group_ingress_rule" "mongodb_bastion" {
  security_group_id            = local.mongodb_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

#redis

resource "aws_vpc_security_group_ingress_rule" "redis_sg_user" {
  security_group_id            = local.redis_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.user_sg_id  #source ,where is traffic coming from
  from_port                    = 6379
  ip_protocol                  = "tcp"
  to_port                      = 6379
}

resource "aws_vpc_security_group_ingress_rule" "redis_sg_cart" {
  security_group_id            = local.redis_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.cart_sg_id  #source ,where is traffic coming from
  from_port                    = 6379
  ip_protocol                  = "tcp"
  to_port                      = 6379
}

resource "aws_vpc_security_group_ingress_rule" "redis_sg_bastion" {
  security_group_id            = local.redis_sg_id   #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

#mysql

resource "aws_vpc_security_group_ingress_rule" "mysql_sg_shipping" {
  security_group_id            = local.mysql_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.shipping_sg_id #source ,where is traffic coming from
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}

resource "aws_vpc_security_group_ingress_rule" "mysql_sg_bastion" {
  security_group_id            = local.mysql_sg_id   #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

#rabbitmq

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_sg_payment" {
  security_group_id            = local.rabbitmq_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.payment_sg_id  #source ,where is traffic coming from
  from_port                    = 15672
  ip_protocol                  = "tcp"
  to_port                      = 15672
}
resource "aws_vpc_security_group_ingress_rule" "rabbitmq_sg_bastion" {
  security_group_id            = local.rabbitmq_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id  #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

#catalouge

resource "aws_vpc_security_group_ingress_rule" "catalogue_sg_cart" {
  security_group_id            = local.catalogue_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.cart_sg_id      #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "catalogue_sg_backend_alb" {
  security_group_id            = local.catalogue_sg_id   #destination where you are creating the rule 
  referenced_security_group_id = local.backend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}


resource "aws_vpc_security_group_ingress_rule" "catalogue_sg_bastion" {
  security_group_id            = local.catalogue_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id   #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}


# user

resource "aws_vpc_security_group_ingress_rule" "user_sg_payment" {
  security_group_id            = local.user_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.payment_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "user_sg_backend_alb" {
  security_group_id            = local.user_sg_id        #destination where you are creating the rule 
  referenced_security_group_id = local.backend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "user_sg_bastion" {
  security_group_id            = local.user_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}


#cart

resource "aws_vpc_security_group_ingress_rule" "cart_sg_payment" {
  security_group_id            = local.cart_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.payment_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "cart_sg_shipping" {
  security_group_id            = local.cart_sg_id     #destination where you are creating the rule 
  referenced_security_group_id = local.shipping_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "cart_sg_backend_alb" {
  security_group_id            = local.cart_sg_id        #destination where you are creating the rule 
  referenced_security_group_id = local.backend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "cart_sg_bastion" {
  security_group_id            = local.cart_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

#shipping

resource "aws_vpc_security_group_ingress_rule" "shipping_sg_bastion" {
  security_group_id            = local.shipping_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id  #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "shipping_sg_backend_alb" {
  security_group_id            = local.shipping_sg_id    #destination where you are creating the rule 
  referenced_security_group_id = local.backend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

#payment

resource "aws_vpc_security_group_ingress_rule" "payment_sg_bastion" {
  security_group_id            = local.payment_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "payment_sg_backend_alb" {
  security_group_id            = local.payment_sg_id     #destination where you are creating the rule 
  referenced_security_group_id = local.backend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}

#backend_alb

resource "aws_vpc_security_group_ingress_rule" "backend_alb_sg_frontend" {
  security_group_id            = local.backend_alb_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.frontend_sg_id    #source ,where is traffic coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_sg_bastion" {
  security_group_id            = local.backend_alb_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id     #source ,where is traffic coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_sg_vpn" {
  security_group_id            = local.backend_alb_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.vpn_sg_id         #source ,where is traffic coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

#frontend

resource "aws_vpc_security_group_ingress_rule" "frontend_sg_frontendalb" {
  security_group_id            = local.frontend_sg_id     #destination where you are creating the rule 
  referenced_security_group_id = local.frontend_alb_sg_id #source ,where is traffic coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_ingress_rule" "frontend_sg_bastion" {
  security_group_id            = local.frontend_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.bastion_sg_id  #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

resource "aws_vpc_security_group_ingress_rule" "frontend_sg_vpn" {
  security_group_id            = local.frontend_sg_id #destination where you are creating the rule 
  referenced_security_group_id = local.vpn_sg_id      #source ,where is traffic coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

#frontend ALB

resource "aws_vpc_security_group_ingress_rule" "frontend_alb_sg_public_http" {
  security_group_id = local.frontend_alb_sg_id #destination where you are creating the rule 
  cidr_ipv4         = "0.0.0.0/0"              #source ,where is traffic coming from
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "frontend_alb_sg_public_https" {
  security_group_id = local.frontend_alb_sg_id #destination where you are creating the rule cidr_ipv4 = format("%s/32", trimspace(data.http.my_ip.response_body))
  cidr_ipv4         = "0.0.0.0/0"              #source ,where is traffic coming from
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_ingress_rule" "bastion_sg_myip" {
  security_group_id = local.bastion_sg_id #destination where you are creating the rule 
  cidr_ipv4         = "${trimspace(data.http.my_ip.response_body)}/32"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}