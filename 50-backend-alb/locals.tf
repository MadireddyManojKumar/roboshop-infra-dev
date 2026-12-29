locals {

  backend_alb_sec_grp_id     = data.aws_ssm_parameter.backend_alb_sec_grp_id.value
  
  private_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)


  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    terraform   = "true"
  }
}