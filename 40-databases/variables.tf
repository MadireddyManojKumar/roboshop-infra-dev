variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "mongodb_tags" {
  default = {
    description = "Mongodb server launching from bastion server"
  }
}



variable "redis_tags" {
  default = {
    description = "redis server launching from bastion server"
  }
}


variable "mysql_tags" {
  default = {
    description = "mysql server launching from bastion server"
  }
}

variable "rabbitmq_tags" {
  default = {
    description = "rabbitmq server launching from bastion server"
  }
}

