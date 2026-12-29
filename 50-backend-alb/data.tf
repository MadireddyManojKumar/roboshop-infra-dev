


data "aws_ssm_parameter" "backend_alb_sec_grp_id" {

  name = "/${var.project_name}/${var.environment}/backend_alb_sec_grp_id"

}


data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project_name}/${var.environment}/private_subnet_ids"
}

