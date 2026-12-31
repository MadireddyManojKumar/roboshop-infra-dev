#############################################################################
### Mongo DB ingress/inbound rules allowing traffic from Catalogue, user and bastion
#############################################################################

resource "aws_vpc_security_group_ingress_rule" "mongodb_catalogue" {
  security_group_id = local.mongodb_sg_id # where we're creating the rule
  referenced_security_group_id = local.catalogue_sg_id
  from_port   = 27017
  ip_protocol = "tcp"
  to_port     = 27017
}

resource "aws_vpc_security_group_ingress_rule" "mongodb_user" {
  security_group_id = local.mongodb_sg_id # where we're creating the rule
  referenced_security_group_id = local.user_sg_id
  from_port   = 27017
  ip_protocol = "tcp"
  to_port     = 27017
}

resource "aws_vpc_security_group_ingress_rule" "mongodb_bastion" {
  security_group_id = local.mongodb_sg_id # where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### rabbitmq ingress/inbound rules allowing traffic from payment and bastion and dispatch
#############################################################################

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_payment" {
  security_group_id = local.rabbitmq_sg_id# where we're creating the rule
  referenced_security_group_id = local.payment_sg_id
  from_port   = 5672
  ip_protocol = "tcp"
  to_port     = 5672
}

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_dispatch" {
  security_group_id = local.rabbitmq_sg_id# where we're creating the rule
  referenced_security_group_id = local.dispatch_sg_id
  from_port   = 5672
  ip_protocol = "tcp"
  to_port     = 5672
}

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_bastion" {
  security_group_id = local.rabbitmq_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### redis ingress/inbound rules allowing traffic from cart, user and bastion
#############################################################################
resource "aws_vpc_security_group_ingress_rule" "redis_user" {
  security_group_id = local.redis_sg_id# where we're creating the rule
  referenced_security_group_id = local.user_sg_id
  from_port   = 6379
  ip_protocol = "tcp"
  to_port     = 6379
}

resource "aws_vpc_security_group_ingress_rule" "redis_cart" {
  security_group_id = local.redis_sg_id# where we're creating the rule
  referenced_security_group_id = local.cart_sg_id
  from_port   = 6379
  ip_protocol = "tcp"
  to_port     = 6379
}


