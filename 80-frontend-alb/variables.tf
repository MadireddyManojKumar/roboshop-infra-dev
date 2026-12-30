variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "frontend_alb_tags" {
  default = {
    description = "frontend alb to route traffic to diff microservices on frontend"
  }
}


variable "r53_hosted_zone" {
  default = "Z01055423405K8ZU51PTN"
  
}


variable "domain_name" {
  default = "manojkumar.blog"
}
