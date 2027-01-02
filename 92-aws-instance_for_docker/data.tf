data "aws_ami" "main" {
  most_recent = true
  owners      = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "platform-details"
    values = ["Red Hat Enterprise Linux"]
  }

}

data "http" "my_public_ip" {
  url = "https://ipv4.icanhazip.com"
}