module "vpc" {
    source = "git::https://github.com/MadireddyManojKumar/terraform-module-aws-vpc.git"
    project_name = var.project_name
    environment  = var.environment
    vpc_tags     = var.vpc_tags
    igw_tags     = var.igw_tags


}

