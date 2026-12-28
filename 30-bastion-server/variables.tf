variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "bastion_tags" {
  default = {
    description = "Bastion server is used to connect all private instances with in VPC"
  }
}