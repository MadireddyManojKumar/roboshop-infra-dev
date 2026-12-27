variable "project_name" {
    description = "Name of the project"
    type        = string
    default     = "roboshop"
  
}

variable "environment" {
    description = "Environment name"
    type        = string
    default     = "dev"
  
}


variable "sec_grp_instances" {
    description = "List of security group to create"
    default     = ["mongodb", "redis", "mysql", "rabbitmq",
                    "cart", "catalogue", "user", "shipping", "payment", 
                    "backend_elb", "frontend", "frontend_elb", "bastion", "vpc"]

}