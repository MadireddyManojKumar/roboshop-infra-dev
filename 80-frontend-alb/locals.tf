locals {

  frontend_alb_sec_grp_id     = data.aws_ssm_parameter.frontend_alb_sg_id.value
  
  public_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
  frontend_alb_certificate_arn = data.aws_ssm_parameter.frontend_alb_certificate_arn.value


  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    terraform   = "true"
  }
}