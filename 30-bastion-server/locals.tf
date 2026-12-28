locals {
  ami_id            = data.aws_ami.main.id
  bastion_sg_id     = data.aws_ssm_parameter.bastion_sec_grp_id.value
  bastion_subnet_id = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    terraform   = "true"
  }
}