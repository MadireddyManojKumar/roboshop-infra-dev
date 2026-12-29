locals {
  ami_id            = data.aws_ami.main.id
  mongodb_sg_id     = data.aws_ssm_parameter.mongodb_sec_grp_id.value
  redis_sg_id = data.aws_ssm_parameter.redis_sec_grp_id.value
  mysql_sg_id = data.aws_ssm_parameter.mysql_sec_grp_id.value
  rabbitmq_sg_id = data.aws_ssm_parameter.rabbitmq_sec_grp_id.value
  database_subnet_id = split(",", data.aws_ssm_parameter.database_subnet_ids.value)[0]
  account_id = data.aws_caller_identity.current.account_id

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    terraform   = "true"
  }
}