resource "aws_vpc_security_group_ingress_rule" "redis_bastion" {
  security_group_id = local.redis_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### mysql ingress/inbound rules allowing traffic from shipping and bastion
#############################################################################

resource "aws_vpc_security_group_ingress_rule" "mysql_shipping" {
  security_group_id = local.mysql_sg_id# where we're creating the rule
  referenced_security_group_id = local.shipping_sg_id
  from_port   = 3306
  ip_protocol = "tcp"
  to_port     = 3306
}


resource "aws_vpc_security_group_ingress_rule" "mysql_bastion" {
  security_group_id = local.mysql_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### catalogie ingress/inbound rules allowing traffic from frontend, cart, backend_alb and bastion
#############################################################################

resource "aws_vpc_security_group_ingress_rule" "catalogue_frontend" {
  security_group_id = local.catalogue_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "catalogue_cart" {
  security_group_id = local.catalogue_sg_id# where we're creating the rule
  referenced_security_group_id = local.cart_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "catalogue_backend_alb" {
  security_group_id = local.catalogue_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "catalogue_bastion" {
  security_group_id = local.catalogue_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


#############################################################################
### user ingress/inbound rules allowing traffic from frontend, payment, backend_alb and bastion
#############################################################################
resource "aws_vpc_security_group_ingress_rule" "user_payment" {
  security_group_id = local.user_sg_id# where we're creating the rule
  referenced_security_group_id = local.payment_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "user_frontend" {
  security_group_id = local.user_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "user_backend_alb" {
  security_group_id = local.user_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "user_bastion" {
  security_group_id = local.user_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


#############################################################################
### cart ingress/inbound rules allowing traffic from frontend, shipping, payment, backend_alb and bastion
#############################################################################

resource "aws_vpc_security_group_ingress_rule" "cart_frontend" {
  security_group_id = local.cart_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "cart_shipping" {
  security_group_id = local.cart_sg_id# where we're creating the rule
  referenced_security_group_id = local.shipping_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "cart_payment" {
  security_group_id = local.cart_sg_id# where we're creating the rule
  referenced_security_group_id = local.payment_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "cart_backend_alb" {
  security_group_id = local.cart_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "cart_bastion" {
  security_group_id = local.cart_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### shipping ingress/inbound rules allowing traffic from frontend, backend_alb and bastion
#############################################################################
resource "aws_vpc_security_group_ingress_rule" "shipping_frontend" {
  security_group_id = local.shipping_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "shipping_backend_alb" {
  security_group_id = local.shipping_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "shipping_bastion" {
  security_group_id = local.shipping_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### payment ingress/inbound rules allowing traffic from frontend, backend_alb and bastion
#############################################################################


resource "aws_vpc_security_group_ingress_rule" "payment_frontend" {
  security_group_id = local.payment_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "payment_backend_alb" {
  security_group_id = local.payment_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "payment_bastion" {
  security_group_id = local.payment_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

#############################################################################
### diapstch ingress/inbound rules allowing traffic from backend_alb and bastion
#############################################################################


resource "aws_vpc_security_group_ingress_rule" "dispatch_backend_alb" {
  security_group_id = local.dispatch_sg_id# where we're creating the rule
  referenced_security_group_id = local.backend_alb_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "dispatch_bastion" {
  security_group_id = local.dispatch_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


#############################################################################
### backend_alb  ingress/inbound rules allowing traffic from frontend, bastion
#############################################################################


resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}


resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend_80" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.frontend_sg_id
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}



resource "aws_vpc_security_group_ingress_rule" "backend_alb_bastion" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


resource "aws_vpc_security_group_ingress_rule" "backend_alb_bastion_http" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}


resource "aws_vpc_security_group_ingress_rule" "backend_alb_catalogue" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.catalogue_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_user" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.user_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_cart" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.cart_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_shipping" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.shipping_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_payment" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.payment_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

resource "aws_vpc_security_group_ingress_rule" "backend_alb_dispatch" {
  security_group_id = local.backend_alb_sg_id# where we're creating the rule
  referenced_security_group_id = local.dispatch_sg_id
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}




#############################################################################
### frontend  ingress/inbound rules allowing traffic from frontend_alb, bastion and vpn
#############################################################################


resource "aws_vpc_security_group_ingress_rule" "frontend_frontend_alb" {
  security_group_id = local.frontend_sg_id # where we're creating the rule
  referenced_security_group_id = local.frontend_alb_sg_id
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}


resource "aws_vpc_security_group_ingress_rule" "frontend_bastion" {
  security_group_id = local.frontend_sg_id# where we're creating the rule
  referenced_security_group_id = local.bastion_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


resource "aws_vpc_security_group_ingress_rule" "frontend_vpn" {
  security_group_id = local.frontend_sg_id# where we're creating the rule
  referenced_security_group_id = local.vpc_sg_id
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}



#############################################################################
### frontend_alb ingress/inbound rules allowing traffic from public
#############################################################################


resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_http" {
  security_group_id = local.frontend_alb_sg_id # where we're creating the rule
  cidr_ipv4 = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_https" {
  security_group_id = local.frontend_alb_sg_id # where we're creating the rule
  cidr_ipv4 = "0.0.0.0/0"
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


#############################################################################
### bastion server ingress/inbound rules allowing traffic from my ip address
#############################################################################
resource "aws_vpc_security_group_ingress_rule" "allow_my_ip" {
  security_group_id = local.bastion_sg_id
  description       = "Allow SSH from my current IP"
  
  cidr_ipv4   = "${chomp(data.http.my_ip.response_body)}/32"
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}