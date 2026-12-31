module "security_group" {
    for_each = var.components
    source = "git::https://github.com/MadireddyManojKumar/terraform-roboshop-component.git"
    project_name = var.project_name
    environment  = var.environment
    component = each.key
    rule_priority = each.value.rule_priority

}

