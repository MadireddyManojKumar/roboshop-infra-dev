# The main certificate covers *.manojkumar.blog, and a wildcard only matches one level.
# This extra certificate covers *.frontend-alb-dev.manojkumar.blog.
resource "aws_acm_certificate" "frontend_alb" {
  domain_name       = "*.frontend-alb-${var.environment}.${var.domain_name}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project_name}-${var.environment}-frontend-alb"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_route53_record" "frontend_alb_cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.frontend_alb.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = var.r53_hosted_zone
}

resource "aws_acm_certificate_validation" "frontend_alb" {
  certificate_arn         = aws_acm_certificate.frontend_alb.arn
  validation_record_fqdns = [for record in aws_route53_record.frontend_alb_cert_validation : record.fqdn]
}

# The ALB picks the matching certificate for each hostname (SNI)
resource "aws_lb_listener_certificate" "frontend_alb" {
  listener_arn    = aws_lb_listener.https.arn
  certificate_arn = aws_acm_certificate_validation.frontend_alb.certificate_arn
}
