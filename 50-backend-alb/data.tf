


data "aws_ssm_parameter" "roboshop-dev-backend-alb" {

  name = "/${var.project_name}/${var.environment}/roboshop-dev-backend-alb"

}


data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project_name}/${var.environment}/private_subnet_ids"
}

