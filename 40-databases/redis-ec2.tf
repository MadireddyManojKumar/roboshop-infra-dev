 resource "aws_instance" "redis" {
  instance_type          = var.instance_type
  ami                    = local.ami_id
  subnet_id              = local.database_subnet_id
  vpc_security_group_ids = [local.redis_sg_id]


  tags = merge(var.redis_tags,
    local.common_tags, {
      Name = "${var.project_name}-${var.environment}-redis"
  })

}


resource "terraform_data" "bootstrap_redis" {
  # Re-triggers whenever the script file changes
 triggers_replace = [
  aws_instance.redis.id,
  filemd5("${path.module}/bootstrap.sh")
]

connection {
    type        = "ssh"
    user        = "ec2-user"
    password = "DevOps321"
    host        = aws_instance.redis.private_ip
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
      "sudo sh /tmp/bootstrap.sh redis ${var.environment}"
    ]
  }

} 