variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "backend_alb_tags" {
  default = {
    description = "backend alb used to distribute traffic between cart, catalogue, user, shipping and payment services"
  }
}


variable "r53_hosted_zone" {
  default = "Z01055423405K8ZU51PTN"
  
}


variable "domain_name" {
  default = "manojkumar.blog"
}
