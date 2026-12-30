resource "aws_instance" "catalogue" {
  instance_type          = var.instance_type
  ami                    = local.ami_id
  subnet_id              = local.private_subnet_id
  vpc_security_group_ids = [local.catalogue_sg_id]


  tags = merge(var.catalogue_tags,
    local.common_tags, {
      Name = "${var.project_name}-${var.environment}-catalogue"
  })

}


resource "terraform_data" "catalogue" {
  # Re-triggers whenever the script file changes
 triggers_replace = [
  aws_instance.catalogue.id,
  filemd5("${path.module}/bootstrap.sh")
]

connection {
    type        = "ssh"
    user        = "ec2-user"
    password = "DevOps321"
    host        = aws_instance.catalogue.private_ip
  }

  # 2. Copy the local file to /tmp on the remote machine
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # 3. Move the file to a restricted directory and set permissions
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh catalogue ${var.environment}"
    ]
  }

} 


resource "aws_ec2_instance_state" "catalogue_stop_server" {
  instance_id = aws_instance.catalogue.id
  state       = "stopped"
  
  # Optional: Set to true if the instance hangs during a normal shutdown
  force       = false 
  depends_on = [ terraform_data.catalogue ]
}



resource "aws_ami_from_instance" "catalogue_custom_ami" {
  name               = "${var.project_name}-${var.environment}-catalogue"
  source_instance_id = aws_instance.catalogue.id

  # Ensures the instance is fully stopped before taking the snapshot
  depends_on = [aws_ec2_instance_state.catalogue_stop_server]

  tags = {
    Name = "${var.project_name}-${var.environment}-catalogue"
  }
}


resource "aws_launch_template" "catalogue" {
  name = "${local.common_name}-catalogue"

  image_id = aws_ami_from_instance.catalogue_custom_ami.id
  instance_initiated_shutdown_behavior = "terminate"

  instance_type = "t3.micro"
  vpc_security_group_ids = [local.catalogue_sg_id]
  update_default_version = true
  tag_specifications {
    resource_type = "instance"

    tags = merge(
        local.common_tags,
        {
            Name = "${local.common_name}-catalogue"
        }
    )
  }

  tag_specifications {
    resource_type = "volume"

    tags = merge(
        local.common_tags,
        {
            Name = "${local.common_name}-catalogue"
        }
    )
  }
}
