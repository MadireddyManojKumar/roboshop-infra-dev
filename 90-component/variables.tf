variable "instance_type" {
  default = "t3.micro"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "components" {

 default = {
        frontend = {
            rule_priority = 10
        },
        catalogue = {
            rule_priority = 10
        },
        user = {
            rule_priority = 20
           
        },
        cart = {
            rule_priority = 30
           
        },
        shipping = {
            rule_priority = 40
            
        },
        payment = {
            rule_priority = 50
           
        }
    }
  
}