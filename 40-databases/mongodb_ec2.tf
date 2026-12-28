resource "aws_instance" "mongodb" {
  instance_type          = var.instance_type
  ami                    = local.ami_id
  subnet_id              = local.database_subnet_id
  vpc_security_group_ids = [local.mongodb_sg_id]


  tags = merge(var.mongodb_tags,
    local.common_tags, {
      Name = "${var.project_name}-${var.environment}-mongodb"
  })

}