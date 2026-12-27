module "security_group" {
    count = length(var.sec_grp_instances)
    source = "git::https://github.com/MadireddyManojKumar/terraform-module-aws-sec-grp.git"
    project_name = var.project_name
    environment  = var.environment
    vpc_id        = local.vpc_id
    sg_name      = replace(var.sec_grp_instances[count.index], "_", "-")
    sg_tags      = var.sg_tags

}

