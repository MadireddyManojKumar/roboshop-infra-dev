resource "aws_lb" "backend" {
  name               = "${var.project_name}-${var.environment}-backend-alb"
  internal = true
  load_balancer_type = "application"
  security_groups    = [local.backend_alb_sec_grp_id]
  subnets            = local.private_subnet_id

  enable_deletion_protection = false

  tags = merge(
    var.backend_alb_tags,
    local.common_tags,{
      Name= "${var.project_name}-${var.environment}-backend-alb"
    }
  )
}



resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.backend.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "<h1> Fixed response is being generated from Backedn ALB </h1>"
      status_code  = "200"
    }
  }
}


resource "aws_route53_record" "backend_alb" {
  zone_id = var.r53_hosted_zone
  name    = "*.backend-alb-${var.environment}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = aws_lb.backend.dns_name
    zone_id                = aws_lb.backend.zone_id
    evaluate_target_health = true
  }

  allow_overwrite = true

}