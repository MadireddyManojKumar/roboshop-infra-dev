variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "docker_tags" {
  default = {
    Name = "docker"
    Project = "roboshop"
    Environment = "dev"
  }
}
