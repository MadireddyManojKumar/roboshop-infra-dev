variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}


variable "acm_tags" {
  default = {
    description = "Certificate manager for domain "
  }
}


variable "domain_name" {
  default = "manojkumar.blog"
}


variable "r53_hosted_zone" {
  default = "Z01055423405K8ZU51PTN"
  
}