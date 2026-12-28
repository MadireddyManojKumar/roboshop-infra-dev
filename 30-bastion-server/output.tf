output "bastion_private_ip" {
  value = aws_instance.bastion_server.private_ip
}

output "bastion_public_ip" {
  value = aws_instance.bastion_server.public_ip
}
