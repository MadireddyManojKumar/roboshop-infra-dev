resource "aws_lb" "frontend" {
  name               = "${var.project_name}-${var.environment}-frontend-alb"
  internal = false
  load_balancer_type = "application"
  security_groups    = [local.frontend_alb_sec_grp_id]
  subnets            = local.public_subnet_id

  enable_deletion_protection = false

  tags = merge(
    var.frontend_alb_tags,
    local.common_tags,{
      Name= "${var.project_name}-${var.environment}-frontend-alb"
    }
  )
}



resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.frontend.arn
  port              = 443
  protocol          = "HTTPS"
   ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = local.frontend_alb_certificate_arn
  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "<h1> Fixed response is being generated from Frontend ALB </h1>"
      status_code  = "200"
    }
  }
}


resource "aws_route53_record" "frontend_alb" {
  zone_id = var.r53_hosted_zone
  name    = "${var.project_name}-${var.environment}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = aws_lb.frontend.dns_name
    zone_id                = aws_lb.frontend.zone_id
    evaluate_target_health = true
  }

  allow_overwrite = true

}
