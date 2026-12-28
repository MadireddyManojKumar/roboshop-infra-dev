resource "aws_instance" "bastion_server" {
  instance_type          = var.instance_type
  ami                    = local.ami_id
  subnet_id              = local.bastion_subnet_id
  vpc_security_group_ids = [local.bastion_sg_id]

  iam_instance_profile        = aws_iam_instance_profile.bastion_iam_profile.name
  user_data_replace_on_change = true
  user_data = templatefile("${path.module}/bastion.sh.tftpl", {
    storage_size = 20,
    partition    = 4

  })


  root_block_device {
    volume_size = 50
    volume_type = "gp3"

    tags = {
      Name = "web-root-volume"
    }
  }



  tags = merge(var.bastion_tags,
    local.common_tags, {
      Name = "${var.project_name}-${var.environment}-bastion"
  })

}